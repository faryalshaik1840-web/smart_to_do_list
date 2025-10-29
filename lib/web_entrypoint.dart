// Web entrypoint shim: forward a top-level `main` to the real app `main` in
// `lib/main.dart`. The web build generates an entrypoint that imports this
// file and expects a top-level `main` symbol. Forwarding avoids ambiguity.
// Re-export the real app entrypoint so the web bootstrap can call `main`.
// This file intentionally left blank to avoid interfering with the Flutter
// generated web bootstrap. The canonical entrypoint for the app is
// `lib/main.dart` which declares the top-level `main` function. Removing or
// keeping this file empty prevents the build system from importing an
// indirection that might not correctly expose `main` to the web bootstrap.

