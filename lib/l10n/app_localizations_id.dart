// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get bookCatalog => 'Katalog Buku';

  @override
  String get addBook => 'Tambah Buku';

  @override
  String get delete => 'Hapus';

  @override
  String get title => 'Judul';

  @override
  String get author => 'Penulis';

  @override
  String get readingStatus => 'Status Baca';

  @override
  String get notRead => 'Belum Dibaca';

  @override
  String get read => 'Sudah Dibaca';

  @override
  String get location => 'Lokasi';

  @override
  String get darkMode => 'Mode Gelap';

  @override
  String get enterBookTitle => 'Masukkan judul buku';

  @override
  String get enterAuthorName => 'Masukkan nama penulis';

  @override
  String get description => 'Deskripsi / Catatan';

  @override
  String get enterDescription => 'Masukkan catatan (NIM otomatis ditambahkan)';

  @override
  String get getLocation => 'Ambil Koordinat Lokasi';

  @override
  String get saveBook => 'Simpan Buku';

  @override
  String get summaryAndSettings => 'Ringkasan & Pengaturan';

  @override
  String get language => 'Bahasa';

  @override
  String get studentProfile => 'Profil Mahasiswa';

  @override
  String get enterApp => 'Masuk ke Katalog';

  @override
  String get toggleStatus => 'Ubah Status Baca';

  @override
  String get emptyValidation => 'Input tidak boleh kosong';
}
