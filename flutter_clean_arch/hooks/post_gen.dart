import 'dart:io';
import 'package:mason/mason.dart';

Future<void> run(HookContext context) async {
  final projectName = context.vars['project_name'] as String;
  final orgName = context.vars['org_name'] as String;
  final directory = './$projectName'; // Target directory

  final progress = context.logger.progress('Generating platform folders...');

  // 1. Run flutter create
  await Process.run(
    'flutter',
    ['create', '.', '--org', orgName, '--project-name', projectName],
    workingDirectory: directory,
    runInShell: true,
  );

  // 2. Clean up unwanted files (widget_test.dart)
  final widgetTest = File('$directory/test/widget_test.dart');
  if (widgetTest.existsSync()) {
    progress.update('Removing default widget_test.dart...');
    await widgetTest.delete();
  }

  // 3. Install dependencies
  progress.update('Installing dependencies...');
  await Process.run(
    'flutter',
    ['pub', 'get'],
    workingDirectory: directory,
    runInShell: true,
  );

  // 4. Generate Localization Files (Fixes the import error)
  progress.update('Generating Localization (l10n)...');
  await Process.run(
    'flutter',
    ['gen-l10n'],
    workingDirectory: directory,
    runInShell: true,
  );

  // 5. Run build_runner
  progress.update('Running build_runner (this may take a while)...');
  await Process.run(
    'dart',
    ['run', 'build_runner', 'build', '--delete-conflicting-outputs'],
    workingDirectory: directory,
    runInShell: true,
  );

  progress.complete('Project $projectName created successfully!');
}
