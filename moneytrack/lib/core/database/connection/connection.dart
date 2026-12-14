/// Pemilih koneksi database per platform (conditional import).
///
/// - Android / iOS / desktop → `connection_native.dart`
///   (file SQLite + `NativeDatabase.createInBackground`)
/// - Web (Chrome)            → `connection_web.dart`
///   (SQLite WebAssembly, disimpan di OPFS / IndexedDB browser)
///
/// `dart:io` tidak tersedia di web, sehingga kode native tidak boleh
/// ikut ter-compile saat `flutter run -d chrome`.
library;

export 'connection_native.dart'
    if (dart.library.js_interop) 'connection_web.dart';

