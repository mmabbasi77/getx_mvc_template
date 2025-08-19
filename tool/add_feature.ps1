param(
    [string]$FeatureName
)

if (-not $FeatureName) {
    Write-Host "❌ Please provide a feature name. Example:"
    Write-Host "add_feature authentication"
    exit
}

# Convert to snake_case for file names
$snakeName = $FeatureName.ToLower()

$basePath = "lib/app"
$controllerPath = "$basePath/controllers/${snakeName}_controller.dart"
$modelPath = "$basePath/models/${snakeName}_model.dart"
$viewPath = "$basePath/views/${snakeName}_view.dart"

# Convert the first letter to uppercase for class names
$pascalName = ($FeatureName.Substring(0,1).ToUpper() + $FeatureName.Substring(1).ToLower())

$folders = @(
    "$basePath/controllers",
    "$basePath/models",
    "$basePath/views"
)
foreach ($folder in $folders) {
    if (-not (Test-Path $folder)) {
        New-Item -ItemType Directory -Force -Path $folder | Out-Null
    }
}

@"
import 'package:get/get.dart';

class ${pascalName}Controller extends GetxController {
  // TODO: Add $pascalName business logic here
}
"@ | Set-Content $controllerPath

@"
class ${pascalName}Model {
  // TODO: Define $pascalName model properties
}
"@ | Set-Content $modelPath

@"
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/${snakeName}_controller.dart';

class ${pascalName}View extends GetView<${pascalName}Controller> {
  const ${pascalName}View({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('$pascalName')),
      body: const Center(child: Text('$pascalName page is ready')),
    );
  }
}
"@ | Set-Content $viewPath

Write-Host "✅ Feature '$FeatureName' created successfully with snake_case file names."
