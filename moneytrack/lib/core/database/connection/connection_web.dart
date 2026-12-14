import 'package:drift/drift.dart';
import 'package:drift/wasm.dart';

/// Membuka koneksi SQLite versi WebAssembly untuk Flutter Web.
///
/// Membutuhkan dua file di folder `web/`:
/// - `sqlite3.wasm`     → binary SQLite yang dikompilasi ke WebAssembly
/// - `drift_worker.js`  → web worker drift (query berjalan di luar UI thread)
///
/// Drift otomatis memilih storage terbaik yang didukung browser
/// (OPFS atau IndexedDB).
QueryExecutor openConnection() {
  return DatabaseConnection.delayed(Future(() async {
    final result = await WasmDatabase.open(
      databaseName: 'moneytrack',
      sqlite3Uri: Uri.parse('sqlite3.wasm'),
      driftWorkerUri: Uri.parse('drift_worker.js'),
    );
    return result.resolvedExecutor;
  }));
}

