# Aplikasi Chatting - Firebase Cloud Messaging (FCM)

Aplikasi Chatting merupakan project pengembangan aplikasi mobile berbasis Flutter yang menggunakan **Firebase Cloud Messaging (FCM)** untuk mengirimkan notifikasi pesan secara real-time kepada pengguna lain.

Project ini dibuat untuk memenuhi tugas perkuliahan, yaitu mengimplementasikan fitur **chatting antar pengguna** dengan memanfaatkan FCM sebagai media pengiriman notifikasi ketika terdapat pesan baru. Pengguna dapat membuka halaman chatting melalui dashboard, memilih teman, mengirim pesan, menerima notifikasi pesan masuk, serta melihat status pesan yang sudah terbaca.

## Tujuan Project

1. Mengimplementasikan fitur chatting antar pengguna pada aplikasi mobile Flutter.
2. Mengintegrasikan Firebase Cloud Messaging (FCM) untuk notifikasi pesan baru.
3. Menampilkan menu atau tombol chatting pada halaman Dashboard.
4. Menampilkan daftar teman atau daftar percakapan yang dapat dipilih pengguna.
5. Mengirim dan menerima pesan melalui halaman ruang chatting.
6. Menampilkan notifikasi pesan masuk pada perangkat teman penerima.
7. Mencatat dan menampilkan status pesan yang sudah terbaca oleh penerima.

## Fitur Aplikasi

### Dashboard

- Menampilkan informasi pengguna yang sedang login.
- Menampilkan menu **Chat** untuk membuka daftar percakapan.
- Menampilkan jumlah pesan yang belum dibaca melalui badge notifikasi.
- Menampilkan menu notifikasi atau inbox apabila tersedia pada aplikasi.

### Daftar Chatting

- Menampilkan daftar teman atau pengguna yang dapat diajak chatting.
- Menampilkan nama teman pada setiap daftar percakapan.
- Menampilkan pesan terakhir dari setiap percakapan.
- Menampilkan waktu pesan terakhir dikirim.
- Menampilkan jumlah pesan yang belum dibaca.
- Pengguna dapat menekan salah satu teman untuk membuka ruang chatting.

### Ruang Chatting

- Menampilkan riwayat percakapan antara pengguna dan teman.
- Pengguna dapat menulis dan mengirim pesan teks.
- Pesan yang dikirim pengguna ditampilkan pada sisi kanan.
- Pesan yang diterima dari teman ditampilkan pada sisi kiri.
- Setiap pesan menampilkan waktu pengiriman.
- Status pesan ditampilkan pada pesan yang dikirim pengguna.
- Status berubah menjadi **terbaca** setelah teman membuka percakapan dan membaca pesan tersebut.

### Notifikasi Pesan Masuk

- Teman penerima mendapatkan push notification melalui Firebase Cloud Messaging.
- Notifikasi menampilkan nama pengirim dan isi pesan.
- Ketika notifikasi ditekan, aplikasi membuka ruang chatting dengan pengirim.
- Setelah ruang chatting dibuka, pesan ditandai sebagai sudah terbaca.
- Badge jumlah pesan belum dibaca akan berkurang atau hilang setelah pesan dibaca.

## Teknologi yang Digunakan

- Flutter — Pengembangan aplikasi mobile.
- Firebase Cloud Messaging (FCM) — Layanan push notification pesan baru.
- Firebase Authentication — Autentikasi pengguna.
- Flask — Backend API untuk pengelolaan pengguna, perangkat, percakapan, dan pesan.
- MySQL — Penyimpanan data pengguna, token FCM, percakapan, pesan, dan status baca.
- REST API — Komunikasi antara aplikasi Flutter dan backend.

## Proses Pengujian

Pengujian dilakukan menggunakan dua akun pengguna, yaitu akun pengirim dan akun teman penerima.

Skenario pengujian yang dilakukan adalah sebagai berikut:

1. Pengirim melakukan login ke aplikasi.
2. Pengirim membuka halaman Dashboard.
3. Pengirim menekan menu Chat.
4. Pengirim memilih teman yang akan diajak chatting.
5. Pengirim menulis dan mengirim pesan melalui ruang chatting.
6. Backend menyimpan pesan ke database.
7. Backend mengirimkan notifikasi pesan baru melalui Firebase Cloud Messaging.
8. Teman penerima menerima notifikasi pada perangkatnya.
9. Teman membuka notifikasi atau ruang chatting.
10. Sistem memperbarui status pesan menjadi sudah terbaca.
11. Pengirim melihat perubahan status pesan pada ruang chatting.

### Hasil Pengujian

| No. | Pengujian | Hasil |
|---|---|---|
| 1 | Membuka menu Chat dari Dashboard | Berhasil |
| 2 | Menampilkan daftar teman atau percakapan | Berhasil |
| 3 | Membuka ruang chatting dengan teman | Berhasil |
| 4 | Mengirim pesan kepada teman | Berhasil |
| 5 | Teman menerima notifikasi FCM | Berhasil |
| 6 | Teman membuka pesan dari notifikasi | Berhasil |
| 7 | Status pesan berubah menjadi terbaca | Berhasil |

Berdasarkan hasil pengujian, fitur chatting dan notifikasi pesan menggunakan Firebase Cloud Messaging berhasil berjalan. Pesan yang dikirim dapat diterima oleh teman melalui notifikasi, kemudian status pesan berubah setelah pesan dibuka dan dibaca oleh penerima.

## Bukti Implementasi dan Pengujian

Seluruh screenshot berikut digunakan sebagai dokumentasi bahwa fitur Dashboard, daftar chatting, ruang chatting, notifikasi pesan masuk, dan status terbaca telah berhasil diimplementasikan.

### 1. Tampilan Dashboard

Screenshot halaman Dashboard yang menampilkan menu Chat dan jumlah pesan yang belum dibaca.

![Dashboard Aplikasi](screenshots/homepage.png)

### 2. Halaman Daftar Chatting

Screenshot halaman daftar chatting yang menampilkan daftar teman atau percakapan yang tersedia.

![Halaman Daftar Chatting](screenshots/daftar-chatting.png)

### 3. Ruang Chatting dengan Teman

Screenshot ruang chatting dari sisi pengirim ketika mengirim pesan kepada teman.

![Ruang Chatting dengan Teman](screenshots/chatting-teman.png)

### 4. POV Teman Menerima Pesan

Screenshot dari sisi teman penerima ketika menerima notifikasi pesan baru melalui Firebase Cloud Messaging.

![Notifikasi Pesan Masuk pada Perangkat Teman](screenshots/pesan-masuk.png)

### 5. POV Teman Membuka Pesan

Screenshot ruang chatting dari sisi teman setelah membuka notifikasi dan membaca pesan yang diterima.

![Ruang Chatting dari Sisi Teman](screenshots/teman-buka-chat.png)

### 6. Status Pesan Sudah Terbaca

Screenshot dari sisi pengirim yang menunjukkan status pesan telah berubah menjadi sudah terbaca setelah teman membuka percakapan.

![Status Pesan Sudah Terbaca](screenshots/status-pesan-dibaca.png)

## Alur Kerja Sistem

1. Pengguna melakukan login pada aplikasi mobile.
2. Perangkat pengguna didaftarkan dan token FCM disimpan pada database.
3. Pengguna membuka halaman Dashboard.
4. Pengguna menekan menu Chat.
5. Aplikasi menampilkan daftar teman atau daftar percakapan.
6. Pengguna memilih teman dan membuka ruang chatting.
7. Pengguna menulis dan mengirim pesan.
8. Backend menyimpan pesan ke database dengan status belum terbaca.
9. Backend mengambil token FCM milik teman penerima.
10. Backend mengirimkan notifikasi pesan baru melalui Firebase Cloud Messaging.
11. Teman penerima menerima push notification pada perangkatnya.
12. Teman menekan notifikasi dan diarahkan ke ruang chatting.
13. Aplikasi mengirimkan permintaan ke backend untuk memperbarui status pesan menjadi sudah terbaca.
14. Status pesan pada sisi pengirim berubah menjadi terbaca.
15. Jumlah pesan belum dibaca pada Dashboard dan daftar chatting diperbarui.
