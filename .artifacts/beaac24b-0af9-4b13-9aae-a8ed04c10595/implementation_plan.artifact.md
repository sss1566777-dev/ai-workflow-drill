# Implementation Plan - Enhanced UI for Profile Settings

Enhance the UI of the Profile Settings form to be more colorful, modern, and user-friendly.

## Proposed Changes

### [Component Name]

#### [MODIFY] [main.dart](file:///C:/Users/Checking/Desktop/New folder/Assignments_FlyRank/lib/main.dart)
- Update `ThemeData` to use a more vibrant `ColorScheme` (e.g., Indigo or BlueAccent).
- Configure global `InputDecorationTheme` for consistent, modern text fields (rounded corners, filled backgrounds).

#### [MODIFY] [profile_settings_page.dart](file:///C:/Users/Checking/Desktop/New folder/Assignments_FlyRank/lib/pages/profile_settings_page.dart)
- **Header Section**: Add a `Container` with a linear gradient background behind the profile picture.
- **Card-based Layout**: Wrap the form fields in a `Card` or a `Container` with `BoxDecoration` (shadows, border-radius) to separate it from the background.
- **Avatar Styling**: Add a white border to the `CircleAvatar` to make it pop against the gradient.
- **Field Enhancements**:
    - Add descriptive headings for sections (e.g., "Personal Info", "Settings").
    - Use `prefixIcon` consistently.
- **Button Styling**: Use a full-width `FilledButton` with a custom height and rounded corners.
- **Background**: Change the scaffold background color to a very light grey to make the white cards stand out.

## Verification Plan

### Manual Verification
- Visual inspection of the new UI:
    - Check gradient header.
    - Check card elevation and shadows.
    - Check input field styling.
- Ensure all functionality (validation, toggles, save button) remains intact.
- Verify responsive behavior on the device/emulator.
