# Project Blueprint

## Overview

This document outlines the plan for creating a Flutter application based on the provided image. The app will feature a dashboard-style home screen with various service categories.

## Style, Design, and Features

### Initial Version

*   **UI:** A home screen with an `AppBar`, an image banner, a notice section, a grid of services, and a `BottomNavigationBar`.
*   **Theme:** A color scheme with a green primary color, and custom fonts using `google_fonts`.
*   **State Management:** `provider` for theme management.
*   **Navigation:** A `BottomNavigationBar` for navigating between screens.
*   **Assets:** Placeholder images for the banner and logo.

## Current Plan

### Step 1: Basic App Structure

*   Create a `Scaffold` with an `AppBar`, a `BottomNavigationBar`, and a `body`.
*   Add `google_fonts` and `provider` to `pubspec.yaml`.
*   Create a `ThemeProvider` to manage light/dark themes.

### Step 2: Home Screen UI

*   Add an `AppBar` with a menu icon, a placeholder logo, and a "more" icon.
*   Add a `Card` with a placeholder image for the banner.
*   Add a notice `Text` widget.
*   Create a grid of services using `GridView.count`.
*   Each grid item will be a `Card` with an `Icon` and a `Text`.
*   Create a `BottomNavigationBar` with "Home," "Notifications," and "Profile" icons.

### Step 3: Theming

*   Create a `ThemeData` object with a green `ColorScheme`.
*   Use `google_fonts` for the `TextTheme`.

### Step 4: Code Quality

*   Format the code using `dart format .`.
*   Analyze the code for any issues with `flutter analyze`.
