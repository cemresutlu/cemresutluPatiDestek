/* ==========================================================================
   PATİDESTEK 🐾 - ANA JAVASCRIPT DOSYASI
   Modüller:
   - QR Kod Dijital Tasma / Küpe Sistemi
   - Dijital Sağlık Karnesi & Zaman Tüneli (Aşı, Kısırlaştırma, Tedavi)
   - Vatandaş / Gönüllü Canlı Gözlem Bildirimi
   - İnteraktif Harita (Leaflet.js) & Geolocation (GPS)
   - Fotoğraf Yükleme & Canvas Sıkıştırma
   - Kayıt & Yardım Çağrısı Yönetimi (CRUD & Durum Takibi)
   - Karanlık Mod & JSON Yedekleme
   ========================================================================== */

// --- 1. DOM ELEMANLARI ---
const hayvanFormu = document.getElementById("hayvanFormu");
const hayvanListesi = document.getElementById("hayvanListesi");
const yardimFormu = document.getElementById("yardimFormu");
const bildirimSonucu = document.getElementById("bildirimSonucu");
const hayvanArama = document.getElementById("hayvanArama");
const turFiltresi = document.getElementById("turFiltresi");
const durumFiltresi = document.getElementById("durumFiltresi");

// Küpe No Üretme Butonu
const kupeUretBtn = document.getElementById("kupeUretBtn");
const hayvanKupeNoInput = document.getElementById("hayvanKupeNo");

// Fotoğraf Yükleme
const hayvanFotoInput = document.getElementById("hayvanFoto");
const fotoTaslak = document.getElementById("fotoTaslak");
const fotoOnizlemeKapsayici = document.getElementById("fotoOnizlemeKapsayici");
const fotoOnizlemeImg = document.getElementById("fotoOnizlemeImg");
const fotoKaldirBtn = document.getElementById("fotoKaldirBtn");
let yuklenenFotoBase64 = "";

// Tema & Navigasyon
const temaDegistirBtn = document.getElementById("temaDegistirBtn");
const mobilMenuBtn = document.getElementById("mobilMenuBtn");
const anaNav = document.getElementById("anaNav");
const yukariCikBtn = document.getElementById("yukariCikBtn");

// Modallar
const qrModal = document.getElementById("qrModal");
const profilModal = document.getElementById("profilModal");
const sahiplenModal = document.getElementById("sahiplenModal");
const sahiplenForm = document.getElementById("sahiplenForm");
const duzenleModal = document.getElementById("duzenleModal");
const duzenleForm = document.getElementById("duzenleForm");
const acilRehberModal = document.getElementById("acilRehberModal");
const acilRehberBtn = document.getElementById("acilRehberBtn");
const nobetciVetBtn = document.getElementById("nobetciVetBtn");

// Alt Formlar (Sağlık & Gözlem)
const yeniSaglikFormu = document.getElementById("yeniSaglikFormu");
const yeniGozlemFormu = document.getElementById("yeniGozlemFormu");

// Dışa / İçe Aktar
const disaAktarBtn = document.getElementById("disaAktarBtn");
const iceAktarInput = document.getElementById("iceAktarInput");

// Aktif Seçili Hayvan ID'si (QR ve Profil işlemleri için)
let aktifQRHayvanId = null;
let aktifProfilHayvanId = null;

// --- 2. BAŞLANGIÇ VERİLERİ (SEED DATA) ---
const ornekHayvanlar = [
    {
        id: 1710000001,
        ad: "Pamuk",
        tur: "Kedi",
        kupeNo: "TR-PATI-32-0041",
        renk: "Beyaz & Sarı Tekir",
        kisir: "Evet (Kısırlaştırıldı)",
        asi: "Aşıları Tam",
        saglik: "Sağlıklı & Neşeli",
        durum: "Sahiplendirilmeyi Bekliyor",
        konum: "Isparta Merkez, Kafeler Cad.",
        lat: 37.7648,
        lng: 30.5566,
        foto: "https://images.unsplash.com/photo-1514888286974-6c03e2ca1dba?auto=format&fit=crop&w=400&q=80",
        aciklama: "Çok uysal, kısırlaştırılmış ve aşıları tam bir prenses. Sıcak bir yuva bekliyor.",
        saglikGecmisi: [
            { id: 1, tarih: "15.01.2026", tur: "Kısırlaştırma", yetkili: "Isparta Hayvan Hastanesi (Dr. Selim)", aciklama: "Başarılı kısırlaştırma operasyonu yapıldı." },
            { id: 2, tarih: "28.01.2026", tur: "Aşı", yetkili: "Belediye Veteriner İşleri", aciklama: "Yıllık kuduz ve karma aşıları uygulandı." },
            { id: 3, tarih: "14.02.2026", tur: "İç/Dış Parazit", yetkili: "Gönüllü Veteriner Selin", aciklama: "İç-dış parazit damlası uygulandı." }
        ],
        gozlemler: [
            { id: 1, tarih: "26.10.2026", kisi: "Ahmet Gönüllü", konum: "Kafeler Cad. Kitapçı Önü", not: "Öğle saatlerinde güneşleniyordu, yaş mama verildi. Sağlığı gayet iyi." },
            { id: 2, tarih: "20.10.2026", kisi: "Esnaf Mehmet", konum: "Kafeler Cad.", not: "Su kabı tazelendi, çok uysal ve sevecen yaklaşıyor." }
        ]
    },
    {
        id: 1710000002,
        ad: "Duman",
        tur: "Kedi",
        kupeNo: "TR-PATI-32-0042",
        renk: "Gri Duman",
        kisir: "Evet (Kısırlaştırıldı)",
        asi: "Aşıları Tam",
        saglik: "Sağlıklı & Neşeli",
        durum: "Sokak Sakini",
        konum: "Isparta, Iyaş Park Çevresi",
        lat: 37.7712,
        lng: 30.5620,
        foto: "https://images.unsplash.com/photo-1533738363-b7f9aef128ce?auto=format&fit=crop&w=400&q=80",
        aciklama: "Mahalle esnafı tarafından düzenli besleniyor. Sağlık durumu gayet iyi.",
        saglikGecmisi: [
            { id: 1, tarih: "10.02.2026", tur: "Kısırlaştırma", yetkili: "Isparta Belediyesi Barınağı", aciklama: "Kısırlaştırıldı ve kulak çentiği/küpesi takıldı." },
            { id: 2, tarih: "15.02.2026", tur: "Aşı", yetkili: "Dr. Kemal", aciklama: "Kuduz aşısı tamamlandı." }
        ],
        gozlemler: [
            { id: 1, tarih: "25.10.2026", kisi: "Buse T.", konum: "Iyaş Park yanı", not: "Parktaki kedi evinde mamasını yedi, keyifliydi." }
        ]
    },
    {
        id: 1710000003,
        ad: "Karabaş",
        tur: "Köpek",
        kupeNo: "TR-PATI-32-0018",
        renk: "Sarı & Siyah Maskeli",
        kisir: "Evet (Kısırlaştırıldı)",
        asi: "Eksik Aşıları Var",
        saglik: "Sağlıklı & Neşeli",
        durum: "Kayıp Aranıyor",
        konum: "Isparta Otogar Bölgesi",
        lat: 37.7780,
        lng: 30.5480,
        foto: "https://images.unsplash.com/photo-1543466835-00a7907e9de1?auto=format&fit=crop&w=400&q=80",
        aciklama: "Kırmızı QR küpeli tasmayla 2 gün önce kayboldu. Görenlerin profil üzerinden konum bildirmesi rica olunur.",
        saglikGecmisi: [
            { id: 1, tarih: "05.11.2025", tur: "Aşı", yetkili: "Veteriner Hekim Selim", aciklama: "Kuduz aşısı yapıldı, karma aşı tarihi yaklaşıyor." }
        ],
        gozlemler: [
            { id: 1, tarih: "24.10.2026", kisi: "Yolcu Ali", konum: "Otogar arkası benzinlik", not: "Tasması boynundaydı, biraz tedirgindi ancak iyi durumdaydı." }
        ]
    },
    {
        id: 1710000004,
        ad: "Tarçın",
        tur: "Köpek",
        kupeNo: "TR-PATI-32-0099",
        renk: "Açık Kahve Melez",
        kisir: "Hayır (Kısırlaştırılmadı)",
        asi: "Bilinmiyor",
        saglik: "Tedavi Görüyor",
        durum: "Acil Tedavi",
        konum: "Isparta Sanayi Sitesi",
        lat: 37.7550,
        lng: 30.5650,
        foto: "https://images.unsplash.com/photo-1583511655857-d19b40a7a54e?auto=format&fit=crop&w=400&q=80",
        aciklama: "Ön sağ patisinde incinme var, klinikte pansuman yapıldı ve takip ediliyor.",
        saglikGecmisi: [
            { id: 1, tarih: "24.10.2026", tur: "Yara & Cerrahi", yetkili: "Sanayi Nöbetçi Veteriner", aciklama: "Patisindeki cam parçası çıkarıldı, bandajlandı." }
        ],
        gozlemler: [
            { id: 1, tarih: "26.10.2026", kisi: "Usta Hasan", konum: "Sanayi 3. Blok", not: "Kulübesinde dinleniyor, pansumanı temiz." }
        ]
    }
];

const ornekBildirimler = [
    {
        id: 1710000010,
        numara: "PATI-482190",
        hayvan: "Köpek",
        yardim: "Yaralı / Acil Müdahale",
        konum: "Isparta Çevre Yolu Petrol Yanı",
        lat: 37.7810,
        lng: 30.5530,
        detay: "Hafif araç çarpması şüphesi var, refüjde yatıyor. Güvenli alana alındı.",
        durum: "Gönüllü Yolda",
        tarih: "26.10.2026"
    },
    {
        id: 1710000011,
        numara: "PATI-482144",
        hayvan: "Kedi",
        yardim: "Mama ve Su",
        konum: "Isparta Valilik Parkı",
        lat: 37.7630,
        lng: 30.5590,
        detay: "Parktaki kedi evlerinde mama bitmiş, 5 yavru kedi var.",
        durum: "Beklemede",
        tarih: "25.10.2026"
    }
];

// Güvenli LocalStorage Yardımcıları
function safeGetItem(key, fallback = null) {
    try {
        const val = localStorage.getItem(key);
        return val ? JSON.parse(val) : fallback;
    } catch (e) {
        console.warn("Storage okuma uyarısı:", e);
        return fallback;
    }
}

function safeSetItem(key, value) {
    try {
        localStorage.setItem(key, JSON.stringify(value));
    } catch (e) {
        console.warn("Storage yazma uyarısı:", e);
    }
}

// LocalStorage Yükle ve Eksik Alanları Güncelle
let hayvanlar = safeGetItem("patiHayvanlar", null);
if (!hayvanlar || !Array.isArray(hayvanlar) || hayvanlar.length === 0) {
    hayvanlar = ornekHayvanlar;
    safeSetItem("patiHayvanlar", hayvanlar);
} else {
    // Eski veriler varsa yeni alanları tamamla
    hayvanlar.forEach((h, index) => {
        if (!h.kupeNo) h.kupeNo = `TR-PATI-32-${String(index + 1).padStart(4, "0")}`;
        if (!h.kisir) h.kisir = "Evet (Kısırlaştırıldı)";
        if (!h.asi) h.asi = "Aşıları Tam";
        if (!h.saglik) h.saglik = "Sağlıklı & Neşeli";
        if (!h.saglikGecmisi) h.saglikGecmisi = [];
        if (!h.gozlemler) h.gozlemler = [];
    });
    safeSetItem("patiHayvanlar", hayvanlar);
}

let bildirimler = safeGetItem("patiBildirimler", null);
if (!bildirimler || !Array.isArray(bildirimler)) {
    bildirimler = ornekBildirimler;
    safeSetItem("patiBildirimler", bildirimler);
}

let favoriler = safeGetItem("patiFavoriler", []);

function verileriKaydet() {
    safeSetItem("patiHayvanlar", hayvanlar);
    safeSetItem("patiBildirimler", bildirimler);
    safeSetItem("patiFavoriler", favoriler);
    istatistikleriGuncelle();
    haritaIceriginiGuncelle();
}

// Otomatik Küpe No Üretici
function benzersizKupeNoUret() {
    const rastgele = Math.floor(1000 + Math.random() * 9000);
    return `TR-PATI-32-${rastgele}`;
}

if (kupeUretBtn && hayvanKupeNoInput) {
    kupeUretBtn.addEventListener("click", () => {
        hayvanKupeNoInput.value = benzersizKupeNoUret();
        toastGoster(`Yeni Küpe No: ${hayvanKupeNoInput.value} 🏷️`, "bilgi");
    });
}

// --- 3. TOAST BİLDİRİM SİSTEMİ ---
function toastGoster(mesaj, tip = "basarili") {
    const kapsayici = document.getElementById("toastContainer");
    if (!kapsayici) return;

    const toast = document.createElement("div");
    toast.className = `toast ${tip}`;

    let ikon = "fa-circle-check";
    if (tip === "hata") ikon = "fa-circle-exclamation";
    if (tip === "bilgi") ikon = "fa-circle-info";

    toast.innerHTML = `
        <i class="fa-solid ${ikon}"></i>
        <div class="toast-mesaj">${mesaj}</div>
    `;

    kapsayici.appendChild(toast);

    setTimeout(() => {
        toast.classList.add("toast-cikis");
        setTimeout(() => toast.remove(), 350);
    }, 3800);
}

// --- 4. TEMA YÖNETİMİ (DARK/LIGHT MODE) ---
function temaUygula() {
    const kayitliTema = localStorage.getItem("patiTema") || "light";
    if (kayitliTema === "dark") {
        document.documentElement.setAttribute("data-theme", "dark");
        if (temaDegistirBtn) temaDegistirBtn.innerHTML = '<i class="fa-solid fa-sun"></i>';
    } else {
        document.documentElement.removeAttribute("data-theme");
        if (temaDegistirBtn) temaDegistirBtn.innerHTML = '<i class="fa-solid fa-moon"></i>';
    }
}

if (temaDegistirBtn) {
    temaDegistirBtn.addEventListener("click", () => {
        const mevcutTema = document.documentElement.getAttribute("data-theme");
        const yeniTema = mevcutTema === "dark" ? "light" : "dark";
        localStorage.setItem("patiTema", yeniTema);
        temaUygula();
        toastGoster(yeniTema === "dark" ? "🌙 Gece moduna geçildi" : "☀️ Gündüz moduna geçildi", "bilgi");
    });
}
temaUygula();

// Mobil Menü Aç/Kapat
if (mobilMenuBtn && anaNav) {
    mobilMenuBtn.addEventListener("click", () => {
        anaNav.classList.toggle("acik");
    });

    anaNav.querySelectorAll("a").forEach(link => {
        link.addEventListener("click", () => {
            anaNav.classList.remove("acik");
        });
    });
}

// Başa Dön Butonu
window.addEventListener("scroll", () => {
    if (yukariCikBtn) {
        if (window.scrollY > 400) {
            yukariCikBtn.classList.add("gorunur");
        } else {
            yukariCikBtn.classList.remove("gorunur");
        }
    }
});

if (yukariCikBtn) {
    yukariCikBtn.addEventListener("click", () => {
        window.scrollTo({ top: 0, behavior: "smooth" });
    });
}

// --- 5. LEAFLET İNTERAKTİF PATİ HARİTASI ---
let harita;
let haritaMarkerGrubu;
let aktifHaritaFiltresi = "hepsi";
let sokakKatmani;
let uyduKatmani;
let aktifKatman = "sokak";

function haritayiBaslat() {
    const haritaElemani = document.getElementById("patiHaritasi");
    if (!haritaElemani || typeof L === "undefined") return;

    // 1. CARTO VOYAGER (Muhteşem renkli, net, modern sokak haritası - 403 engeli ASLA vermez)
    sokakKatmani = L.tileLayer("https://{s}.basemaps.cartocdn.com/rastertiles/voyager/{z}/{x}/{y}{r}.png", {
        attribution: '&copy; <a href="https://www.openstreetmap.org/copyright">OpenStreetMap</a> &copy; <a href="https://carto.com/attributions">CARTO</a>',
        subdomains: 'abcd',
        maxZoom: 20
    });

    // 2. ESRI WORLD IMAGERY (Gerçek Yüksek Çözünürlüklü Canlı Uydu Fotoğrafları)
    uyduKatmani = L.tileLayer("https://server.arcgisonline.com/ArcGIS/rest/services/World_Imagery/MapServer/tile/{z}/{y}/{x}", {
        attribution: '&copy; Esri &mdash; Kaynak: Esri, i-cubed, USDA, USGS, AEX, GeoEye, Getmapping, Aerogrid, IGN, IGP, UPR-EGP',
        maxZoom: 19
    });

    const baslangicLat = window.kullaniciLat || 37.7648;
    const baslangicLng = window.kullaniciLng || 30.5566;

    harita = L.map("patiHaritasi", {
        center: [baslangicLat, baslangicLng],
        zoom: 14,
        scrollWheelZoom: false,
        layers: [sokakKatmani]
    });

    haritaMarkerGrubu = L.layerGroup().addTo(harita);
    katmanButonlariniAyarla();
    haritaIceriginiGuncelle();
}

function katmanButonlariniAyarla() {
    const sokakBtn = document.getElementById("katmanSokakBtn");
    const uyduBtn = document.getElementById("katmanUyduBtn");

    if (sokakBtn && uyduBtn) {
        sokakBtn.addEventListener("click", () => {
            if (aktifKatman === "sokak") return;
            if (harita && uyduKatmani && harita.hasLayer(uyduKatmani)) {
                harita.removeLayer(uyduKatmani);
            }
            if (harita && sokakKatmani) {
                sokakKatmani.addTo(harita);
            }
            sokakBtn.classList.add("aktif");
            uyduBtn.classList.remove("aktif");
            aktifKatman = "sokak";
            toastGoster("🗺️ Renkli sokak haritasına geçildi", "bilgi");
        });

        uyduBtn.addEventListener("click", () => {
            if (aktifKatman === "uydu") return;
            if (harita && sokakKatmani && harita.hasLayer(sokakKatmani)) {
                harita.removeLayer(sokakKatmani);
            }
            if (harita && uyduKatmani) {
                uyduKatmani.addTo(harita);
            }
            uyduBtn.classList.add("aktif");
            sokakBtn.classList.remove("aktif");
            aktifKatman = "uydu";
            toastGoster("🛰️ Canlı uydu görüntüsüne geçildi", "bilgi");
        });
    }
}

function haritaIceriginiGuncelle() {
    if (!harita || !haritaMarkerGrubu) return;

    haritaMarkerGrubu.clearLayers();
    const bounds = [];

    // 1. Hayvan Kayıtları
    if (aktifHaritaFiltresi === "hepsi" || aktifHaritaFiltresi === "hayvanlar") {
        hayvanlar.forEach(hayvan => {
            if (hayvan.lat && hayvan.lng) {
                const patiIcon = L.divIcon({
                    className: "harita-ozel-marker-kapsayici",
                    html: `<div class="harita-ozel-marker"><i class="fa-solid fa-paw"></i></div>`,
                    iconSize: [36, 36],
                    iconAnchor: [18, 18]
                });

                const popupHtml = `
                    <div class="popup-icerik">
                        ${hayvan.foto ? `<img src="${hayvan.foto}" alt="${hayvan.ad}">` : ""}
                        <h4>🐾 ${hayvan.ad} (${hayvan.tur})</h4>
                        <p><strong>🏷️ Küpe No:</strong> ${hayvan.kupeNo || "-"}</p>
                        <p><strong>✂️ Kısır:</strong> ${hayvan.kisir || "-"}</p>
                        <p><strong>Konum:</strong> ${hayvan.konum}</p>
                        <div style="display:flex; gap:6px; margin-top:8px;">
                            <button onclick="profilModalAc('${hayvan.id}')" style="flex:1; background:#258a5c; color:white; border:none; padding:5px 8px; border-radius:6px; cursor:pointer; font-size:11px;">
                                Dijital Profil
                            </button>
                            <button onclick="qrModalAc('${hayvan.id}')" style="flex:1; background:#1a2a20; color:white; border:none; padding:5px 8px; border-radius:6px; cursor:pointer; font-size:11px;">
                                QR Kod
                            </button>
                            <a href="https://www.google.com/maps/dir/?api=1&destination=${hayvan.lat},${hayvan.lng}" target="_blank" rel="noopener" style="flex:1; background:#2a9d8f; color:white; border:none; padding:5px 8px; border-radius:6px; font-size:11px; text-decoration:none; text-align:center; display:flex; align-items:center; justify-content:center;">
                                Yol Tarifi
                            </a>
                        </div>
                    </div>
                `;

                const marker = L.marker([hayvan.lat, hayvan.lng], { icon: patiIcon }).bindPopup(popupHtml);
                haritaMarkerGrubu.addLayer(marker);
                bounds.push([hayvan.lat, hayvan.lng]);
            }
        });
    }

    // 2. Acil Yardım Bildirimleri
    if (aktifHaritaFiltresi === "hepsi" || aktifHaritaFiltresi === "bildirimler") {
        bildirimler.forEach(bildirim => {
            if (bildirim.lat && bildirim.lng) {
                const acilIcon = L.divIcon({
                    className: "harita-ozel-marker-kapsayici",
                    html: `<div class="harita-ozel-marker acil"><i class="fa-solid fa-triangle-exclamation"></i></div>`,
                    iconSize: [36, 36],
                    iconAnchor: [18, 18]
                });

                const popupHtml = `
                    <div class="popup-icerik">
                        <h4 style="color:#e63946;">🚨 ${bildirim.numara}</h4>
                        <p><strong>Tür:</strong> ${bildirim.hayvan}</p>
                        <p><strong>İhtiyaç:</strong> ${bildirim.yardim}</p>
                        <p><strong>Durum:</strong> ${bildirim.durum}</p>
                        <div style="display:flex; gap:6px; margin-top:8px;">
                            <button onclick="haritadaGoster(${bildirim.lat}, ${bildirim.lng}, '${bildirim.numara}')" style="flex:1; background:#e63946; color:white; border:none; padding:5px 8px; border-radius:6px; font-size:11px; cursor:pointer;">
                                Odaklan
                            </button>
                            <a href="https://www.google.com/maps/dir/?api=1&destination=${bildirim.lat},${bildirim.lng}" target="_blank" rel="noopener" style="flex:1; background:#2a9d8f; color:white; border:none; padding:5px 8px; border-radius:6px; font-size:11px; text-decoration:none; text-align:center; display:flex; align-items:center; justify-content:center;">
                                Yol Tarifi
                            </a>
                        </div>
                `;

                const marker = L.marker([bildirim.lat, bildirim.lng], { icon: acilIcon }).bindPopup(popupHtml);
                haritaMarkerGrubu.addLayer(marker);
                bounds.push([bildirim.lat, bildirim.lng]);
            }
        });
    }

    if (bounds.length > 0) {
        harita.fitBounds(bounds, { padding: [50, 50], maxZoom: 15 });
    }
}

// Harita Filtre Butonları
document.querySelectorAll(".harita-filtre-btn").forEach(btn => {
    btn.addEventListener("click", () => {
        document.querySelectorAll(".harita-filtre-btn").forEach(b => b.classList.remove("aktif"));
        btn.classList.add("aktif");
        aktifHaritaFiltresi = btn.getAttribute("data-filtre");
        haritaIceriginiGuncelle();
    });
});

window.haritadaGoster = function (lat, lng, baslik) {
    if (!harita) return;
    document.getElementById("harita-bolumu")?.scrollIntoView({ behavior: "smooth" });
    harita.setView([lat, lng], 16, { animate: true });
    toastGoster(`Harita "${baslik}" konumuna odaklandı 📍`, "bilgi");
};

// --- 6. GEOLOCATION (GPS KONUM BULUCU) ---
function konumAl(hedefInputId, butonId) {
    const hedefInput = document.getElementById(hedefInputId);
    const buton = document.getElementById(butonId);

    if (!navigator.geolocation) {
        toastGoster("Tarayıcınız konum özelliğini desteklemiyor.", "hata");
        return;
    }

    const eskiButonHtml = buton.innerHTML;
    buton.innerHTML = '<i class="fa-solid fa-spinner fa-spin"></i> Alınıyor...';
    buton.disabled = true;

    navigator.geolocation.getCurrentPosition(
        async (position) => {
            const lat = position.coords.latitude;
            const lng = position.coords.longitude;

            try {
                const response = await fetch(
                    `https://nominatim.openstreetmap.org/reverse?format=json&lat=${lat}&lon=${lng}&zoom=18&addressdetails=1`
                );
                const data = await response.json();
                const semt = data.address?.suburb || data.address?.neighbourhood || data.address?.road || "";
                const ilce = data.address?.town || data.address?.district || data.address?.city || "Isparta";
                hedefInput.value = semt ? `${semt}, ${ilce}` : `${ilce} (${lat.toFixed(4)}, ${lng.toFixed(4)})`;
            } catch (err) {
                hedefInput.value = `GPS Konumu (${lat.toFixed(4)}, ${lng.toFixed(4)})`;
            }

            hedefInput.dataset.lat = lat;
            hedefInput.dataset.lng = lng;

            buton.innerHTML = eskiButonHtml;
            buton.disabled = false;
            toastGoster("Konumunuz başarıyla alındı! 📍", "basarili");
        },
        () => {
            buton.innerHTML = eskiButonHtml;
            buton.disabled = false;
            toastGoster("Konum izni alınamadı veya zaman aşımına uğradı.", "hata");
        },
        { enableHighAccuracy: true, timeout: 10000 }
    );
}

document.getElementById("hayvanKonumBulBtn")?.addEventListener("click", () => {
    konumAl("hayvanKonumu", "hayvanKonumBulBtn");
});

document.getElementById("yardimKonumBulBtn")?.addEventListener("click", () => {
    konumAl("yardimKonum", "yardimKonumBulBtn");
});

// --- 7. FOTOĞRAF YÜKLEME VE KÜÇÜLTME (CANVAS) ---
if (hayvanFotoInput) {
    hayvanFotoInput.addEventListener("change", function (e) {
        const dosya = e.target.files[0];
        if (!dosya) return;

        if (!dosya.type.startsWith("image/")) {
            toastGoster("Lütfen geçerli bir görsel dosyası seçiniz.", "hata");
            return;
        }

        const reader = new FileReader();
        reader.onload = function (event) {
            const img = new Image();
            img.onload = function () {
                const canvas = document.createElement("canvas");
                const MAX_WIDTH = 480;
                let width = img.width;
                let height = img.height;

                if (width > MAX_WIDTH) {
                    height = Math.round((height * MAX_WIDTH) / width);
                    width = MAX_WIDTH;
                }

                canvas.width = width;
                canvas.height = height;
                const ctx = canvas.getContext("2d");
                ctx.drawImage(img, 0, 0, width, height);

                yuklenenFotoBase64 = canvas.toDataURL("image/jpeg", 0.78);

                fotoOnizlemeImg.src = yuklenenFotoBase64;
                fotoOnizlemeKapsayici.style.display = "block";
                fotoTaslak.style.display = "none";
                toastGoster("Fotoğraf yüklendi 📸", "basarili");
            };
            img.src = event.target.result;
        };
        reader.readAsDataURL(dosya);
    });
}

if (fotoKaldirBtn) {
    fotoKaldirBtn.addEventListener("click", function (e) {
        e.stopPropagation();
        yuklenenFotoBase64 = "";
        hayvanFotoInput.value = "";
        fotoOnizlemeKapsayici.style.display = "none";
        fotoTaslak.style.display = "flex";
    });
}

// --- 8. İSTATİSTİKLERİ GÜNCELLE ---
function istatistikleriGuncelle() {
    const toplamHayvanEl = document.getElementById("toplamHayvan");
    const toplamBildirimEl = document.getElementById("toplamBildirim");
    const toplamKediEl = document.getElementById("toplamKedi");
    const toplamKopekEl = document.getElementById("toplamKopek");
    const toplamYuvaEl = document.getElementById("toplamYuva");
    const bildirimSayacEl = document.getElementById("bildirimSayac");

    if (toplamHayvanEl) toplamHayvanEl.textContent = hayvanlar.length;
    if (toplamBildirimEl) toplamBildirimEl.textContent = bildirimler.length;
    if (bildirimSayacEl) bildirimSayacEl.textContent = `${bildirimler.length} Bildirim`;

    if (toplamKediEl) {
        toplamKediEl.textContent = hayvanlar.filter(h => h.tur === "Kedi").length;
    }
    if (toplamKopekEl) {
        toplamKopekEl.textContent = hayvanlar.filter(h => h.tur === "Köpek").length;
    }
    if (toplamYuvaEl) {
        toplamYuvaEl.textContent = hayvanlar.filter(h => h.durum === "Sahiplendirilmeyi Bekliyor").length;
    }
}

// --- 9. HAYVANLARI LİSTELE / FİLTRELE ---
function hayvanlariGoster() {
    if (!hayvanListesi) return;
    hayvanListesi.replaceChildren();

    const aranan = (hayvanArama?.value || "").trim().toLocaleLowerCase("tr-TR");
    const secilenTur = turFiltresi?.value || "Tümü";
    const secilenDurum = durumFiltresi?.value || "Tümü";

    const filtrelenmis = hayvanlar.filter(hayvan => {
        const ad = (hayvan.ad || "").toLocaleLowerCase("tr-TR");
        const konum = (hayvan.konum || "").toLocaleLowerCase("tr-TR");
        const renk = (hayvan.renk || "").toLocaleLowerCase("tr-TR");
        const kupe = (hayvan.kupeNo || "").toLocaleLowerCase("tr-TR");

        const metinUyuyor = !aranan || ad.includes(aranan) || konum.includes(aranan) || renk.includes(aranan) || kupe.includes(aranan);
        const turUyuyor = secilenTur === "Tümü" || hayvan.tur === secilenTur;
        const durumUyuyor = secilenDurum === "Tümü" || hayvan.durum === secilenDurum;

        return metinUyuyor && turUyuyor && durumUyuyor;
    });

    if (filtrelenmis.length === 0) {
        hayvanListesi.innerHTML = `
            <div class="bos-liste">
                <div class="bos-liste-ikon"><i class="fa-solid fa-shield-cat"></i></div>
                <h3>Eşleşen Hayvan Kaydı Bulunamadı</h3>
                <p>Arama filtrenizi temizleyebilir veya yeni bir can dostumuzu sisteme kaydedebilirsiniz.</p>
            </div>
        `;
        return;
    }

    filtrelenmis.forEach(hayvan => {
        const kart = document.createElement("article");
        kart.className = "hayvan-kart";
        kart.setAttribute("data-hayvan-id", hayvan.id);

        let rozetSinifi = "durum-sokak";
        if (hayvan.durum === "Sahiplendirilmeyi Bekliyor") rozetSinifi = "durum-yuva";
        else if (hayvan.durum === "Acil Tedavi") rozetSinifi = "durum-acil";
        else if (hayvan.durum === "Kayıp Aranıyor") rozetSinifi = "durum-kayip";

        let gorselHtml = "";
        if (hayvan.foto) {
            gorselHtml = `<img src="${hayvan.foto}" alt="${hayvan.ad}" loading="lazy">`;
        } else {
            let ikon = "fa-paw";
            if (hayvan.tur === "Kedi") ikon = "fa-cat";
            else if (hayvan.tur === "Köpek") ikon = "fa-dog";
            else if (hayvan.tur === "Kuş") ikon = "fa-dove";
            gorselHtml = `<div class="hayvan-kart-avatar-yedek"><i class="fa-solid ${ikon}"></i></div>`;
        }

        const favoriMi = favoriler.includes(Number(hayvan.id)) || favoriler.includes(String(hayvan.id));

        kart.innerHTML = `
            <div class="hayvan-kart-gorsel">
                <button type="button" class="kart-favori-btn ${favoriMi ? 'aktif' : ''}" onclick="favoriDegistir('${hayvan.id}')" title="${favoriMi ? 'Favorilerden Çıkar' : 'Favorilere Ekle'}">
                    <i class="fa-${favoriMi ? 'solid' : 'regular'} fa-heart"></i>
                </button>
                ${gorselHtml}
                <span class="durum-rozet ${rozetSinifi}">${hayvan.durum || "Sokak Sakini"}</span>
            </div>
            <div class="hayvan-kart-govde">
                <div class="hayvan-kart-baslik">
                    <h3>🐾 ${hayvan.ad}</h3>
                    <span class="hayvan-tur-etiket">${hayvan.tur}</span>
                </div>
                <ul class="hayvan-detay-satirlari">
                    <li><i class="fa-solid fa-qrcode"></i> <strong>Küpe No:</strong> <span style="font-family:monospace; font-weight:700; color:var(--renk-yesil);">${hayvan.kupeNo || "Atanmadı"}</span></li>
                    <li><i class="fa-solid fa-scissors"></i> <strong>Kısırlaştırma:</strong> ${hayvan.kisir || "Bilinmiyor"}</li>
                    <li><i class="fa-solid fa-syringe"></i> <strong>Aşı:</strong> ${hayvan.asi || "Bilinmiyor"}</li>
                    <li><i class="fa-solid fa-location-dot"></i> <strong>Konum:</strong> ${hayvan.konum}</li>
                </ul>
                ${hayvan.aciklama ? `<div class="hayvan-aciklama-kutusu">"${hayvan.aciklama}"</div>` : ""}
                
                <div class="hayvan-kart-aksiyonlar">
                    <button type="button" class="kart-aksiyon-btn" style="background:#1a2a20; color:white; width:100%; margin-bottom:6px;" onclick="qrModalAc('${hayvan.id}')">
                        <i class="fa-solid fa-qrcode"></i> 🏷️ Akıllı QR Tasma / Küpe
                    </button>
                    <button type="button" class="kart-aksiyon-btn" style="background:var(--renk-yesil); color:white; width:100%; margin-bottom:6px;" onclick="profilModalAc('${hayvan.id}')">
                        <i class="fa-solid fa-notes-medical"></i> 📋 Sağlık Karnesi & Gözlemler
                    </button>
                    ${hayvan.durum === "Sahiplendirilmeyi Bekliyor" ? `
                        <button type="button" class="kart-aksiyon-btn btn-sahiplen" onclick="sahiplenModalAc('${hayvan.id}')">
                            <i class="fa-solid fa-heart"></i> Sahiplenmek İstiyorum
                        </button>
                    ` : ""}
                    ${hayvan.lat && hayvan.lng ? `
                        <button type="button" class="kart-aksiyon-btn btn-harita-odak" onclick="haritadaGoster(${hayvan.lat}, ${hayvan.lng}, '${hayvan.ad}')" title="Haritada Konuma Git">
                            <i class="fa-solid fa-map-location-dot"></i> Harita
                        </button>
                    ` : ""}
                    <button type="button" class="kart-aksiyon-btn btn-duzenle" onclick="duzenleModalAc('${hayvan.id}')" title="Bilgileri Düzenle">
                        <i class="fa-solid fa-pen"></i> Düzenle
                    </button>
                    <button type="button" class="kart-aksiyon-btn btn-paylas" onclick="hayvanPaylas('${hayvan.id}')" title="WhatsApp ile Paylaş">
                        <i class="fa-brands fa-whatsapp"></i> Paylaş
                    </button>
                    <button type="button" class="kart-aksiyon-btn btn-sil" onclick="hayvanSil('${hayvan.id}')" title="Kaydı Kaldır">
                        <i class="fa-solid fa-trash-can"></i> Sil
                    </button>
                </div>
            </div>
        `;

        hayvanListesi.appendChild(kart);
    });
}

// Filtre dinleyicileri
if (hayvanArama) hayvanArama.addEventListener("input", hayvanlariGoster);
if (turFiltresi) turFiltresi.addEventListener("change", hayvanlariGoster);
if (durumFiltresi) durumFiltresi.addEventListener("change", hayvanlariGoster);

const filtreTemizleBtn = document.getElementById("filtreTemizleBtn");
if (filtreTemizleBtn) {
    filtreTemizleBtn.addEventListener("click", () => {
        if (hayvanArama) hayvanArama.value = "";
        if (turFiltresi) turFiltresi.value = "Tümü";
        if (durumFiltresi) durumFiltresi.value = "Tümü";
        hayvanlariGoster();
        toastGoster("Filtreler temizlendi, tüm dostlarımız listeleniyor. 🐾", "bilgi");
    });
}

// --- 10. YENİ HAYVAN EKLEME (SUBMIT) ---
if (hayvanFormu) {
    hayvanFormu.addEventListener("submit", function (e) {
        e.preventDefault();

        const ad = document.getElementById("hayvanAdi").value.trim();
        const tur = document.getElementById("kayitTuru").value;
        let kupeNo = document.getElementById("hayvanKupeNo").value.trim();
        const renk = document.getElementById("hayvanRengi").value.trim();
        const kisir = document.getElementById("hayvanKisir").value;
        const asi = document.getElementById("hayvanAsi").value;
        const saglik = document.getElementById("hayvanSaglik").value;
        const durum = document.getElementById("hayvanDurumu").value;
        const konumInput = document.getElementById("hayvanKonumu");
        const konum = konumInput.value.trim();
        const aciklama = document.getElementById("hayvanAciklama").value.trim();

        if (!ad || !tur || !renk || !konum) {
            toastGoster("Lütfen zorunlu alanları eksiksiz doldurun!", "hata");
            return;
        }

        if (!kupeNo) {
            kupeNo = benzersizKupeNoUret();
        }

        let lat = parseFloat(konumInput.dataset.lat);
        let lng = parseFloat(konumInput.dataset.lng);

        if (!lat || !lng) {
            lat = 37.7648 + (Math.random() - 0.5) * 0.02;
            lng = 30.5566 + (Math.random() - 0.5) * 0.02;
        }

        const yeniHayvan = {
            id: Date.now(),
            ad,
            tur,
            kupeNo,
            renk,
            kisir,
            asi,
            saglik,
            durum,
            konum,
            lat,
            lng,
            foto: yuklenenFotoBase64 || "",
            aciklama,
            saglikGecmisi: [
                {
                    id: Date.now(),
                    tarih: new Date().toLocaleDateString("tr-TR"),
                    tur: "Genel Kontrol",
                    yetkili: "Sisteme Kaydedildi",
                    aciklama: `İlk kayıt oluşturuldu. Kısırlaştırma: ${kisir}, Aşı: ${asi}`
                }
            ],
            gozlemler: []
        };

        hayvanlar.unshift(yeniHayvan);
        verileriKaydet();

        hayvanFormu.reset();
        yuklenenFotoBase64 = "";
        delete konumInput.dataset.lat;
        delete konumInput.dataset.lng;
        if (fotoOnizlemeKapsayici) fotoOnizlemeKapsayici.style.display = "none";
        if (fotoTaslak) fotoTaslak.style.display = "flex";

        hayvanlariGoster();
        toastGoster(`${ad} dostumuz ve ${kupeNo} numaralı QR küpesi kaydedildi! 🐾`, "basarili");

        // Doğrudan oluşturulan QR kodunu kullanıcıya göster
        setTimeout(() => {
            qrModalAc(yeniHayvan.id);
        }, 500);
    });
}

document.getElementById("hayvanFormSifirlaBtn")?.addEventListener("click", () => {
    hayvanFormu?.reset();
    yuklenenFotoBase64 = "";
    if (fotoOnizlemeKapsayici) fotoOnizlemeKapsayici.style.display = "none";
    if (fotoTaslak) fotoTaslak.style.display = "flex";
    toastGoster("Kayıt formu temizlendi. 🧹", "bilgi");
});

// Favori Ekle / Çıkar
window.favoriDegistir = function (id) {
    const sayiId = Number(id);
    const strId = String(id);
    const index = favoriler.findIndex(f => String(f) === strId);
    if (index > -1) {
        favoriler.splice(index, 1);
        toastGoster("Dostumuz favorilerinizden çıkarıldı. 🤍", "bilgi");
    } else {
        favoriler.push(sayiId);
        toastGoster("Dostumuz favorilerinize eklendi! ❤️", "basarili");
    }
    safeSetItem("patiFavoriler", favoriler);
    hayvanlariGoster();
};

// Hayvan profil URL'sini güvenli oluştur (file:// üzerinde "null" önekini önler)
function getHayvanProfilUrl(id) {
    if (window.location.protocol === "file:") {
        const temizYol = window.location.href.split("#")[0];
        return `${temizYol}#profil-${id}`;
    }
    return `${window.location.origin}${window.location.pathname}#profil-${id}`;
}

// QR kod içeriğini ortama göre oluştur (canlı sitede URL, yerelde taranabilir kimlik kartı)
function getHayvanQRIcerik(hayvan) {
    const yereldeMi =
        window.location.protocol === "file:" ||
        window.location.hostname === "localhost" ||
        window.location.hostname === "127.0.0.1";

    if (!yereldeMi) {
        return getHayvanProfilUrl(hayvan.id);
    }

    return [
        "PATIDESTEK DIJITAL KUPE",
        `Ad: ${hayvan.ad} (${hayvan.tur})`,
        `Kupe: ${hayvan.kupeNo || "TR-PATI-32-0000"}`,
        `Kisir: ${hayvan.kisir || "-"}`,
        `Asi: ${hayvan.asi || "-"}`,
        `Konum: ${hayvan.konum || "-"}`
    ].join("\n");
}

// WhatsApp ile Hayvan Profili Paylaş
window.hayvanPaylas = function (id) {
    const hayvan = hayvanlar.find(h => String(h.id) === String(id));
    if (!hayvan) return;
    const profilUrl = getHayvanProfilUrl(hayvan.id);
    const metin = `🐾 PatiDestek'te "${hayvan.ad}" (${hayvan.tur}) için sıcak bir yuva ve destek arıyoruz!\n🏷️ Küpe No: ${hayvan.kupeNo}\n📍 Konum: ${hayvan.konum}\n📋 Dijital Sağlık Pasaportu: ${profilUrl}`;
    const whatsappUrl = `https://api.whatsapp.com/send?text=${encodeURIComponent(metin)}`;
    window.open(whatsappUrl, "_blank");
};

// Hayvan Silme
window.hayvanSil = function (id) {
    const hayvan = hayvanlar.find(h => String(h.id) === String(id));
    if (!hayvan) return;

    if (confirm(`"${hayvan.ad}" isimli hayvanın ve küpe geçmişinin kaydı kalıcı olarak silinsin mi?`)) {
        hayvanlar = hayvanlar.filter(h => String(h.id) !== String(id));
        verileriKaydet();
        hayvanlariGoster();
        toastGoster(`"${hayvan.ad}" kaydı silindi.`, "bilgi");
    }
};

// --- 11. YARDIM BİLDİRİMİ İŞLEMLERİ ---
if (yardimFormu) {
    yardimFormu.addEventListener("submit", function (e) {
        e.preventDefault();

        const hayvanTuru = document.getElementById("yardimHayvanTuru").value;
        const yardimTuru = document.getElementById("yardimTuru").value;
        const konumInput = document.getElementById("yardimKonum");
        const konum = konumInput.value.trim();
        const detay = document.getElementById("yardimDetay").value.trim();

        if (!hayvanTuru || !yardimTuru || !konum || !detay) {
            toastGoster("Lütfen bildirim formundaki tüm alanları doldurunuz!", "hata");
            return;
        }

        let lat = parseFloat(konumInput.dataset.lat);
        let lng = parseFloat(konumInput.dataset.lng);
        if (!lat || !lng) {
            lat = 37.7680 + (Math.random() - 0.5) * 0.025;
            lng = 30.5580 + (Math.random() - 0.5) * 0.025;
        }

        const yeniBildirim = {
            id: Date.now(),
            numara: "PATI-" + Math.floor(100000 + Math.random() * 900000),
            hayvan: hayvanTuru,
            yardim: yardimTuru,
            konum,
            lat,
            lng,
            detay,
            durum: "Beklemede",
            tarih: new Date().toLocaleDateString("tr-TR")
        };

        bildirimler.unshift(yeniBildirim);
        verileriKaydet();

        yardimFormu.reset();
        delete konumInput.dataset.lat;
        delete konumInput.dataset.lng;

        bildirimleriGoster();
        toastGoster("Yardım çağrınız haritaya ve listeye eklendi! 🚨", "basarili");
    });
}

function bildirimleriGoster() {
    if (!bildirimSonucu) return;
    bildirimSonucu.replaceChildren();

    if (bildirimler.length === 0) {
        bildirimSonucu.innerHTML = `
            <div class="bos-liste" style="grid-column: 1/-1;">
                <p>Şu anda aktif yardım bildirimi bulunmamaktadır. Tüm patiler güvende! 💚</p>
            </div>
        `;
        return;
    }

    bildirimler.forEach(bildirim => {
        const kart = document.createElement("article");
        kart.className = "bildirim-kart";

        let kenarlikRengi = "#e63946";
        if (bildirim.durum === "Gönüllü Yolda") kenarlikRengi = "#2a9d8f";
        if (bildirim.durum === "Çözüldü / Yardım Ulaştırıldı") kenarlikRengi = "#258a5c";
        kart.style.borderLeftColor = kenarlikRengi;

        kart.innerHTML = `
            <div class="bildirim-kart-ust">
                <span class="bildirim-kod">🚨 ${bildirim.numara}</span>
                <select class="bildirim-durum-select" onchange="bildirimDurumDegistir('${bildirim.id}', this.value)">
                    <option value="Beklemede" ${bildirim.durum === "Beklemede" ? "selected" : ""}>⏳ Beklemede</option>
                    <option value="Gönüllü Yolda" ${bildirim.durum === "Gönüllü Yolda" ? "selected" : ""}>🏃 Gönüllü Yolda</option>
                    <option value="Çözüldü / Yardım Ulaştırıldı" ${bildirim.durum === "Çözüldü / Yardım Ulaştırıldı" ? "selected" : ""}>✅ Çözüldü</option>
                </select>
            </div>
            <h4>${bildirim.hayvan} - ${bildirim.yardim}</h4>
            <p><i class="fa-solid fa-location-dot"></i> ${bildirim.konum}</p>
            <p><i class="fa-regular fa-clock"></i> ${bildirim.tarih}</p>
            <div class="bildirim-detay-not">"${bildirim.detay}"</div>
            
            <div class="bildirim-kart-alt">
                ${bildirim.lat && bildirim.lng ? `
                    <button type="button" class="kart-aksiyon-btn btn-harita-odak" onclick="haritadaGoster(${bildirim.lat}, ${bildirim.lng}, '${bildirim.numara}')">
                        <i class="fa-solid fa-map-pin"></i> Haritada
                    </button>
                ` : ""}
                <button type="button" class="kart-aksiyon-btn btn-sil" onclick="bildirimSil('${bildirim.id}')">
                    <i class="fa-solid fa-trash"></i> Sil
                </button>
            </div>
        `;

        bildirimSonucu.appendChild(kart);
    });
}

window.bildirimDurumDegistir = function (id, yeniDurum) {
    const bildirim = bildirimler.find(b => String(b.id) === String(id));
    if (bildirim) {
        bildirim.durum = yeniDurum;
        verileriKaydet();
        bildirimleriGoster();
        toastGoster(`Bildirim durumu "${yeniDurum}" olarak güncellendi.`, "basarili");
    }
};

window.bildirimSil = function (id) {
    if (confirm("Bu yardım bildirimini silmek istediğinize emin misiniz?")) {
        bildirimler = bildirimler.filter(b => String(b.id) !== String(id));
        verileriKaydet();
        bildirimleriGoster();
        toastGoster("Yardım bildirimi kaldırıldı.", "bilgi");
    }
};

// --- 12. QR KOD DİJİTAL TASMA / KÜPE MODALI ---
window.qrModalAc = function (id) {
    const hayvan = hayvanlar.find(h => String(h.id) === String(id));
    if (!hayvan) return;

    aktifQRHayvanId = hayvan.id;

    document.getElementById("qrHayvanAdi").textContent = hayvan.ad;
    document.getElementById("qrKupeNoText").textContent = hayvan.kupeNo || "TR-PATI-32-0000";
    document.getElementById("qrHayvanTuru").textContent = `${hayvan.tur === "Kedi" ? "🐱" : "🐶"} ${hayvan.tur.toUpperCase()}`;

    const fotoEl = document.getElementById("qrHayvanFoto");
    if (hayvan.foto) {
        fotoEl.src = hayvan.foto;
        fotoEl.style.display = "block";
    } else {
        fotoEl.src = "https://images.unsplash.com/photo-1543466835-00a7907e9de1?auto=format&fit=crop&w=300&q=80";
    }

    // QR Kodun Taşıyacağı Veri (Canlıda Direkt Profil URL'si, Yerelde Taranabilir Dijital Küpe Özeti)
    const qrVerisi = getHayvanQRIcerik(hayvan);

    // QR Kod Çizimi
    const qrKapsayici = document.getElementById("qrKodGorselAlani");
    qrKapsayici.innerHTML = "";

    let qrOlusturuldu = false;
    if (typeof QRCode !== "undefined") {
        try {
            new QRCode(qrKapsayici, {
                text: qrVerisi,
                width: 125,
                height: 125,
                colorDark: "#1a2a20",
                colorLight: "#ffffff",
                correctLevel: QRCode.CorrectLevel.L
            });
            qrOlusturuldu = true;
        } catch (err) {
            qrKapsayici.innerHTML = "";
        }
    }

    if (!qrOlusturuldu) {
        // Fallback: Ücretsiz QR Server API
        const img = document.createElement("img");
        img.crossOrigin = "anonymous";
        img.src = `https://api.qrserver.com/v1/create-qr-code/?size=125x125&data=${encodeURIComponent(qrVerisi)}`;
        img.alt = "Pati QR Kod";
        qrKapsayici.appendChild(img);
    }

    qrModal.style.display = "flex";
};

window.yazdirQREtiket = function () {
    window.print();
};

window.kopyalaQRLink = function () {
    if (!aktifQRHayvanId) return;
    const url = getHayvanProfilUrl(aktifQRHayvanId);
    if (navigator.clipboard && navigator.clipboard.writeText) {
        navigator.clipboard.writeText(url).then(() => {
            toastGoster("Dostumuzun dijital pasaport linki panoya kopyalandı! 📋", "basarili");
        }).catch(() => {
            toastGoster(`Profil Linki: ${url}`, "bilgi");
        });
    } else {
        toastGoster(`Profil Linki: ${url}`, "bilgi");
    }
};

window.qrKodIndir = function () {
    if (!aktifQRHayvanId) return;
    const hayvan = hayvanlar.find(h => String(h.id) === String(aktifQRHayvanId));
    const dosyaAdi = `PatiDestek_QR_${(hayvan?.kupeNo || aktifQRHayvanId).replace(/[^a-zA-Z0-9-_]/g, "_")}.png`;

    const canvas = document.querySelector("#qrKodGorselAlani canvas");
    const img = document.querySelector("#qrKodGorselAlani img");

    const indirDataUrl = (dataUrl) => {
        const a = document.createElement("a");
        a.href = dataUrl;
        a.download = dosyaAdi;
        document.body.appendChild(a);
        a.click();
        a.remove();
        toastGoster("QR kod PNG olarak indirildi! 📥", "basarili");
    };

    if (canvas) {
        indirDataUrl(canvas.toDataURL("image/png"));
    } else if (img && img.src) {
        if (img.src.startsWith("data:")) {
            indirDataUrl(img.src);
        } else {
            const c = document.createElement("canvas");
            c.width = img.naturalWidth || 125;
            c.height = img.naturalHeight || 125;
            try {
                c.getContext("2d").drawImage(img, 0, 0);
                indirDataUrl(c.toDataURL("image/png"));
            } catch (err) {
                window.open(img.src, "_blank");
                toastGoster("QR görseli yeni sekmede açıldı.", "bilgi");
            }
        }
    } else {
        toastGoster("QR görseli henüz hazır değil.", "hata");
    }
};

window.qrWhatsAppPaylas = function () {
    if (!aktifQRHayvanId) return;
    hayvanPaylas(aktifQRHayvanId);
};

window.hizliKupeSorgula = function () {
    const input = document.getElementById("hizliKupeInput");
    const sorgu = input ? input.value.trim().toLowerCase() : "";
    if (!sorgu) {
        toastGoster("Lütfen küpe numarası veya hayvan adı girin.", "bilgi");
        return;
    }
    const bulunan = hayvanlar.find(h =>
        (h.kupeNo && h.kupeNo.toLowerCase() === sorgu) ||
        (h.kupeNo && h.kupeNo.toLowerCase().includes(sorgu)) ||
        (h.ad && h.ad.toLowerCase() === sorgu) ||
        (h.ad && h.ad.toLowerCase().includes(sorgu))
    );
    if (!bulunan) {
        toastGoster(`"${input.value.trim()}" ile eşleşen kayıt bulunamadı.`, "hata");
        return;
    }
    modalKapat("acilRehberModal");
    profilModalAc(bulunan.id);
};

window.hizliKupeDene = function (kupeNo) {
    const input = document.getElementById("hizliKupeInput");
    if (input) input.value = kupeNo;
    hizliKupeSorgula();
};

// --- 13. DİJİTAL SAĞLIK KARNESİ & PROFİL MODALI (QR İLE AÇILIR) ---
window.profilModalAc = function (id) {
    const aranan = String(id).trim();
    const hayvan = hayvanlar.find(h =>
        String(h.id) === aranan ||
        (h.kupeNo && h.kupeNo.toLowerCase() === aranan.toLowerCase())
    );
    if (!hayvan) {
        toastGoster("Hayvan profili bulunamadı!", "hata");
        return;
    }

    aktifProfilHayvanId = hayvan.id;

    // QR Modalı açıksa kapat
    modalKapat("qrModal");

    // Bilgileri doldur
    document.getElementById("profilAd").textContent = hayvan.ad;
    document.getElementById("profilDurumRozet").textContent = hayvan.durum || "Sokak Sakini";
    document.getElementById("profilKupeNo").textContent = hayvan.kupeNo || "TR-PATI-32-0000";
    document.getElementById("profilKonum").textContent = hayvan.konum;
    document.getElementById("profilAciklama").textContent = hayvan.aciklama || "Bu can dostumuz hakkında henüz özel bir not eklenmemiştir.";

    // Mini Rozetler
    document.getElementById("profilKisirRozet").innerHTML = `<i class="fa-solid fa-scissors"></i> <span>Kısırlaştırma: ${hayvan.kisir || "Bilinmiyor"}</span>`;
    document.getElementById("profilAsiRozet").innerHTML = `<i class="fa-solid fa-syringe"></i> <span>Aşı: ${hayvan.asi || "Bilinmiyor"}</span>`;
    document.getElementById("profilSaglikRozet").innerHTML = `<i class="fa-solid fa-heart-pulse"></i> <span>Sağlık: ${hayvan.saglik || "Sağlıklı"}</span>`;

    // Fotoğraf
    const fotoEl = document.getElementById("profilFotoImg");
    if (hayvan.foto) {
        fotoEl.src = hayvan.foto;
    } else {
        fotoEl.src = "https://images.unsplash.com/photo-1543466835-00a7907e9de1?auto=format&fit=crop&w=400&q=80";
    }

    // Haritada Gör butonu
    const haritaBtn = document.getElementById("profilHaritadaGorBtn");
    if (haritaBtn) {
        haritaBtn.onclick = () => {
            modalKapat("profilModal");
            if (hayvan.lat && hayvan.lng) {
                haritadaGoster(hayvan.lat, hayvan.lng, hayvan.ad);
            } else {
                toastGoster("Bu canımızın koordinatı bulunmamaktadır.", "bilgi");
            }
        };
    }

    // Sahiplen Butonu
    const sahiplenBtn = document.getElementById("profilSahiplenBtn");
    if (sahiplenBtn) {
        sahiplenBtn.onclick = () => {
            modalKapat("profilModal");
            sahiplenModalAc(hayvan.id);
        };
    }

    // Zaman Tünellerini Çiz
    saglikZamanTuneliniGuncelle(hayvan);
    gozlemlerZamanTuneliniGuncelle(hayvan);

    // İlk sekmeyi aktif yap
    profilSekmeDegistir("saglikGecmisi");

    profilModal.style.display = "flex";
};

// Sağlık Geçmişi Çizimi
function saglikZamanTuneliniGuncelle(hayvan) {
    const tunel = document.getElementById("saglikZamanTuneli");
    const sayiEl = document.getElementById("saglikSayisi");
    if (!tunel) return;

    tunel.replaceChildren();
    const liste = hayvan.saglikGecmisi || [];
    if (sayiEl) sayiEl.textContent = liste.length;

    if (liste.length === 0) {
        tunel.innerHTML = `<p style="color:var(--yazi-hafif); font-style:italic;">Henüz veteriner sağlık veya aşı kaydı girilmemiştir.</p>`;
        return;
    }

    liste.forEach(kayit => {
        const oge = document.createElement("div");
        oge.className = "zaman-ogesi";

        let ogeTuru = "tur-tedavi";
        let ikon = "fa-notes-medical";
        if (kayit.tur === "Aşı") { ogeTuru = "tur-asi"; ikon = "fa-syringe"; }
        else if (kayit.tur === "Kısırlaştırma") { ogeTuru = "tur-kisir"; ikon = "fa-scissors"; }
        else if (kayit.tur === "İç/Dış Parazit") { ogeTuru = "tur-asi"; ikon = "fa-pills"; }
        else if (kayit.tur === "Rutin Besleme") { ogeTuru = "tur-gozlem"; ikon = "fa-bowl-food"; }

        oge.classList.add(ogeTuru);

        oge.innerHTML = `
            <div class="zaman-nokta"><i class="fa-solid ${ikon}"></i></div>
            <div class="zaman-ust">
                <span class="zaman-baslik">${kayit.tur}</span>
                <span class="zaman-tarih"><i class="fa-regular fa-calendar"></i> ${kayit.tarih}</span>
            </div>
            <div class="zaman-yetkili"><i class="fa-solid fa-user-doctor"></i> ${kayit.yetkili}</div>
            <p class="zaman-aciklama">${kayit.aciklama}</p>
        `;

        tunel.appendChild(oge);
    });
}

// Vatandaş Gözlemleri Çizimi
function gozlemlerZamanTuneliniGuncelle(hayvan) {
    const tunel = document.getElementById("gozlemlerZamanTuneli");
    const sayiEl = document.getElementById("gozlemSayisi");
    if (!tunel) return;

    tunel.replaceChildren();
    const liste = hayvan.gozlemler || [];
    if (sayiEl) sayiEl.textContent = liste.length;

    if (liste.length === 0) {
        tunel.innerHTML = `<p style="color:var(--yazi-hafif); font-style:italic;">Bu dostumuz için henüz sokak gözlemi bildirilmemiştir. İlk gözlemi siz ekleyin!</p>`;
        return;
    }

    liste.forEach(gozlem => {
        const oge = document.createElement("div");
        oge.className = "zaman-ogesi tur-gozlem";

        oge.innerHTML = `
            <div class="zaman-nokta"><i class="fa-solid fa-eye"></i></div>
            <div class="zaman-ust">
                <span class="zaman-baslik">👀 ${gozlem.kisi}</span>
                <span class="zaman-tarih"><i class="fa-regular fa-clock"></i> ${gozlem.tarih}</span>
            </div>
            ${gozlem.konum ? `<div class="zaman-yetkili"><i class="fa-solid fa-location-dot"></i> ${gozlem.konum}</div>` : ""}
            <p class="zaman-aciklama">${gozlem.not}</p>
        `;

        tunel.appendChild(oge);
    });
}

// Profil Sekme Değişimi
function profilSekmeDegistir(hedefSekme) {
    document.querySelectorAll(".profil-sekme-btn").forEach(btn => {
        if (btn.getAttribute("data-sekme") === hedefSekme) {
            btn.classList.add("aktif");
        } else {
            btn.classList.remove("aktif");
        }
    });

    const sekmeSaglik = document.getElementById("sekmeSaglik");
    const sekmeGozlem = document.getElementById("sekmeGozlem");

    if (hedefSekme === "saglikGecmisi") {
        if (sekmeSaglik) sekmeSaglik.style.display = "block";
        if (sekmeGozlem) sekmeGozlem.style.display = "none";
    } else {
        if (sekmeSaglik) sekmeSaglik.style.display = "none";
        if (sekmeGozlem) sekmeGozlem.style.display = "block";
    }
}

document.querySelectorAll(".profil-sekme-btn").forEach(btn => {
    btn.addEventListener("click", () => {
        profilSekmeDegistir(btn.getAttribute("data-sekme"));
    });
});

window.toggleForm = function (formId) {
    const f = document.getElementById(formId);
    if (f) {
        f.style.display = f.style.display === "none" ? "block" : "none";
    }
};

// Profil Üzerinden Acil Durum / Kayıp Bildirimi
window.profilUzerindenAcilBildir = function () {
    const hayvan = hayvanlar.find(h => String(h.id) === String(aktifProfilHayvanId));
    if (!hayvan) return;

    modalKapat("profilModal");

    // Yardım formunu doldur ve oraya kaydır
    document.getElementById("yardim")?.scrollIntoView({ behavior: "smooth" });
    const yardimHayvanTuru = document.getElementById("yardimHayvanTuru");
    const yardimTuru = document.getElementById("yardimTuru");
    const yardimKonum = document.getElementById("yardimKonum");
    const yardimDetay = document.getElementById("yardimDetay");

    if (yardimHayvanTuru) yardimHayvanTuru.value = hayvan.tur;
    if (yardimTuru) yardimTuru.value = "Kayıp QR Küpeli Hayvan";
    if (yardimKonum) yardimKonum.value = hayvan.konum;
    if (yardimDetay) {
        yardimDetay.value = `DİKKAT: "${hayvan.ad}" isimli, ${hayvan.kupeNo} küpe numaralı canımız için vatandaş acil ihbar / kayıp bildirimi yapmıştır!`;
    }

    toastGoster(`"${hayvan.ad}" için acil bildirim formu hazırlandı. Lütfen kontrol edip yayınlayın! 🚨`, "bilgi");
};

window.gozlemFormunaKaydir = function () {
    profilSekmeDegistir("gozlemler");
    const formKapsayici = document.getElementById("yeniGozlemFormuKapsayici");
    if (formKapsayici) {
        formKapsayici.style.display = "block";
        formKapsayici.scrollIntoView({ behavior: "smooth" });
    }
};

// Yeni Sağlık Kaydı Ekleme (Submit)
if (yeniSaglikFormu) {
    yeniSaglikFormu.addEventListener("submit", function (e) {
        e.preventDefault();
        const hayvan = hayvanlar.find(h => String(h.id) === String(aktifProfilHayvanId));
        if (!hayvan) return;

        const tur = document.getElementById("saglikIslemTuru").value;
        const tarih = document.getElementById("saglikTarih").value || new Date().toLocaleDateString("tr-TR");
        const yetkili = document.getElementById("saglikYetkili").value.trim();
        const aciklama = document.getElementById("saglikAciklama").value.trim();

        if (!tur || !yetkili || !aciklama) {
            toastGoster("Lütfen tüm sağlık alanlarını doldurun!", "hata");
            return;
        }

        if (!hayvan.saglikGecmisi) hayvan.saglikGecmisi = [];

        hayvan.saglikGecmisi.unshift({
            id: Date.now(),
            tarih: tarih.includes("-") ? tarih.split("-").reverse().join(".") : tarih,
            tur,
            yetkili,
            aciklama
        });

        // Eğer kısırlaştırma yapıldıysa ana veriyi de güncelle
        if (tur === "Kısırlaştırma") {
            hayvan.kisir = "Evet (Kısırlaştırıldı)";
        }
        if (tur === "Aşı") {
            hayvan.asi = "Aşıları Tam";
        }

        verileriKaydet();
        saglikZamanTuneliniGuncelle(hayvan);
        hayvanlariGoster();

        yeniSaglikFormu.reset();
        document.getElementById("yeniSaglikFormuKapsayici").style.display = "none";
        toastGoster("Yeni sağlık & aşı kaydı başarıyla işlendi! 🩺", "basarili");
    });
}

// Yeni Gözlem Ekleme (Submit)
if (yeniGozlemFormu) {
    yeniGozlemFormu.addEventListener("submit", function (e) {
        e.preventDefault();
        const hayvan = hayvanlar.find(h => String(h.id) === String(aktifProfilHayvanId));
        if (!hayvan) return;

        const kisi = document.getElementById("gozlemYapan").value.trim();
        const konum = document.getElementById("gozlemKonum").value.trim();
        const not = document.getElementById("gozlemNotu").value.trim();

        if (!kisi || !not) {
            toastGoster("Lütfen adınızı ve gözleminizi giriniz!", "hata");
            return;
        }

        if (!hayvan.gozlemler) hayvan.gozlemler = [];

        hayvan.gozlemler.unshift({
            id: Date.now(),
            tarih: new Date().toLocaleDateString("tr-TR") + " " + new Date().toLocaleTimeString("tr-TR", { hour: '2-digit', minute: '2-digit' }),
            kisi,
            konum,
            not
        });

        verileriKaydet();
        gozlemlerZamanTuneliniGuncelle(hayvan);

        yeniGozlemFormu.reset();
        document.getElementById("yeniGozlemFormuKapsayici").style.display = "none";
        toastGoster("Gözleminiz başarıyla kaydedildi! Teşekkür ederiz 🐾", "basarili");
    });
}

// --- 14. DÜZENLEME MODALI ---
window.duzenleModalAc = function (id) {
    const hayvan = hayvanlar.find(h => String(h.id) === String(id));
    if (!hayvan) return;

    document.getElementById("duzenleHayvanId").value = hayvan.id;
    document.getElementById("duzenleAd").value = hayvan.ad;
    document.getElementById("duzenleTur").value = hayvan.tur;
    document.getElementById("duzenleKupeNo").value = hayvan.kupeNo || benzersizKupeNoUret();
    document.getElementById("duzenleRenk").value = hayvan.renk;
    document.getElementById("duzenleKisir").value = hayvan.kisir || "Evet (Kısırlaştırıldı)";
    document.getElementById("duzenleAsi").value = hayvan.asi || "Aşıları Tam";
    document.getElementById("duzenleSaglik").value = hayvan.saglik || "Sağlıklı & Neşeli";
    document.getElementById("duzenleDurum").value = hayvan.durum || "Sokak Sakini";
    document.getElementById("duzenleKonum").value = hayvan.konum;
    document.getElementById("duzenleAciklama").value = hayvan.aciklama || "";

    duzenleModal.style.display = "flex";
};

if (duzenleForm) {
    duzenleForm.addEventListener("submit", function (e) {
        e.preventDefault();
        const id = document.getElementById("duzenleHayvanId").value;
        const hayvan = hayvanlar.find(h => String(h.id) === String(id));
        if (!hayvan) return;

        hayvan.ad = document.getElementById("duzenleAd").value.trim();
        hayvan.tur = document.getElementById("duzenleTur").value;
        hayvan.kupeNo = document.getElementById("duzenleKupeNo").value.trim();
        hayvan.renk = document.getElementById("duzenleRenk").value.trim();
        hayvan.kisir = document.getElementById("duzenleKisir").value;
        hayvan.asi = document.getElementById("duzenleAsi").value;
        hayvan.saglik = document.getElementById("duzenleSaglik").value;
        hayvan.durum = document.getElementById("duzenleDurum").value;
        hayvan.konum = document.getElementById("duzenleKonum").value.trim();
        hayvan.aciklama = document.getElementById("duzenleAciklama").value.trim();

        verileriKaydet();
        hayvanlariGoster();
        modalKapat("duzenleModal");
        toastGoster("Hayvan ve küpe bilgileri güncellendi! 🐾", "basarili");
    });
}

// --- 15. SAHİPLENME VE İLETİŞİM MODALI ---
window.sahiplenModalAc = function (id) {
    const hayvan = hayvanlar.find(h => String(h.id) === String(id));
    if (!hayvan) return;

    document.getElementById("sahiplenHayvanId").value = hayvan.id;
    document.getElementById("sahiplenHayvanAdi").textContent = hayvan.ad;
    sahiplenModal.style.display = "flex";
};

if (sahiplenForm) {
    sahiplenForm.addEventListener("submit", function (e) {
        e.preventDefault();
        const adSoyad = document.getElementById("basvuranAd").value.trim();
        const hayvanAdi = document.getElementById("sahiplenHayvanAdi").textContent;

        sahiplenForm.reset();
        modalKapat("sahiplenModal");

        toastGoster(`Harika! ${adSoyad}, ${hayvanAdi} için sahiplenme başvurunuz alındı. İletişime geçilecektir! ❤️`, "basarili");
    });
}

// --- 16. ACİL REHBER MODALI & MODAL KAPATMA ---
if (acilRehberBtn) {
    acilRehberBtn.addEventListener("click", () => {
        acilRehberModal.style.display = "flex";
    });
}
if (nobetciVetBtn) {
    nobetciVetBtn.addEventListener("click", () => {
        acilRehberModal.style.display = "flex";
    });
}

window.modalKapat = function (modalId) {
    const m = document.getElementById(modalId);
    if (m) m.style.display = "none";
};

window.addEventListener("click", function (e) {
    if (e.target.classList.contains("modal-arkaplan")) {
        e.target.style.display = "none";
    }
});

// --- 17. VERİLERİ DIŞA / İÇE AKTARMA (JSON) ---
if (disaAktarBtn) {
    disaAktarBtn.addEventListener("click", () => {
        const yedekVerisi = {
            hayvanlar,
            bildirimler,
            tarih: new Date().toISOString()
        };
        const dataStr = "data:text/json;charset=utf-8," + encodeURIComponent(JSON.stringify(yedekVerisi, null, 2));
        const downloadAnchor = document.createElement("a");
        downloadAnchor.setAttribute("href", dataStr);
        downloadAnchor.setAttribute("download", `PatiDestek_Yedek_${new Date().toISOString().slice(0, 10)}.json`);
        document.body.appendChild(downloadAnchor);
        downloadAnchor.click();
        downloadAnchor.remove();
        toastGoster("Veriler ve sağlık geçmişi JSON olarak indirildi 📥", "basarili");
    });
}

if (iceAktarInput) {
    iceAktarInput.addEventListener("change", function (e) {
        const file = e.target.files[0];
        if (!file) return;

        const reader = new FileReader();
        reader.onload = function (event) {
            try {
                const yuklenen = JSON.parse(event.target.result);
                if (yuklenen.hayvanlar && Array.isArray(yuklenen.hayvanlar)) {
                    hayvanlar = yuklenen.hayvanlar;
                }
                if (yuklenen.bildirimler && Array.isArray(yuklenen.bildirimler)) {
                    bildirimler = yuklenen.bildirimler;
                }
                verileriKaydet();
                hayvanlariGoster();
                bildirimleriGoster();
                toastGoster("Yedek veriler başarıyla yüklendi! 🐾", "basarili");
            } catch (err) {
                toastGoster("Geçersiz JSON dosyası yüklendi!", "hata");
            }
        };
        reader.readAsText(file);
    });
}

// --- 18. URL HASH İLE DİREKT QR PROFİL AÇMA ---
function rotaKontrol() {
    const hash = window.location.hash;
    if (hash && (hash.startsWith("#profil-") || hash.startsWith("#pati-"))) {
        const id = hash.replace("#profil-", "").replace("#pati-", "");
        if (id) {
            setTimeout(() => {
                profilModalAc(id);
            }, 300);
        }
    }
}

window.addEventListener("hashchange", rotaKontrol);

// --- 20. CANLI KONUM SİSTEMİ (OTOMATİK GPS ENTEGRASYONU) ---
let kullaniciCanliMarker = null;
window.kullaniciLat = null;
window.kullaniciLng = null;
window.kullaniciAdres = "";

function canliKonumaBaglan(otomatik = false) {
    const canliKonumMetin = document.getElementById("canliKonumMetin");
    const canliKonumBtn = document.getElementById("canliKonumBtn");

    if (!navigator.geolocation) {
        if (canliKonumMetin) canliKonumMetin.textContent = "GPS Desteklenmiyor";
        if (!otomatik) toastGoster("Tarayıcınız konum özelliğini desteklemiyor.", "hata");
        return;
    }

    if (canliKonumMetin) canliKonumMetin.textContent = "Konum Aranıyor...";

    navigator.geolocation.getCurrentPosition(
        async (position) => {
            const lat = position.coords.latitude;
            const lng = position.coords.longitude;
            window.kullaniciLat = lat;
            window.kullaniciLng = lng;

            let yerAdi = `${lat.toFixed(4)}, ${lng.toFixed(4)}`;

            try {
                const response = await fetch(
                    `https://nominatim.openstreetmap.org/reverse?format=json&lat=${lat}&lon=${lng}&zoom=18&addressdetails=1`
                );
                const data = await response.json();
                const semt = data.address?.suburb || data.address?.neighbourhood || data.address?.road || "";
                const ilce = data.address?.town || data.address?.district || data.address?.city || "Isparta";
                yerAdi = semt ? `${semt}, ${ilce}` : ilce;
            } catch (err) {
                yerAdi = `Konumunuz (${lat.toFixed(4)}, ${lng.toFixed(4)})`;
            }

            window.kullaniciAdres = yerAdi;

            // Header'daki canlı konum butonunu güncelle
            if (canliKonumMetin) {
                canliKonumMetin.textContent = `🟢 ${yerAdi}`;
            }
            if (canliKonumBtn) {
                canliKonumBtn.classList.add("aktif");
            }

            // Formlardaki konum alanlarına otomatik yerleştir
            const hayvanKonumInput = document.getElementById("hayvanKonumu");
            if (hayvanKonumInput) {
                hayvanKonumInput.value = yerAdi;
                hayvanKonumInput.dataset.lat = lat;
                hayvanKonumInput.dataset.lng = lng;
            }

            const yardimKonumInput = document.getElementById("yardimKonum");
            if (yardimKonumInput) {
                yardimKonumInput.value = yerAdi;
                yardimKonumInput.dataset.lat = lat;
                yardimKonumInput.dataset.lng = lng;
            }

            // Harita üzerinde canlı konum pinini göster
            if (harita) {
                if (kullaniciCanliMarker) {
                    harita.removeLayer(kullaniciCanliMarker);
                }

                const userIcon = L.divIcon({
                    className: "canli-kullanici-marker",
                    html: '<div class="canli-pulse-halka"></div><div class="canli-merkez-nokta"><i class="fa-solid fa-location-crosshairs"></i></div>',
                    iconSize: [40, 40],
                    iconAnchor: [20, 20]
                });

                kullaniciCanliMarker = L.marker([lat, lng], { icon: userIcon, zIndexOffset: 1000 })
                    .addTo(harita)
                    .bindPopup(`<strong>📍 Canlı Konumunuz</strong><br>${yerAdi}`)
                    .openPopup();

                harita.setView([lat, lng], 15, { animate: true });
            }

            // Eğer hayvanlar henüz varsayılan konumdaysa, kullanıcının canlı konumuna uyarla
            if (hayvanlar && hayvanlar.length > 0) {
                const varsayilanMi = hayvanlar.some(h => h.konum && h.konum.includes("Isparta"));
                if (varsayilanMi) {
                    if (hayvanlar[0]) {
                        hayvanlar[0].lat = lat + 0.0028;
                        hayvanlar[0].lng = lng + 0.0035;
                        hayvanlar[0].konum = `${yerAdi} Çevresi`;
                    }
                    if (hayvanlar[1]) {
                        hayvanlar[1].lat = lat - 0.0032;
                        hayvanlar[1].lng = lng + 0.0025;
                        hayvanlar[1].konum = `${yerAdi} Parkı`;
                    }
                    if (hayvanlar[2]) {
                        hayvanlar[2].lat = lat + 0.0020;
                        hayvanlar[2].lng = lng - 0.0042;
                        hayvanlar[2].konum = `${yerAdi} Meydanı`;
                    }
                    if (hayvanlar[3]) {
                        hayvanlar[3].lat = lat - 0.0022;
                        hayvanlar[3].lng = lng - 0.0028;
                        hayvanlar[3].konum = `${yerAdi} Çarşısı`;
                    }

                    if (bildirimler && bildirimler[0]) {
                        bildirimler[0].lat = lat + 0.0038;
                        bildirimler[0].lng = lng + 0.0018;
                        bildirimler[0].konum = `${yerAdi} Yanı`;
                    }

                    verileriKaydet();
                    hayvanlariGoster();
                    bildirimleriGoster();
                    haritaIceriginiGuncelle();
                }
            }

            toastGoster(`📍 Canlı konumunuza başarıyla bağlanıldı: ${yerAdi}`, "basarili");
        },
        (error) => {
            if (canliKonumMetin) canliKonumMetin.textContent = "Konum Alınamadı";
            if (!otomatik) {
                toastGoster("Konum izni verilmedi. Lütfen tarayıcıdan konum iznini onaylayın.", "hata");
            }
        },
        { enableHighAccuracy: true, timeout: 10000, maximumAge: 60000 }
    );
}

// Canlı Konum Butonları Dinleyicileri
document.getElementById("canliKonumBtn")?.addEventListener("click", () => {
    canliKonumaBaglan(false);
});

document.getElementById("haritaCanliKonumBtn")?.addEventListener("click", () => {
    if (window.kullaniciLat && window.kullaniciLng && harita) {
        harita.setView([window.kullaniciLat, window.kullaniciLng], 16, { animate: true });
        if (kullaniciCanliMarker) kullaniciCanliMarker.openPopup();
        toastGoster("Canlı konumunuza odaklanıldı 📍", "basarili");
    } else {
        canliKonumaBaglan(false);
    }
});

// --- 21. İSTATİSTİK KARTLARI TIKLAMA VE DOĞRUDAN LİSTELEME ---
function istatistikTiklamaAksiyonlari() {
    // 1. Tüm Kayıtlı Dostlarımız
    document.getElementById("kartToplamHayvan")?.addEventListener("click", () => {
        if (turFiltresi) turFiltresi.value = "Tümü";
        if (durumFiltresi) durumFiltresi.value = "Tümü";
        if (hayvanArama) hayvanArama.value = "";
        hayvanlariGoster();
        document.getElementById("hayvanlar")?.scrollIntoView({ behavior: "smooth" });
        toastGoster("🐾 Tüm kayıtlı hayvanlarımız listelendi.", "bilgi");
    });

    // 2. Sadece Kediler
    document.getElementById("kartToplamKedi")?.addEventListener("click", () => {
        if (turFiltresi) turFiltresi.value = "Kedi";
        if (durumFiltresi) durumFiltresi.value = "Tümü";
        if (hayvanArama) hayvanArama.value = "";
        hayvanlariGoster();
        document.getElementById("hayvanlar")?.scrollIntoView({ behavior: "smooth" });
        toastGoster("🐱 Kediler filtrelendi.", "bilgi");
    });

    // 3. Sadece Köpekler
    document.getElementById("kartToplamKopek")?.addEventListener("click", () => {
        if (turFiltresi) turFiltresi.value = "Köpek";
        if (durumFiltresi) durumFiltresi.value = "Tümü";
        if (hayvanArama) hayvanArama.value = "";
        hayvanlariGoster();
        document.getElementById("hayvanlar")?.scrollIntoView({ behavior: "smooth" });
        toastGoster("🐶 Köpekler filtrelendi.", "bilgi");
    });

    // 4. Yuva Arayanlar
    document.getElementById("kartToplamYuva")?.addEventListener("click", () => {
        if (turFiltresi) turFiltresi.value = "Tümü";
        if (durumFiltresi) durumFiltresi.value = "Sahiplendirilmeyi Bekliyor";
        if (hayvanArama) hayvanArama.value = "";
        hayvanlariGoster();
        document.getElementById("hayvanlar")?.scrollIntoView({ behavior: "smooth" });
        toastGoster("🟢 Yuva arayan canlarımız filtrelendi.", "bilgi");
    });

    // 5. Yardım Bildirimleri
    document.getElementById("kartToplamBildirim")?.addEventListener("click", () => {
        bildirimleriGoster();
        document.getElementById("yardim")?.scrollIntoView({ behavior: "smooth" });
        toastGoster("🚨 Acil yardım bildirimleri listelendi.", "bilgi");
    });

    // Hero Butonu: Hayvanlarımızı Gör
    document.getElementById("heroHayvanlarBtn")?.addEventListener("click", (e) => {
        e.preventDefault();
        if (turFiltresi) turFiltresi.value = "Tümü";
        if (durumFiltresi) durumFiltresi.value = "Tümü";
        hayvanlariGoster();
        document.getElementById("hayvanlar")?.scrollIntoView({ behavior: "smooth" });
    });
}

// --- 19. SAYFA YÜKLENDİĞİNDE BAŞLAT ---
document.addEventListener("DOMContentLoaded", function () {
    haritayiBaslat();
    hayvanlariGoster();
    bildirimleriGoster();
    istatistikleriGuncelle();
    istatistikTiklamaAksiyonlari();
    rotaKontrol();
    
    // Canlı GPS konumuna doğrudan bağlan
    setTimeout(() => {
        canliKonumaBaglan(true);
    }, 600);

    console.log("🐾 PatiDestek Canlı Konum ve Hayvan Takip Sistemi Hazır!");
});
