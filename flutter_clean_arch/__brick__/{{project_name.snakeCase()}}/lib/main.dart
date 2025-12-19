import 'package:{{project_name.snakeCase()}}/bootstrap.dart';
import 'package:{{project_name.snakeCase()}}/config/app_config.dart';

void main() {
  bootstrap(
    flavor: AppFlavor.prod,
    appName: '{{project_name.titleCase()}}',
    apiBaseUrl: 'https://api.{{org_name}}.com',
    enableLogs: false,
  );
}
