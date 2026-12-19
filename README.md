# KasirKu — Android

Starter project aplikasi kasir toko kelontong untuk satu pengguna.

## Fitur yang sudah disiapkan
- Dashboard ringkasan penjualan dan arus kas hari ini
- Data barang: tambah, edit, hapus, stok, harga modal, harga jual
- Kasir: cari barang, keranjang sederhana, hitung total, simpan transaksi
- Stok otomatis berkurang saat penjualan diselesaikan
- Catatan pemasukan dan pengeluaran
- Laporan total penjualan dan estimasi laba kotor
- Penyimpanan lokal menggunakan Room Database (offline)

## Cara membuka
1. Instal Android Studio versi terbaru di komputer.
2. Ekstrak ZIP ini.
3. Android Studio → Open → pilih folder `KasirKuAndroid`.
4. Tunggu Gradle Sync selesai.
5. Hubungkan HP Android dengan USB debugging aktif atau gunakan emulator.
6. Tekan Run ▶ untuk memasang aplikasi.

## Catatan penting
- Ini adalah source project Android Studio, bukan APK siap instal.
- Build pertama memerlukan internet untuk mengunduh dependensi Gradle.
- Versi awal ini belum mencakup cetak struk, barcode, ekspor Excel, backup cloud, dan input nominal pembayaran/kembalian.
- Transaksi penjualan menyimpan total dan estimasi laba kotor berdasarkan harga modal saat barang dijual.
- Uji aplikasi dengan data percobaan sebelum digunakan untuk pembukuan toko sungguhan.
