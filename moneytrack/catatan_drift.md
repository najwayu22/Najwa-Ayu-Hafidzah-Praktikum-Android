# Catatan Telaah Kode Drift (`app_database.g.dart`)

## 1. Perbedaan `AppProfile` dengan `AppProfilesCompanion`
- **`AppProfile`** adalah *data class* utuh yang merepresentasikan satu baris data hasil pembacaan (`SELECT`) dari database. Semua kolom wajib (`non-nullable`) harus memiliki nilai pasti.
- **`AppProfilesCompanion`** adalah kelas pembantu khusus untuk operasi penulisan data (`INSERT` atau `UPDATE`). Kelas ini membungkus setiap kolom dengan tipe `Value<T>` sehingga memungkinkan pengisian data secara parsial (hanya kolom tertentu yang diubah atau diisi, sementara kolom yang memiliki nilai default atau nullable bisa dikosongkan).

## 2. Kapan menggunakan `Value()` dalam Companion?
`Value()` digunakan saat membuat atau memperbarui data menggunakan Companion ketika kita ingin memasukkan nilai eksplisit pada kolom yang bersifat opsional (memiliki `withDefault(...)` atau `.nullable()`), atau ketika ingin membedakan antara **"kolom tidak diubah/dibiarkan default"** (`Value.absent()`) dengan **"kolom diisi nilai spesifik atau sengaja di-set `null`"** (`Value(null)`).

## 3. Mengapa file `.g.dart` tidak boleh diedit manual?
File `.g.dart` merupakan file hasil generate otomatis oleh `build_runner` berdasarkan skema tabel di file `.dart` utama. Setiap kali perintah `dart run build_runner build` dijalankan ulang, seluruh isi file `.g.dart` akan ditimpa dari awal, sehingga perubahan manual apa pun akan hilang dan berisiko menyebabkan ketidakcocokan skema kompilasi.