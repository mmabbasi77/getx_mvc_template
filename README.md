# Flutter GetX + MVC Project Template with PowerShell Automation

A **professional** Flutter project starter kit using **GetX** and **MVC architecture**, powered by **PowerShell scripts** for lightning‑fast setup and feature creation.  
This repository provides clean structure, consistent naming conventions, and integration with `Dio` + `Interceptor` out of the box.

---

## 📂 Project Overview

This template automates:
- **Base project structure creation** (controllers, models, views, routes, core networking)
- **Home page MVC** ready to run from day one
- Feature generation with **snake_case files** and **PascalCase classes**
- Future‑ready architecture for GetX routing, bindings, and dependency injection

Scripts provided:
- `setup_base.ps1` → Creates the core skeleton + HomeView (fully runnable)
- `add_feature.ps1` → Generates MVC files for a new feature

---

## 🚀 Features

- **Dio client** with `AuthInterceptor`
- **Auto‑generated MVC folders** under `lib/app/`
- **Consistent naming conventions**:
  - Files → `snake_case`
  - Classes → `PascalCase`
- Base routing structure (`app_routes.dart` and `app_pages.dart`)
- Extensible to **auto‑register new features** in routes/pages

---

## 📂 Folder Structure

```plaintext
lib/
└── app/
    ├── controllers/
    │    └── home_controller.dart
    ├── models/
    │    └── home_model.dart
    ├── views/
    │    └── home_view.dart
    ├── routes/
    │    ├── app_pages.dart
    │    └── app_routes.dart
└── core/
    └── network/
    ├── dio_client.dart
    └── auth_interceptor.dart
