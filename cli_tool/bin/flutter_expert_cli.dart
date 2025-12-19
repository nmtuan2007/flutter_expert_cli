import 'dart:io';
import 'package:args/args.dart';
import 'package:mason/mason.dart';
import 'package:mason_logger/mason_logger.dart';
import 'package:path/path.dart' as path;
// Ensure 'flutter_expert_cli' matches the 'name' in your cli_tool/pubspec.yaml
import 'package:flutter_expert_cli/flutter_clean_arch_bundle.dart';

Future<void> main(List<String> args) async {
  final logger = Logger();

  final parser = ArgParser()..addFlag('help', abbr: 'h', negatable: false);
  final results = parser.parse(args);

  if (results['help'] as bool) {
    logger.info('Usage: flutter_expert_cli [options]');
    exit(0);
  }

  logger.info('🚀 Welcome to Flutter Expert CLI!');

  // 1. Inputs
  final projectName = logger.prompt(
    'What is the project name?',
    defaultValue: 'my_awesome_app',
  );

  final orgName = logger.prompt(
    'What is the organization domain?',
    defaultValue: 'com.example',
  );

  final description = logger.prompt(
    'Project description?',
    defaultValue: 'A new Flutter Clean Architecture project.',
  );

  final useDrift = logger.confirm(
    'Do you want to include Drift (SQLite)?',
    defaultValue: true,
  );

  // 2. Prepare Generator
  // [FIXED] Added 'await' here
  final generator = await MasonGenerator.fromBundle(flutterCleanArchBundle);

  final target = DirectoryGeneratorTarget(Directory.current);

  // 3. Generate Files
  final progress = logger.progress('Generating template files...');

  await generator.generate(
    target,
    vars: {
      'project_name': projectName,
      'org_name': orgName,
      'description': description,
      'use_drift': useDrift,
    },
  );
  progress.complete('Template files generated!');

  // 4. Post-Gen Operations
  final projectDir = path.join(Directory.current.path, projectName);

  // A. Flutter Create
  final createProgress =
      logger.progress('Running flutter create (Platform folders)...');
  await Process.run(
    'flutter',
    ['create', '.', '--org', orgName, '--project-name', projectName],
    workingDirectory: projectDir,
    runInShell: true,
  );

  // Remove default test file
  final widgetTest = File(path.join(projectDir, 'test', 'widget_test.dart'));
  if (widgetTest.existsSync()) {
    await widgetTest.delete();
  }
  createProgress.complete('Platform folders created.');

  // B. Pub Get
  final pubProgress = logger.progress('Installing dependencies...');
  await Process.run(
    'flutter',
    ['pub', 'get'],
    workingDirectory: projectDir,
    runInShell: true,
  );
  pubProgress.complete('Dependencies installed.');

  // C. Localization
  final l10nProgress = logger.progress('Generating Localization...');
  await Process.run(
    'flutter',
    ['gen-l10n'],
    workingDirectory: projectDir,
    runInShell: true,
  );
  l10nProgress.complete('Localization generated.');

  // D. Build Runner
  final buildProgress =
      logger.progress('Running build_runner (this takes time)...');
  await Process.run(
    'dart',
    ['run', 'build_runner', 'build', '--delete-conflicting-outputs'],
    workingDirectory: projectDir,
    runInShell: true,
  );
  buildProgress.complete('Code generation complete.');

  logger.success('\n✅ Project $projectName is ready! 🚀');
}
