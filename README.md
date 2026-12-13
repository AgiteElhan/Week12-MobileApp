# Notifikasi Kampus - Firebase Cloud Messaging (FCM)

Aplikasi Notifikasi Kampus merupakan project pengembangan aplikasi mobile berbasis Flutter yang menggunakan **Firebase Cloud Messaging (FCM)** untuk mengirim dan menerima push notification.

Project ini dibuat untuk memenuhi tugas perkuliahan, yaitu melakukan penyesuaian kode pada halaman **Homepage menggunakan kode yang diberikan oleh dosen**, kemudian mengimplementasikan fitur pengiriman notifikasi kepada 6 orang teman.

Pengujian dilakukan dengan mengirimkan notifikasi secara individual kepada setiap penerima. Hasil pengujian menunjukkan bahwa seluruh notifikasi berhasil dikirim melalui FCM dan berhasil dibuka oleh masing-masing penerima.

## Tujuan Project

1. Mengimplementasikan kode Homepage sesuai dengan kode yang diberikan oleh dosen.
2. Mengintegrasikan Firebase Cloud Messaging (FCM) untuk pengiriman push notification.
3. Mengirimkan notifikasi kepada 6 orang teman melalui web admin.
4. Menampilkan detail notifikasi pada aplikasi mobile.
5. Mencatat status baca notifikasi dan menampilkannya pada halaman riwayat web admin.

## Fitur Aplikasi

### Aplikasi Mobile
- Menerima push notification menggunakan Firebase Cloud Messaging.
- Menampilkan notifikasi pada perangkat penerima.
- Menampilkan halaman Detail Notif ketika notifikasi dibuka.
- Menampilkan judul dan isi notifikasi.
- Menampilkan data tambahan (data payload), seperti kategori dan notification_id.
- Mencatat status baca notifikasi.

### Web Admin
- **Kirim Notifikasi** — Mengirim notifikasi kepada pengguna yang dipilih.
- **Data User** — Mengelola data pengguna penerima notifikasi.
- **Device** — Mengelola perangkat dan token FCM.
- **Riwayat Notifikasi** — Melihat daftar notifikasi yang telah dikirim.
- **Status Baca** — Memantau apakah notifikasi sudah dibaca oleh penerima.

## Teknologi yang Digunakan

- Flutter — Pengembangan aplikasi mobile.
- Firebase Cloud Messaging (FCM) — Layanan push notification.
- Firebase Authentication — Autentikasi pengguna.
- MySQL — Penyimpanan data pengguna, perangkat, dan riwayat notifikasi.
- Web Admin — Pengelolaan pengiriman dan pemantauan notifikasi.

## Proses Pengujian

Pengujian dilakukan dengan mengirimkan notifikasi kepada 6 orang teman secara individual melalui halaman web admin.

### Daftar Penerima Notifikasi

| No. | Penerima | Email | Notification ID | Status |
|---|---|---|---|---|
| 1 | Juna | junaa@gmail.com | 7 | Berhasil dibaca |
| 2 | Dafa | dafa@gmail.com | 8 | Berhasil dibaca |
| 3 | Raka | raka@gmail.com | 9 | Berhasil dibaca |
| 4 | Ical | ical@gmail.com | 10 | Berhasil dibaca |
| 5 | Tama | taama@gmail.com | 11 | Berhasil dibaca |
| 6 | Fadhil | fadhil@test.com | 12 | Berhasil dibaca |

**Hasil pengujian:**
- Total penerima: 6 orang.
- Notifikasi berhasil dikirim: 6 notifikasi.
- Status pengiriman FCM: 1 OK untuk setiap penerima.
- Notifikasi berhasil dibaca: 6 notifikasi.

## Bukti Implementasi dan Pengujian

Seluruh screenshot berikut digunakan sebagai dokumentasi bahwa perubahan Homepage dan fitur pengiriman notifikasi telah berhasil diimplementasikan.

### 1. Tampilan Homepage

Screenshot halaman Homepage setelah menggunakan kode yang diberikan oleh dosen.

![Homepage Aplikasi](screenshots/homepage.png)

### 2. Bukti Detail Notifikasi pada 6 Penerima

Berikut merupakan bukti tampilan Detail Notif pada masing-masing perangkat penerima.

**1. Juna**

![Detail Notifikasi Juna](screenshots/detail-juna.png)

**2. Dafa**

![Detail Notifikasi Dafa](screenshots/detail-dafa.png)

**3. Raka**

![Detail Notifikasi Raka](screenshots/detail-raka.png)

**4. Ical**

![Detail Notifikasi Ical](screenshots/detail-ical.png)

**5. Tama**

![Detail Notifikasi Tama](screenshots/detail-tama.png)

**6. Fadhil**

![Detail Notifikasi Fadhil](screenshots/detail-fadhil.png)

### 3. Bukti Status Baca pada Web Admin

Web admin menyediakan halaman Riwayat Notifikasi untuk memantau status pengiriman dan pembacaan notifikasi oleh penerima.

**A. Sebelum Notifikasi Dibaca**

Pada screenshot berikut, notifikasi sudah berhasil dikirim melalui FCM, tetapi sebagian penerima belum membuka notifikasi. Status baca masih menunjukkan `0 / 1`.

![Riwayat Sebelum Dibaca](screenshots/admin-sebelum-dibaca.png)

**B. Setelah Notifikasi Dibaca**

Setelah masing-masing penerima membuka notifikasi pada aplikasi mobile, status baca diperbarui pada halaman Riwayat Notifikasi.

Status `1 / 1` menunjukkan bahwa notifikasi telah dibaca oleh penerima.

![Riwayat Setelah Dibaca](screenshots/admin-sesudah-dibaca.png)

## Data Payload Notifikasi

Setiap notifikasi membawa data tambahan (data payload) yang digunakan untuk mengidentifikasi jenis dan ID notifikasi.

Contoh payload:

```json
{
  "kategori": "pengumuman",
  "notification_id": "7"
}
```

Nilai `notification_id` disesuaikan dengan masing-masing notifikasi, mulai dari ID 7 sampai ID 12.

Data tersebut dapat dilihat pada halaman Detail Notif di aplikasi mobile.

## Alur Kerja Sistem

1. Pengguna melakukan login pada aplikasi mobile.
2. Perangkat pengguna didaftarkan dan token FCM disimpan pada database.
3. Admin membuka web admin Notifikasi Kampus.
4. Admin memilih menu Kirim Notifikasi.
5. Admin mengisi judul, isi pesan, dan menentukan penerima.
6. Backend mengirimkan notifikasi melalui Firebase Cloud Messaging.
7. Perangkat penerima menerima push notification.
8. Penerima membuka notifikasi dan melihat Detail Notif.
9. Sistem mencatat status pembacaan notifikasi.
10. Admin dapat melihat perubahan status baca melalui menu Riwayat Notifikasi.
