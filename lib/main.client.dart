/// The entrypoint for the **client** environment.
///
/// Runs in the browser after the pre-rendered page loads and hydrates only the
/// components annotated with @client (currently the navigation menu).
library;

// Client-specific Jaspr import.
import 'package:jaspr/client.dart';

// This file is generated automatically by Jaspr, do not remove or edit.
import 'main.client.options.dart';

void main() {
  Jaspr.initializeApp(options: defaultClientOptions);
  runApp(const ClientApp());
}
