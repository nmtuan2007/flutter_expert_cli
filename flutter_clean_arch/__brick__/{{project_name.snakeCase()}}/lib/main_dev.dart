import 'package:{{project_name.snakeCase()}}/bootstrap.dart';
import 'package:{{project_name.snakeCase()}}/config/app_config.dart';

void main() {
  bootstrap(
    flavor: AppFlavor.dev,
    appName: '[DEV] {{project_name.titleCase()}}',
    apiBaseUrl: 'https://dev-api.{{org_name}}.com',
    enableLogs: true,
  );
}
