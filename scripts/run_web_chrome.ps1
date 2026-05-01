# Opens the FlyGo driver app in Chrome using Flutter's embedded server (Skyline-style).
# Same window/session Flutter drives — not a bare PHP/static URL.
Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"
Set-Location (Split-Path -Parent $PSScriptRoot)

flutter pub get
# Chrome launches automatically; press q in this terminal to quit.
flutter run -d chrome --release
