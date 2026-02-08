# 📦 Proyek Belajar Integrasi Salesforce

## 🎯 Tujuan
Proyek ini bertujuan untuk mempelajari konsep dasar **integrasi sistem** menggunakan Salesforce, termasuk:
- Menghubungkan Salesforce dengan aplikasi eksternal (misal: REST API, SOAP API).
- Migrasi data antar platform.
- Otomatisasi proses bisnis melalui integrasi.

---

## 🛠️ Prasyarat
Sebelum memulai, pastikan Anda memiliki:
1. Akun **Salesforce Developer Edition** atau Sandbox.
2. Tools berikut:
   - [Salesforce CLI](https://developer.salesforce.com/tools/sfdxcli)
   - [Workbench](https://workbench.developerforce.com/)
   - Editor kode (VS Code, Sublime Text, dll.)
3. Pengetahuan dasar tentang:
   - Metadata API Salesforce
   - JSON/XML
   - HTTP Request (GET/POST/PATCH)

---

## 📁 Struktur Proyek
```
project-integrasi/
├── force-app/              # Kode sumber (Apex, LWC, Aura)
│   ├── main/
│   │   └── default/
│   │       ├── objects/    # Objek kustom dan field
│   │       ├── flexipages/ # Halaman Lightning
│   │       └── classes/    # Apex Classes
├── config/                # Konfigurasi integrasi
│   └── package.xml        # Metadata yang digunakan
├── docs/                  # Dokumentasi teknis
└── README.md              # Panduan proyek
```

---

## 🚀 Langkah Penggunaan

### 1. Clone Repository
```bash
git clone https://github.com/namamu/proyek-integrasi.git
cd proyek-integrasi
```

### 2. Konfigurasi Salesforce CLI
1. Login ke org target:
   ```bash
   sfdx force:auth:web:login -a myOrgAlias
   ```
2. Set default org:
   ```bash
   sfdx force:config:set defaultusername=myOrgAlias
   ```

### 3. Deploy Metadata
Gunakan `package.xml` untuk deploy komponen ke Salesforce:
```bash
sfdx force:source:convert -d mdapiTemp
sfdx force:mdapi:deploy -d mdapiTemp
```

### 4. Uji Integrasi
Contoh pengujian integrasi:
- **API Call**: Gunakan Postman untuk mengakses endpoint `/services/apexrest/v1/data`.
- **Data Sync**: Lakukan migrasi data dari CSV ke objek `Holdings__c`.

---

## 🔗 Komponen Utama
| Komponen          | Deskripsi                                                                 |
|-------------------|---------------------------------------------------------------------------|
| **Custom Object** | `Holdings__c` untuk menyimpan data portofolio investasi.                 |
| **FlexiPage**     | `Holding_Record_Page` untuk tampilan halaman detail holding.             |
| **Apex Class**    | `IntegrationController` untuk logika integrasi dengan sistem eksternal.  |
| **Profile**       | `Admin` dan `Standard User` untuk kontrol izin akses.                    |

---

## 📚 Sumber Belajar
1. [Dokumentasi Salesforce Integration](https://developer.salesforce.com/docs/atlas.en-us.integration.meta/integration/)
2. [Tutorial REST API Salesforce](https://trailhead.salesforce.com/content/learn/modules/api_basics)
3. [Metadata API Guide](https://developer.salesforce.com/docs/atlas.en-us.api_meta.meta/api_meta/meta_intro.htm)

---

## 🤝 Kontribusi
Jika ingin berkontribusi:
1. Fork repository ini.
2. Buat branch baru: `git checkout -b feature/nama-fitur`.
3. Commit perubahan: `git commit -m "Tambahkan fitur X"`.
4. Buat Pull Request.

---

## ⚠️ Catatan Penting
- Pastikan semua perubahan diuji di Sandbox sebelum deploy ke Produksi.
- Backup metadata secara berkala menggunakan `sfdx force:source:retrieve`.

---

## 📜 Lisensi
Proyek ini dilisensikan di bawah [MIT License](LICENSE).

---

Anda bisa menyesuaikan konten README ini dengan fokus spesifik proyek Anda (misal: integrasi dengan Slack, Google Sheets, atau sistem legacy). Selamat belajar! 😊
