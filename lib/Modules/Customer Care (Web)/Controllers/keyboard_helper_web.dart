import 'dart:html' as html;

void openAdvancedSearchWindow() {
  final currentUrl = html.window.location.origin;
  html.window.open(
    '/',
    // '$currentUrl/?screen=advancedSearch',
    '_blank',
  );
}
