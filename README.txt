VAULTFOLIO ONLINE - PAKET AWAL

Isi:
- index.html: dashboard Vaultfolio dengan login, signup, dan sinkronisasi cloud.
- supabase_setup.sql: tabel dan kebijakan keamanan RLS.

CARA MEMASANG DATABASE
1. Masuk ke Supabase Dashboard untuk project Vaultfolio.
2. Buka SQL Editor > New query.
3. Buka file supabase_setup.sql, salin seluruh isinya, lalu tempel ke SQL Editor.
4. Klik Run.
5. Di Authentication > URL Configuration, atur Site URL ke domain aplikasi setelah domain siap. Untuk uji coba, gunakan URL deployment Vercel.
6. Pastikan konfirmasi email diatur sesuai kebutuhan.

CARA MENJALANKAN
- index.html bisa diuji di hosting statis/localhost. Untuk publikasi, unggah folder ini ke repository GitHub lalu import ke Vercel.
- Project URL dan publishable key sudah diisi di index.html. Publishable key memang bersifat publik; keamanan data bergantung pada login dan RLS.
- JANGAN pernah menaruh Supabase Secret Key atau service_role key di HTML/browser.

CATATAN PENTING
- Paket ini mengaktifkan login dan sinkronisasi data portofolio ke tabel portfolio_data.
- Harga BTC dan NAB reksadana belum diaktifkan dalam paket awal ini. Integrasi harga membutuhkan sumber data yang tervalidasi dan aturan pembaruan masing-masing produk. NAB reksadana umumnya bukan tick real-time.
- Data lokal yang sudah ada akan diunggah ke cloud saat akun pertama kali login jika belum ada data cloud. Jika cloud sudah berisi data, data cloud akan menggantikan tampilan lokal pada perangkat tersebut.
- Sebelum menjalankan, simpan backup JSON dari dashboard offline lama.
