# Sistem Manajemen Janji Temu Pasien Berbasis n8n

## Deskripsi Proyek

Sistem Manajemen Janji Temu Pasien adalah solusi otomatisasi lengkap yang dibangun menggunakan platform n8n untuk mengelola proses janji temu pasien di klinik atau rumah sakit. Sistem ini mengintegrasikan berbagai kanal komunikasi seperti SMS, WhatsApp, dan email untuk memberikan pengalaman yang mulus bagi pasien dan staf medis.

### Fitur Utama

- **Pemesanan Janji Temu Otomatis**: Pasien dapat memesan janji temu melalui berbagai kanal
- **Pengingat Otomatis**: Sistem mengirim pengingat sebelum jadwal janji temu
- **Manajemen Database**: Integrasi dengan PostgreSQL untuk penyimpanan data yang aman
- **Multi-Kanal Komunikasi**: Dukungan SMS, WhatsApp, dan email
- **Dashboard Monitoring**: Pemantauan real-time melalui antarmuka n8n
- **Skalabilitas Tinggi**: Dapat menangani volume pasien yang besar

## Arsitektur Sistem

### Komponen Utama

1. **n8n Workflow Engine**: Otak dari sistem yang mengatur alur kerja
2. **Database PostgreSQL**: Penyimpanan data pasien dan janji temu
3. **Gateway SMS/WhatsApp**: Integrasi dengan penyedia layanan komunikasi
4. **Webhook API**: Antarmuka untuk integrasi dengan sistem eksternal

### Alur Kerja

```
Pasien Memesan → Validasi Data → Simpan ke Database → Kirim Konfirmasi → Pengingat Otomatis
```

## Persyaratan Sistem

### Perangkat Lunak

- **n8n**: Versi 2.1.4 atau lebih baru
- **Node.js**: Versi 16.x atau lebih baru
- **PostgreSQL**: Versi 12.x atau lebih baru
- **npm**: Untuk manajemen dependensi

### Perangkat Keras

- **RAM**: Minimum 4GB, direkomendasikan 8GB
- **Storage**: Minimum 10GB ruang kosong
- **CPU**: Dual-core processor atau lebih baik

## Instalasi dan Setup

### Langkah 1: Persiapan Lingkungan

1. Pastikan PostgreSQL terinstal dan berjalan
2. Install n8n secara global:
   ```bash
   npm install -g n8n
   ```

### Langkah 2: Setup Database

1. Buat database baru:
   ```sql
   CREATE DATABASE appointment_system;
   ```

2. Jalankan script schema.sql untuk membuat tabel:
   ```bash
   psql -d appointment_system -f schema.sql
   ```

### Langkah 3: Konfigurasi n8n

1. Buat direktori proyek:
   ```bash
   mkdir ~/n8n-appointment-system
   cd ~/n8n-appointment-system
   ```

2. Buat file .env dengan konfigurasi berikut:
   ```
   N8N_PROTOCOL=https
   N8N_HOST=localhost
   N8N_PORT=5678
   N8N_ENCRYPTION_KEY=your_encryption_key_here

   DB_TYPE=postgresdb
   DB_POSTGRESDB_HOST=localhost
   DB_POSTGRESDB_PORT=5432
   DB_POSTGRESDB_DATABASE=appointment_system
   DB_POSTGRESDB_USER=your_db_user
   DB_POSTGRESDB_PASSWORD=your_db_password
   ```

### Langkah 4: Import Workflow

1. Jalankan n8n:
   ```bash
   n8n start --tunnel
   ```

2. Akses n8n UI di `http://localhost:5678`
3. Import file `patient_appointment_management_system.json`

### Langkah 5: Konfigurasi Kredensial

Konfigurasikan kredensial berikut di n8n UI:

- **Database Connection**: Koneksi PostgreSQL
- **SMS Gateway**: API key dan konfigurasi SMS provider
- **WhatsApp Business API**: Token akses dan konfigurasi
- **Email Service**: SMTP settings untuk email

## Penggunaan Sistem

### Untuk Pasien

1. **Pemesanan Janji Temu**:
   - Kirim pesan ke nomor WhatsApp klinik
   - Format: "JADWAL [nama] [tanggal] [waktu] [dokter]"

2. **Konfirmasi**: Sistem akan mengirim konfirmasi otomatis

3. **Pengingat**: Mendapat pengingat 24 jam sebelum janji temu

### Untuk Staf Medis

1. **Monitoring Dashboard**: Akses n8n UI untuk melihat status janji temu
2. **Manajemen Data**: Update informasi pasien melalui database
3. **Laporan**: Generate laporan janji temu harian/mingguan

## Testing

Jalankan script testing untuk memverifikasi fungsionalitas:

```bash
node test-workflow.js
```

Script ini akan menguji:
- Koneksi webhook
- Trigger manual
- Koneksi database
- Gateway SMS
- Integrasi WhatsApp

## Keamanan

### Enkripsi Data

- Semua data sensitif dienkripsi menggunakan AES-256
- Kunci enkripsi disimpan dalam variabel lingkungan

### Akses Kontrol

- Autentikasi dua faktor untuk akses admin
- Role-based access control (RBAC)
- Logging semua aktivitas sistem

### Backup dan Recovery

- Backup otomatis database harian
- Export workflow mingguan
- Disaster recovery plan tersedia

## Performa dan Skalabilitas

### Optimasi Performa

- Connection pooling untuk database
- Caching untuk data yang sering diakses
- Asynchronous processing untuk operasi berat

### Monitoring

- Real-time monitoring melalui n8n UI
- Alert sistem untuk error kritis
- Performance metrics dashboard

## Dukungan dan Maintenance

### Dokumentasi Teknis

- API documentation lengkap
- Workflow diagram detail
- Troubleshooting guide

### Update dan Upgrade

- Regular security updates
- Feature enhancements berdasarkan feedback
- Compatibility testing untuk versi n8n terbaru


## Kontribusi

Untuk kontribusi kode atau improvement, silakan buat pull request dengan deskripsi yang jelas tentang perubahan yang diusulkan.

## Disclaimer

Sistem ini disediakan "sebagaimana adanya" tanpa jaminan apapun. Pengguna bertanggung jawab atas penggunaan sistem ini sesuai dengan regulasi kesehatan dan privasi data yang berlaku.