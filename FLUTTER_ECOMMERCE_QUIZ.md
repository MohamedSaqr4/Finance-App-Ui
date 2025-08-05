# Flutter Ecommerce App Quiz

## Instructions
This quiz tests your knowledge of the Flutter ecommerce application codebase. Read each question carefully and select the best answer. There are 25 questions covering various aspects of the project.

---

## Questions

### 1. Project Architecture & Structure
**What is the main architectural pattern used in this Flutter ecommerce app?**
- A) MVC (Model-View-Controller)
- B) MVVM (Model-View-ViewModel)
- C) Clean Architecture with Feature-based folders
- D) BLoC (Business Logic Component)

### 2. Navigation System
**Which navigation package is used in this project?**
- A) Navigator 2.0
- B) go_router
- C) auto_route
- D) fluro

### 3. State Management
**What type of state management is primarily used in the MainNavigationViews widget?**
- A) Provider
- B) Riverpod
- C) setState (StatefulWidget)
- D) BLoC

### 4. Screen Responsiveness
**What package is used for responsive design in this app?**
- A) responsive_framework
- B) flutter_screenutil
- C) adaptive_theme
- D) flutter_responsive

### 5. Design System
**What is the primary color used throughout the app?**
- A) #FF617AFD (Blue)
- B) #FF8391A1 (Gray)
- C) #FF1F2C37 (Black)
- D) #FF9CA4AB (Light Gray)

### 6. Asset Management
**Where are the app icons stored in the project structure?**
- A) lib/assets/icons/
- B) assets/icons/
- C) lib/core/assets/icons/
- D) assets/images/icons/

### 7. Custom Widgets
**What is the default width of the CustomButton widget?**
- A) 300.w
- B) 331.w
- C) 350.w
- D) 375.w

### 8. Form Validation
**In the LoginView, what is the minimum password length required?**
- A) 4 characters
- B) 6 characters
- C) 8 characters
- D) 10 characters

### 9. Bottom Navigation
**How many tabs are there in the bottom navigation bar?**
- A) 3
- B) 4
- C) 5
- D) 6

### 10. Icon Usage
**Which icon library is used for the bottom navigation icons?**
- A) Material Icons
- B) Font Awesome
- C) Feather Icons
- D) Custom SVG icons

### 11. Route Configuration
**What is the initial route when the app starts?**
- A) /login
- B) /home
- C) /onboarding
- D) /main-navigation

### 12. Widget Structure
**What is the parent widget used in the HomeView for the main content?**
- A) Container
- B) Column
- C) SingleChildScrollView
- D) ListView

### 13. Styling Approach
**How are text styles organized in this project?**
- A) Inline styles
- B) Theme-based styles
- C) Centralized in app_text_styles.dart
- D) Individual widget styles

### 14. Authentication Flow
**What happens after successful login validation?**
- A) Navigate to home
- B) Navigate to main navigation view
- C) Show success message
- D) Navigate to profile

### 15. Custom Components
**What is the purpose of the Spacer widget in this project?**
- A) To create horizontal space
- B) To create vertical space
- C) To create both horizontal and vertical space
- D) To create responsive spacing

### 16. Dependencies
**Which package is used for charts in the statistics view?**
- A) charts_flutter
- B) fl_chart
- C) syncfusion_flutter_charts
- D) graphview

### 17. Form Fields
**What type of validation is used for email fields?**
- A) Email format validation
- B) Only null/empty validation
- C) Length validation
- D) No validation

### 18. UI Components
**What is the shape of the add button in the bottom navigation?**
- A) Square
- B) Circle
- C) Rounded rectangle
- D) Triangle

### 19. File Organization
**How are features organized in the lib directory?**
- A) By widget type
- B) By feature name
- C) By screen name
- D) Alphabetically

### 20. Theme Configuration
**Where is the app theme defined?**
- A) main.dart
- B) app_themes.dart
- C) app_colors.dart
- D) theme_config.dart

### 21. Responsive Design
**What is the design size specified in ScreenUtilInit?**
- A) 375x812
- B) 414x896
- C) 360x640
- D) 320x568

### 22. Social Authentication
**Which social login options are available in the login view?**
- A) Google, Facebook, Apple
- B) Google, Facebook, Twitter
- C) Google, Facebook, LinkedIn
- D) Google, Facebook, GitHub

### 23. Password Visibility
**How is password visibility toggled in the login form?**
- A) Checkbox
- B) Toggle button
- C) Eye icon button
- D) Switch

### 24. Navigation Methods
**What method is used to replace the current route in navigation?**
- A) context.push()
- B) context.go()
- C) context.replace()
- D) context.pop()

### 25. Widget Lifecycle
**What type of widget is MainNavigationViews?**
- A) StatelessWidget
- B) StatefulWidget
- C) InheritedWidget
- D) ProxyWidget

---

## Answer Key

1. **C** - Clean Architecture with Feature-based folders
2. **B** - go_router
3. **C** - setState (StatefulWidget)
4. **B** - flutter_screenutil
5. **A** - #FF617AFD (Blue)
6. **B** - assets/icons/
7. **B** - 331.w
8. **B** - 6 characters
9. **C** - 5
10. **B** - Font Awesome
11. **C** - /onboarding
12. **C** - SingleChildScrollView
13. **C** - Centralized in app_text_styles.dart
14. **B** - Navigate to main navigation view
15. **B** - To create vertical space
16. **B** - fl_chart
17. **B** - Only null/empty validation
18. **B** - Circle
19. **B** - By feature name
20. **B** - app_themes.dart
21. **A** - 375x812
22. **A** - Google, Facebook, Apple
23. **C** - Eye icon button
24. **C** - context.replace()
25. **B** - StatefulWidget

---

## Scoring Guide

- **25-23 correct**: Excellent! You have a deep understanding of the Flutter ecommerce app.
- **22-20 correct**: Very good! You understand most concepts well.
- **19-17 correct**: Good! You have a solid foundation with room for improvement.
- **16-14 correct**: Fair! Review the areas you missed.
- **Below 14**: Needs improvement! Consider studying the codebase more thoroughly.

---

## Learning Objectives Covered

This quiz tests knowledge of:
- Flutter project architecture and organization
- Navigation and routing
- State management patterns
- UI/UX design principles
- Custom widget development
- Form handling and validation
- Responsive design implementation
- Asset management
- Theme and styling systems
- Best practices in Flutter development 