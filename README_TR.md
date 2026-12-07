# Sivas Jandarma Sosyal Tesisleri – Ücretsiz QR Menü

## 1) Veritabanı ve yönetici hesabı
1. https://supabase.com adresinde ücretsiz proje açın.
2. SQL Editor'de `supabase-setup.sql` dosyasının tamamını çalıştırın.
3. Authentication > Users bölümünden yönetici e-posta/şifresiyle kullanıcı oluşturun.
4. Kullanıcının UID değerini kopyalayıp SQL Editor'de şu komutu kendi UID'nizle çalıştırın: `insert into public.admin_users(user_id) values ('KULLANICI_UID');`
5. Project Settings > API'den Project URL ve anon/public key alın.
6. `config.js` dosyasındaki iki örnek değeri bunlarla değiştirin. **service_role key kullanmayın.**

## 2) Ücretsiz yayınlama
1. GitHub'da yeni bir **Public** repository oluşturun.
2. Bu klasördeki dosyaların tamamını (assets klasörü hariç boş olabilir) repository'nin ana dizinine yükleyin.
3. Repository > Settings > Pages > Build and deployment: Deploy from a branch; Branch `main`, folder `/ (root)` seçin.
4. GitHub Pages'in verdiği HTTPS adresini açıp menüyü kontrol edin.

## 3) QR kod
Yayın adresi açılıp test edildikten sonra o tam URL'den QR kod üretin. Bu QR'ı masalara basın. Yemek/fiyat güncellemelerinde aynı adres kullanılacağından QR değişmez.

## Yönetim paneli
Menü sayfasındaki Yönetici Girişi düğmesine tıklayın. Supabase'te oluşturduğunuz yönetici e-posta/şifresiyle girin. Yemek ekleyin, düzenleyin, pasif yapın veya silin; fotoğraf yükleyin.

Not: Menüye gerçek yemek ve fiyat örnekleri otomatik eklenmez. Supabase ve GitHub ücretsiz planlarının kullanım sınırları vardır; sağlayıcıların güncel şartlarını kontrol edin.