# Flutter Expert CLI 🚀

**Flutter Expert CLI** is a powerful command-line tool designed to instantly scaffold production-ready Flutter applications.

It generates projects using a robust **Feature-First Clean Architecture**, pre-configured with **Riverpod**, **Drift (SQLite)**, **Freezed**, **Localization (l10n)**, and separate environments (Dev/Prod).

## ✨ Features

*   **Clean Architecture:** Feature-first folder structure (`core`, `features`, `config`).
*   **State Management:** Riverpod (with code generation).
*   **Local Database:** Drift (SQLite) pre-configured (Optional).
*   **Environments:** Separate entry points (`main.dart` for Prod, `main_dev.dart` for Dev).
*   **Localization:** Auto-configured `l10n` with English and Vietnamese examples.
*   **Automated Setup:** Automatically runs `flutter create`, `flutter pub get`, and `build_runner` upon generation.

---

## 🛠 Prerequisites

Before using or modifying this tool, ensure you have the following installed:

1.  **Flutter SDK**: [Install Flutter](https://flutter.dev/docs/get-started/install)
2.  **Dart SDK**: Included with Flutter.
3.  **Mason CLI** (Required for bundling the template):
    ```bash
    dart pub global activate mason_cli
    ```

---

## 🚀 Usage (Running the Tool)

You can run the tool directly from the source code without compiling it.

1.  **Navigate to the CLI directory:**
    ```bash
    cd cli_tool
    ```

2.  **Install Dependencies:**
    ```bash
    dart pub get
    ```

3.  **Run the Generator:**
    ```bash
    dart run bin/flutter_expert_cli.dart
    ```

4.  **Follow the Prompts:**
    *   **Project Name:** (e.g., `my_awesome_app`)
    *   **Organization:** (e.g., `com.example`)
    *   **Description:** A short description.
    *   **Include Drift?** (y/n)

The tool will create the project folder, generate platform files (Android/iOS), install dependencies, and run code generation.

---

## 📦 Building a Standalone Binary (.exe)

To share this tool with your team or use it globally on your machine without running Dart commands:

1.  **Compile the executable:**
    Inside the `cli_tool` folder, run:
    ```bash
    dart compile exe bin/flutter_expert_cli.dart -o flutter_expert.exe
    ```

2.  **Run it:**
    ```bash
    ./flutter_expert.exe
    ```

    *(Tip: Add this file to your system's PATH variables to run `flutter_expert` from anywhere).*

---

## 🔧 Development (Modifying the Template)

The project consists of two main parts:
1.  **The Brick (Template):** Located in `bricks/flutter_clean_arch/`.
2.  **The CLI (Logic):** Located in `cli_tool/`.

### How to modify the template:

1.  **Edit the files:**
    Navigate to `bricks/flutter_clean_arch/__brick__/`.
    Modify any file inside (e.g., `pubspec.yaml`, `lib/app.dart`, etc.).

2.  **Re-bundle the Brick (CRITICAL STEP):**
    The CLI tool uses a *bundled* version of your template (a Dart file). **Every time you change the template files, you must regenerate this bundle.**

    Run this command from the **root** of the workspace (`my_flutter_generator`):

    ```bash
    mason bundle -t dart flutter_clean_arch -o cli_tool/lib/flutter_clean_arch_bundle.dart
    ```

3.  **Run the CLI:**
    Now run the CLI again to test your changes.

---

## 📂 Generated Project Structure

The generated Flutter project will look like this:

```text
lib/
├── bootstrap.dart       # App initialization & Error handling
├── main.dart            # Production entry point
├── main_dev.dart        # Development entry point
├── app.dart             # Root Widget (MaterialApp, Theme, Routing)
├── config/              # App Configuration (Env variables)
├── core/                # Shared code
│   ├── network/         # Dio Client
│   ├── services/        # Logger, etc.
│   ├── errors/          # Failure classes
│   └── utils/           # Shared Preferences, Observer
├── features/            # Feature-based modules
│   ├── auth/
│   └── dashboard/
└── l10n/                # Localization (.arb files)
```

---

## ⚠️ Troubleshooting

**Error: "Target of URI doesn't exist..." in `cli_tool/bin`**
*   Ensure you ran the `mason bundle` command (Step 2 in Development).
*   Ensure `cli_tool/lib/flutter_clean_arch_bundle.dart` is a **file**, not a folder.

**Error: "Version solving failed"**
*   Run `dart pub get` inside `cli_tool`.
*   Ensure `mason` and `mason_logger` versions in `pubspec.yaml` are compatible.

---

## 📄 License

MIT License. See LICENSE for details.