# Sadakat Puanı
 
İnternet aboneleri için sadakat puanı uygulaması. Aboneler fatura ödedikçe ve taahhüt yeniledikçe puan kazanıyor, puanlarını ödül için harcıyor.
 
Oracle (PL/SQL), .NET 10, React ve Docker Compose kullanıyorum. Geliştirme devam ediyor, şu an yalnızca veritabanı ayağa kalkıyor.
 
## Çalıştırma
 
Docker Desktop açıkken:
 
```bash
docker compose up -d
docker compose ps
```
 
İlk seferde Oracle image'ı iniyor, biraz sürüyor. Durum `healthy` olunca bağlanılabilir:
 
- Host: `localhost:1521`
- Service name: `FREEPDB1`
- Kullanıcı / parola: `loyalty` / `Loyalty1234` (sadece yerel geliştirme için)
 
## Notlar
 
- Oracle'ı bilgisayara kurmak yerine Docker'da çalıştırdım. Projeyi açan herkeste aynı sürüm ve ayarlar olsun istedim.
- `db/sql` altındaki dosyalar veritabanı ilk açıldığında sırayla çalışıyor.
 
## Yapay zeka kullanımı
 
Kurulum adımlarında, Docker Compose dosyasında, `db` altındaki script'lerde ve bu README'nin taslağında Claude'dan yardım aldım.
