# Custom Image Slider Widget for FlutterFlow

This directory contains a custom Flutter widget designed for use in FlutterFlow applications.

## Widget: ImageSliderWidget

A horizontal image slider that displays images from a Firebase collection with a slider control underneath for navigation.

### Features

- Displays images from Firebase Firestore collection `campaign_images`
- Horizontal scrollable row with images
- 75x75 px images with 8px rounded corners
- Slider control synchronized with scroll position
- Tap to select images
- Saves selected image URL to `FFAppState().campaignImageSelection`
- Visual indicator (border) shows currently selected image
- Loading and error states handled gracefully

## Setup Instructions for FlutterFlow

### Step 1: Add Required Dependencies

In your FlutterFlow project, ensure you have the following dependencies in `pubspec.yaml`:

```yaml
dependencies:
  cloud_firestore: ^4.13.0
```

### Step 2: Add the Custom Widget to FlutterFlow

1. **Open your FlutterFlow project**
2. **Navigate to Custom Code** → **Add** → **Custom Widget**
3. **Name the widget**: `ImageSliderWidget`
4. **Copy and paste** the code from `image_slider_widget.dart` into the widget editor
5. **Add Widget Parameters** (optional):
   - `width` (double, optional) - Width of the widget container
   - `height` (double, optional) - Height of the widget container (default: 140)

### Step 3: Set Up FFAppState Variable

1. **Go to App State** in FlutterFlow
2. **Add a new App State variable**:
   - **Name**: `campaignImageSelection`
   - **Type**: `String`
   - **Default Value**: `''` (empty string)
   - **Persisted**: Optional (check if you want to persist across sessions)

### Step 4: Set Up Firebase Collection

1. **In Firebase Console**, ensure you have a collection named `campaign_images`
2. **Each document** should have a field:
   - **Field name**: `imageUrl`
   - **Type**: String
   - **Value**: Full URL to the image

Example document structure:
```json
{
  "imageUrl": "https://example.com/image1.jpg"
}
```

### Step 5: Add Widget to Your Page

1. **In FlutterFlow Page Builder**, drag the **Custom Widget** component onto your page
2. **Select** `ImageSliderWidget` from the dropdown
3. **Set dimensions**:
   - **Width**: Set to desired width (e.g., full width of container)
   - **Height**: Set to at least 140 (to accommodate images + slider)

### Step 6: Use the Selected Image

The selected image URL is automatically saved to `FFAppState().campaignImageSelection`. You can use this in your app by:

1. **Displaying the selected image** elsewhere:
   - Add an Image widget
   - Set image source to `FFAppState().campaignImageSelection`

2. **Using in actions/logic**:
   - Access `FFAppState().campaignImageSelection` in custom actions
   - Use in conditional visibility
   - Pass to backend API calls

## Widget Behavior

### Image Selection
- Tap any image to select it
- Selected image gets a colored border (using your app's primary color)
- Selection is saved to `FFAppState().campaignImageSelection`

### Scrolling
- Swipe horizontally to scroll through images
- Use the slider underneath to navigate
- Slider position syncs with scroll position automatically

### Loading States
- Shows loading spinner while fetching images from Firebase
- Shows "No images available" if collection is empty
- Shows broken image icon if an image fails to load

## Customization

### Styling

The widget uses FlutterFlow's theme system. To customize:

- **Primary color** (selected border, slider): Set in FlutterFlow Theme Settings
- **Background colors**: Automatically uses theme's background colors
- **Text styles**: Uses theme's bodyMedium style

### Modifying Image Size

To change image dimensions, edit these values in the code:

```dart
// Find these lines and modify:
width: 75,  // Change to desired width
height: 75, // Change to desired height

// And in borderRadius:
borderRadius: BorderRadius.circular(8), // Change radius value
```

### Changing Firebase Collection

To use a different collection, modify line 40:

```dart
.collection('campaign_images')  // Change to your collection name
```

To use a different field name, modify line 45:

```dart
.map((doc) => doc.data()['imageUrl'] as String?)  // Change 'imageUrl'
```

## Troubleshooting

### Images not loading
1. Check Firebase security rules allow read access to `campaign_images` collection
2. Verify image URLs in Firebase are valid and publicly accessible
3. Check Firebase is properly initialized in your FlutterFlow project

### Selected image not saving
1. Verify `campaignImageSelection` exists in FFAppState
2. Check the variable name matches exactly (case-sensitive)
3. Ensure FFAppState is properly configured in your project

### Widget not displaying
1. Ensure container height is at least 140 pixels
2. Check all required dependencies are installed
3. Verify FlutterFlow custom code compilation succeeded

## File Location

- **Widget Code**: `flutter_widgets/custom_widgets/image_slider_widget.dart`
- **Documentation**: `flutter_widgets/README.md`

## Support

For issues or questions, please refer to:
- [FlutterFlow Custom Widget Documentation](https://docs.flutterflow.io/customization/custom-widgets)
- [Firebase Firestore Documentation](https://firebase.google.com/docs/firestore)
