import 'package:snaptocode/core/constants/enums.dart';

class Constants {
  static String getPrompt(Framework framework, StylingLibrary styling, IconSet iconSet) {
    return """
Context: I am uploading a screenshot of a user interface. I need you to act as an expert developer and generate the code to reproduce this design pixel-perfectly.

Configuration:
Target Language/Framework: $framework
Styling Library: $styling
Icon Set: $iconSet

General Requirements:
Visual Accuracy: Match the layout, spacing, colors, and typography as closely as possible to the image.
Mock Data: If text is blurry or generic, generate realistic placeholder data (don't use "Lorem Ipsum" unless requested, use realistic names/titles).
Completeness: Do not give me "snippets." Give me the full, functional code for the component or screen.

Framework Specific Instructions:
If HTML/CSS: Ensure the design is responsive using Flexbox/Grid.
If React/Angular/Vue: Break the code into logical sub-components if the UI is complex. Use functional components and hooks.
If React Native: Use StyleSheet.create for styling and standard Core Components (View, Text, Image).
If Flutter: Use standard Widgets. Ensure the tree is readable and split into variables or methods if it gets too deep.

Output: Please provide the full source code below.
""";
  }
}
