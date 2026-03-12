# 1. İmajı al
FROM node:20-alpine

# 2. Kullanıcıyı ve grubu oluştur
RUN addgroup app && adduser -S -G app app

# 3. Çalışma dizinini ayarla
WORKDIR /app

# 4. SADECE paket listelerini kopyala
COPY package*.json ./

# 5. Klasörün sahibini kullanıcı oluşturmadan hemen önce 'app' yap
# (Bu satır, henüz oluşmamış node_modules için de yer hazırlar)
RUN chown -R app:app /app

# 6. ARTIK KISITLI KULLANICIYA GEÇEBİLİRİZ
USER app

# 7. Kurulumu yap (Artık 'app' kullanıcısı kendi klasörüne kuruyor)
RUN npm install

# 8. Geri kalan tüm dosyaları kopyala
COPY --chown=app:app . .

# 9. Uygulamayı başlat
CMD ["npm", "run", "dev"]


# FROM node:20-alpine: Boş bir dükkan tutmak yerine, içinde ocağı ve tezgahı hazır (Node.js kurulu) küçük ve pratik bir hazır mutfak kiralıyorsun.

# RUN addgroup/adduser: Mutfağın sahibi (Root) sensin ama her işi sahibin yapması tehlikelidir. Bu yüzden "Mutfak Görevlisi" (app kullanıcısı) adında bir personel işe alıyorsun.

# WORKDIR /app: Mutfaktaki çalışma tezgahını (kesme tahtasının olduğu yer) netleştiriyorsun. "Bütün yemekler bu tezgahta yapılacak" diyorsun.

# COPY package.json: Yemek tarifleri listesini (hangi malzemelerden ne kadar lazım) masanın üzerine koyuyorsun.

# USER root & chown: Tezgahın tapusu başta dükkan sahibindeydi. Sen (sahibi olarak) personeline diyorsun ki: "Bu tezgah artık tamamen senin sorumluluğunda, buraya istediğin malzemeyi dizebilirsin."

# npm install: Tarif listesine bakıp marketten malzemeleri (kütüphaneleri) sipariş ediyorsun ve raflara diziyorsun.

# COPY . .: Elindeki özel baharatları ve ana malzemeleri (kendi yazdığın kodları) mutfağa getiriyorsun.

# EXPOSE 5713: Mutfaktaki servis penceresini açıyorsun. Garsonlar yemeği sadece bu 5713 numaralı pencereden alabilecek.

# CMD npm run dev: Ocağın altını açıyorsun ve yemek pişmeye başlıyor!