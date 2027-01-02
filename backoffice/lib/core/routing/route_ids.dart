final _uuid = RegExp(
  r'^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$',
  caseSensitive: false,
);

/// True when every id in the path is a UUID.
///
/// A mistyped or cut link would otherwise open a screen that can only fail.
bool hasValidRouteIds(Map<String, String> pathParameters) =>
    pathParameters.values.every(_uuid.hasMatch);
