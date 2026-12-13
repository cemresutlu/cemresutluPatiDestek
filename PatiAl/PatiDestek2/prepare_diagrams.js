const fs = require('fs');
const path = require('path');
const { spawnSync } = require('child_process');

const chromePath = 'C:\\Program Files\\Google\\Chrome\\Application\\chrome.exe';

function renderSvgToPng(svgPath, pngPath, width = 1000, height = 1200) {
    const htmlContent = `<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<style>
* { margin:0; padding:0; box-sizing: border-box; }
body { background: white; width: ${width}px; height: ${height}px; display: flex; align-items: center; justify-content: center; overflow: hidden; }
svg { width: 100%; height: 100%; }
</style>
</head>
<body>
${fs.readFileSync(svgPath, 'utf-8')}
</body>
</html>`;

    const tempHtml = path.resolve(__dirname, 'temp_render.html');
    fs.writeFileSync(tempHtml, htmlContent, 'utf-8');

    spawnSync(chromePath, [
        '--headless=new',
        '--disable-gpu',
        '--no-sandbox',
        `--window-size=${width},${height}`,
        `--screenshot=${pngPath}`,
        tempHtml
    ]);

    if (fs.existsSync(tempHtml)) fs.unlinkSync(tempHtml);
    console.log(`Rendered ${path.basename(pngPath)}:`, fs.existsSync(pngPath) ? `${fs.statSync(pngPath).size} bytes` : 'FAILED');
}

// 1. SORU 2: FLOWCHART SVG
const svg2 = `<svg viewBox="0 0 740 830" xmlns="http://www.w3.org/2000/svg">
    <defs>
        <marker id="arr-bw" viewBox="0 0 10 10" refX="9" refY="5" markerWidth="6" markerHeight="6" orient="auto-start-reverse">
            <path d="M 0 1 L 10 5 L 0 9 z" fill="#000000" />
        </marker>
    </defs>

    <!-- BAŞLA -->
    <rect x="290" y="8" width="160" height="34" rx="17" fill="#ffffff" stroke="#000000" stroke-width="2" />
    <text x="370" y="30" font-size="12.5" font-weight="bold" text-anchor="middle" font-family="'Times New Roman', serif">BAŞLA</text>

    <line x1="370" y1="42" x2="370" y2="70" stroke="#000000" stroke-width="1.8" marker-end="url(#arr-bw)" />

    <!-- BAŞLANGIÇ YÜKLEME (PARALELKENAR) -->
    <polygon points="240,70 500,70 470,108 210,108" fill="#ffffff" stroke="#000000" stroke-width="1.8" />
    <text x="355" y="93" font-size="11.5" font-weight="bold" text-anchor="middle" font-family="'Times New Roman', serif">Sistem Açılışı: Veritabanı / Yerel Verileri Yükle</text>

    <line x1="355" y1="108" x2="355" y2="138" stroke="#000000" stroke-width="1.8" marker-end="url(#arr-bw)" />

    <!-- ANA KARAR EŞKENAR DÖRTGENİ -->
    <polygon points="355,138 495,178 355,218 215,178" fill="#ffffff" stroke="#000000" stroke-width="2" />
    <text x="355" y="174" font-size="12" font-weight="bold" text-anchor="middle" font-family="'Times New Roman', serif">İşlem Türü?</text>
    <text x="355" y="190" font-size="10" text-anchor="middle" font-family="'Times New Roman', serif">(4 Ana Modül)</text>

    <!-- KOL 1: QR KOD OKUMA -->
    <line x1="215" y1="178" x2="95" y2="178" stroke="#000000" stroke-width="1.8" />
    <line x1="95" y1="178" x2="95" y2="238" stroke="#000000" stroke-width="1.8" marker-end="url(#arr-bw)" />
    <text x="135" y="170" font-size="10.5" font-weight="bold" font-family="'Times New Roman', serif">1. QR Okutma</text>

    <rect x="20" y="238" width="150" height="40" fill="#ffffff" stroke="#000000" stroke-width="1.5" />
    <text x="95" y="256" font-size="10.5" font-weight="bold" text-anchor="middle" font-family="'Times New Roman', serif">QR Küpe Kodu Çöz</text>
    <text x="95" y="270" font-size="9.5" text-anchor="middle" font-family="'Times New Roman', serif">Hayvan ID Eşleştir</text>

    <line x1="95" y1="278" x2="95" y2="310" stroke="#000000" stroke-width="1.8" marker-end="url(#arr-bw)" />

    <rect x="20" y="310" width="150" height="40" fill="#ffffff" stroke="#000000" stroke-width="1.5" />
    <text x="95" y="328" font-size="10.5" font-weight="bold" text-anchor="middle" font-family="'Times New Roman', serif">Sağlık Karnesi &amp;</text>
    <text x="95" y="342" font-size="9.5" text-anchor="middle" font-family="'Times New Roman', serif">Zaman Tüneli Listele</text>

    <line x1="95" y1="350" x2="95" y2="385" stroke="#000000" stroke-width="1.8" marker-end="url(#arr-bw)" />

    <polygon points="95,385 160,415 95,445 30,415" fill="#ffffff" stroke="#000000" stroke-width="1.5" />
    <text x="95" y="412" font-size="9.5" font-weight="bold" text-anchor="middle" font-family="'Times New Roman', serif">Gözlem/GPS</text>
    <text x="95" y="424" font-size="9" text-anchor="middle" font-family="'Times New Roman', serif">Eklensin mi?</text>

    <line x1="95" y1="445" x2="95" y2="480" stroke="#000000" stroke-width="1.8" marker-end="url(#arr-bw)" />
    <text x="105" y="463" font-size="9" font-weight="bold">Evet</text>

    <rect x="20" y="480" width="150" height="40" fill="#ffffff" stroke="#000000" stroke-width="1.5" />
    <text x="95" y="498" font-size="10" font-weight="bold" text-anchor="middle" font-family="'Times New Roman', serif">Canlı GPS Konumu Al</text>
    <text x="95" y="512" font-size="9" text-anchor="middle" font-family="'Times New Roman', serif">&amp; Gözlem Notunu Yaz</text>

    <!-- KOL 2: ACİL YARDIM ÇAĞRISI -->
    <line x1="305" y1="203" x2="270" y2="203" stroke="#000000" stroke-width="1.8" />
    <line x1="270" y1="203" x2="270" y2="238" stroke="#000000" stroke-width="1.8" marker-end="url(#arr-bw)" />
    <text x="215" y="223" font-size="10.5" font-weight="bold" font-family="'Times New Roman', serif">2. Acil İhbar</text>

    <rect x="195" y="238" width="150" height="40" fill="#ffffff" stroke="#000000" stroke-width="1.5" />
    <text x="270" y="256" font-size="10.5" font-weight="bold" text-anchor="middle" font-family="'Times New Roman', serif">Acil İhbar Formu Doldur</text>
    <text x="270" y="270" font-size="9.5" text-anchor="middle" font-family="'Times New Roman', serif">(Tür, Durum, Açıklama)</text>

    <line x1="270" y1="278" x2="270" y2="310" stroke="#000000" stroke-width="1.8" marker-end="url(#arr-bw)" />

    <rect x="195" y="310" width="150" height="40" fill="#ffffff" stroke="#000000" stroke-width="1.5" />
    <text x="270" y="328" font-size="10" font-weight="bold" text-anchor="middle" font-family="'Times New Roman', serif">Cihaz GPS Konumunu</text>
    <text x="270" y="342" font-size="9" text-anchor="middle" font-family="'Times New Roman', serif">İhbar Noktasına Bağla</text>

    <line x1="270" y1="350" x2="270" y2="480" stroke="#000000" stroke-width="1.8" marker-end="url(#arr-bw)" />

    <rect x="195" y="480" width="150" height="40" fill="#ffffff" stroke="#000000" stroke-width="1.5" />
    <text x="270" y="498" font-size="10" font-weight="bold" text-anchor="middle" font-family="'Times New Roman', serif">PATI-XXXX Takip Kodu Üret</text>
    <text x="270" y="512" font-size="9" text-anchor="middle" font-family="'Times New Roman', serif">&amp; Haritada Alarm İkonu Aç</text>

    <!-- KOL 3: YENİ HAYVAN KAYDI -->
    <line x1="405" y1="203" x2="445" y2="203" stroke="#000000" stroke-width="1.8" />
    <line x1="445" y1="203" x2="445" y2="238" stroke="#000000" stroke-width="1.8" marker-end="url(#arr-bw)" />
    <text x="455" y="223" font-size="10.5" font-weight="bold" font-family="'Times New Roman', serif">3. Yeni Kayıt</text>

    <rect x="375" y="238" width="145" height="40" fill="#ffffff" stroke="#000000" stroke-width="1.5" />
    <text x="447" y="256" font-size="10.5" font-weight="bold" text-anchor="middle" font-family="'Times New Roman', serif">Kayıt Formu Girişi</text>
    <text x="447" y="270" font-size="9" text-anchor="middle" font-family="'Times New Roman', serif">(Ad, Tür, Kısır, Sağlık)</text>

    <line x1="447" y1="278" x2="447" y2="310" stroke="#000000" stroke-width="1.8" marker-end="url(#arr-bw)" />

    <rect x="375" y="310" width="145" height="40" fill="#ffffff" stroke="#000000" stroke-width="1.5" />
    <text x="447" y="328" font-size="10" font-weight="bold" text-anchor="middle" font-family="'Times New Roman', serif">Fotoğraf Yükle &amp; Canvas</text>
    <text x="447" y="342" font-size="9" text-anchor="middle" font-family="'Times New Roman', serif">Base64 ile Boyut Küçült</text>

    <line x1="447" y1="350" x2="447" y2="480" stroke="#000000" stroke-width="1.8" marker-end="url(#arr-bw)" />

    <rect x="375" y="480" width="145" height="40" fill="#ffffff" stroke="#000000" stroke-width="1.5" />
    <text x="447" y="498" font-size="10" font-weight="bold" text-anchor="middle" font-family="'Times New Roman', serif">TR-PATI-32-XXXX Küpe</text>
    <text x="447" y="512" font-size="9" text-anchor="middle" font-family="'Times New Roman', serif">&amp; Dinamik QR Kod Oluştur</text>

    <!-- KOL 4: HARİTA VE SAHİPLENME -->
    <line x1="495" y1="178" x2="625" y2="178" stroke="#000000" stroke-width="1.8" />
    <line x1="625" y1="178" x2="625" y2="238" stroke="#000000" stroke-width="1.8" marker-end="url(#arr-bw)" />
    <text x="535" y="170" font-size="10.5" font-weight="bold" font-family="'Times New Roman', serif">4. Harita / Sahiplen</text>

    <rect x="550" y="238" width="150" height="40" fill="#ffffff" stroke="#000000" stroke-width="1.5" />
    <text x="625" y="256" font-size="10.5" font-weight="bold" text-anchor="middle" font-family="'Times New Roman', serif">Leaflet Haritayı Yükle</text>
    <text x="625" y="270" font-size="9.5" text-anchor="middle" font-family="'Times New Roman', serif">Sokak / Uydu Katmanı</text>

    <line x1="625" y1="278" x2="625" y2="310" stroke="#000000" stroke-width="1.8" marker-end="url(#arr-bw)" />

    <rect x="550" y="310" width="150" height="40" fill="#ffffff" stroke="#000000" stroke-width="1.5" />
    <text x="625" y="328" font-size="10" font-weight="bold" text-anchor="middle" font-family="'Times New Roman', serif">Filtreleme &amp; Arama Yap</text>
    <text x="625" y="342" font-size="9" text-anchor="middle" font-family="'Times New Roman', serif">(Kedi, Köpek, Acil, Yuva)</text>

    <line x1="625" y1="350" x2="625" y2="480" stroke="#000000" stroke-width="1.8" marker-end="url(#arr-bw)" />

    <rect x="550" y="480" width="150" height="40" fill="#ffffff" stroke="#000000" stroke-width="1.5" />
    <text x="625" y="498" font-size="10" font-weight="bold" text-anchor="middle" font-family="'Times New Roman', serif">Sahiplenme Başvuru Formu</text>
    <text x="625" y="512" font-size="9" text-anchor="middle" font-family="'Times New Roman', serif">İletişim &amp; Adres Bilgisi Al</text>

    <!-- BİRLEŞME HATTI -->
    <line x1="95" y1="520" x2="95" y2="565" stroke="#000000" stroke-width="1.8" />
    <line x1="270" y1="520" x2="270" y2="565" stroke="#000000" stroke-width="1.8" />
    <line x1="447" y1="520" x2="447" y2="565" stroke="#000000" stroke-width="1.8" />
    <line x1="625" y1="520" x2="625" y2="565" stroke="#000000" stroke-width="1.8" />

    <line x1="95" y1="565" x2="625" y2="565" stroke="#000000" stroke-width="2" />
    <line x1="360" y1="565" x2="360" y2="595" stroke="#000000" stroke-width="1.8" marker-end="url(#arr-bw)" />

    <!-- VERİTABANI İŞLEMİ -->
    <rect x="210" y="595" width="300" height="40" fill="#ffffff" stroke="#000000" stroke-width="1.8" />
    <text x="360" y="613" font-size="11" font-weight="bold" text-anchor="middle" font-family="'Times New Roman', serif">Veritabanı / Yerel Hafıza Güncellemesi</text>
    <text x="360" y="627" font-size="9.5" text-anchor="middle" font-family="'Times New Roman', serif">verileriKaydet() &amp; Harita Markerlarını Yenile</text>

    <line x1="360" y1="635" x2="360" y2="668" stroke="#000000" stroke-width="1.8" marker-end="url(#arr-bw)" />

    <!-- ÇIKTI: KULLANICI BİLDİRİMİ -->
    <polygon points="240,668 480,668 450,708 210,708" fill="#ffffff" stroke="#000000" stroke-width="1.8" />
    <text x="345" y="687" font-size="11" font-weight="bold" text-anchor="middle" font-family="'Times New Roman', serif">Ekrana Bilgi Mesajı Göster ("İşlem Başarılı")</text>
    <text x="345" y="700" font-size="9.5" text-anchor="middle" font-family="'Times New Roman', serif">Açık Modalı Kapat &amp; Listeleri Tazele</text>

    <line x1="345" y1="708" x2="345" y2="742" stroke="#000000" stroke-width="1.8" marker-end="url(#arr-bw)" />

    <!-- BİTİR -->
    <rect x="265" y="742" width="160" height="34" rx="17" fill="#ffffff" stroke="#000000" stroke-width="2" />
    <text x="345" y="764" font-size="12.5" font-weight="bold" text-anchor="middle" font-family="'Times New Roman', serif">BİTİR</text>
</svg>`;

// 2. SORU 3: USE-CASE SVG
const svg3 = `<svg viewBox="0 0 740 830" xmlns="http://www.w3.org/2000/svg">
    <!-- SİSTEM SINIRI (BOUNDARY) -->
    <rect x="155" y="10" width="430" height="810" fill="#ffffff" stroke="#000000" stroke-width="2" stroke-dasharray="6,4" />
    <text x="370" y="32" font-size="12.5" font-weight="bold" text-anchor="middle" font-family="'Times New Roman', serif" letter-spacing="1">
        PATİDESTEK SİSTEM SINIRI (SYSTEM BOUNDARY)
    </text>

    <!-- SOL AKTÖR 1: VATANDAŞ -->
    <g transform="translate(15, 115)">
        <circle cx="45" cy="20" r="14" fill="#ffffff" stroke="#000000" stroke-width="2" />
        <line x1="45" y1="34" x2="45" y2="75" stroke="#000000" stroke-width="2" />
        <line x1="15" y1="48" x2="75" y2="48" stroke="#000000" stroke-width="2" />
        <line x1="45" y1="75" x2="20" y2="115" stroke="#000000" stroke-width="2" />
        <line x1="45" y1="75" x2="70" y2="115" stroke="#000000" stroke-width="2" />
        <text x="45" y="133" font-size="11.5" font-weight="bold" text-anchor="middle" font-family="'Times New Roman', serif">Vatandaş /</text>
        <text x="45" y="147" font-size="10.5" text-anchor="middle" font-family="'Times New Roman', serif">Hayvansever</text>
    </g>

    <!-- SOL AKTÖR 2: GÖNÜLLÜ -->
    <g transform="translate(15, 495)">
        <circle cx="45" cy="20" r="14" fill="#ffffff" stroke="#000000" stroke-width="2" />
        <line x1="45" y1="34" x2="45" y2="75" stroke="#000000" stroke-width="2" />
        <line x1="15" y1="48" x2="75" y2="48" stroke="#000000" stroke-width="2" />
        <line x1="45" y1="75" x2="20" y2="115" stroke="#000000" stroke-width="2" />
        <line x1="45" y1="75" x2="70" y2="115" stroke="#000000" stroke-width="2" />
        <text x="45" y="133" font-size="11.5" font-weight="bold" text-anchor="middle" font-family="'Times New Roman', serif">Kayıtlı Gönüllü</text>
        <text x="45" y="147" font-size="10.5" text-anchor="middle" font-family="'Times New Roman', serif">&amp; Mahalle Sakini</text>
    </g>

    <!-- SAĞ AKTÖR 3: VETERİNER -->
    <g transform="translate(635, 115)">
        <circle cx="45" cy="20" r="14" fill="#ffffff" stroke="#000000" stroke-width="2" />
        <line x1="45" y1="34" x2="45" y2="75" stroke="#000000" stroke-width="2" />
        <line x1="15" y1="48" x2="75" y2="48" stroke="#000000" stroke-width="2" />
        <line x1="45" y1="75" x2="20" y2="115" stroke="#000000" stroke-width="2" />
        <line x1="45" y1="75" x2="70" y2="115" stroke="#000000" stroke-width="2" />
        <text x="45" y="133" font-size="11.5" font-weight="bold" text-anchor="middle" font-family="'Times New Roman', serif">Veteriner Hekim</text>
        <text x="45" y="147" font-size="10.5" text-anchor="middle" font-family="'Times New Roman', serif">&amp; Klinik Yetkilisi</text>
    </g>

    <!-- SAĞ AKTÖR 4: YÖNETİCİ -->
    <g transform="translate(635, 495)">
        <circle cx="45" cy="20" r="14" fill="#ffffff" stroke="#000000" stroke-width="2" />
        <line x1="45" y1="34" x2="45" y2="75" stroke="#000000" stroke-width="2" />
        <line x1="15" y1="48" x2="75" y2="48" stroke="#000000" stroke-width="2" />
        <line x1="45" y1="75" x2="20" y2="115" stroke="#000000" stroke-width="2" />
        <line x1="45" y1="75" x2="70" y2="115" stroke="#000000" stroke-width="2" />
        <text x="45" y="133" font-size="11.5" font-weight="bold" text-anchor="middle" font-family="'Times New Roman', serif">Sistem Yöneticisi</text>
        <text x="45" y="147" font-size="10.5" text-anchor="middle" font-family="'Times New Roman', serif">&amp; Belediye Barınak</text>
    </g>

    <!-- USE CASES -->
    <!-- UC-1: QR Okutma -->
    <ellipse cx="370" cy="70" rx="135" ry="22" fill="#ffffff" stroke="#000000" stroke-width="1.6" />
    <text x="370" y="74" font-size="11" font-weight="bold" text-anchor="middle" font-family="'Times New Roman', serif">UC-1: Akıllı QR Küpe/Tasma Okutma</text>

    <!-- UC-2: Sağlık Karnesi -->
    <ellipse cx="370" cy="135" rx="145" ry="24" fill="#ffffff" stroke="#000000" stroke-width="1.6" />
    <text x="370" y="139" font-size="11" font-weight="bold" text-anchor="middle" font-family="'Times New Roman', serif">UC-2: Dijital Sağlık Karnesi Görüntüleme</text>

    <!-- UC-3: Canlı Gözlem -->
    <ellipse cx="370" cy="205" rx="140" ry="24" fill="#ffffff" stroke="#000000" stroke-width="1.6" />
    <text x="370" y="209" font-size="11" font-weight="bold" text-anchor="middle" font-family="'Times New Roman', serif">UC-3: Canlı Gözlem &amp; Konum Ekleme</text>

    <!-- UC-4: Acil İhbar Açma -->
    <ellipse cx="370" cy="275" rx="145" ry="25" fill="#ffffff" stroke="#000000" stroke-width="1.8" />
    <text x="370" y="279" font-size="11" font-weight="bold" text-anchor="middle" font-family="'Times New Roman', serif">UC-4: Acil Yardım &amp; İhbar Talebi Açma</text>

    <!-- UC-5: Harita Takip -->
    <ellipse cx="370" cy="345" rx="150" ry="25" fill="#ffffff" stroke="#000000" stroke-width="1.6" />
    <text x="370" y="349" font-size="11" font-weight="bold" text-anchor="middle" font-family="'Times New Roman', serif">UC-5: Harita Üzerinde Arama ve Filtreleme</text>

    <!-- UC-6: Sahiplenme -->
    <ellipse cx="370" cy="415" rx="140" ry="24" fill="#ffffff" stroke="#000000" stroke-width="1.6" />
    <text x="370" y="419" font-size="11" font-weight="bold" text-anchor="middle" font-family="'Times New Roman', serif">UC-6: Yuva Arayan Canı Sahiplenme</text>

    <!-- UC-7: Yeni Hayvan Kaydı -->
    <ellipse cx="370" cy="490" rx="145" ry="25" fill="#ffffff" stroke="#000000" stroke-width="1.8" />
    <text x="370" y="494" font-size="11" font-weight="bold" text-anchor="middle" font-family="'Times New Roman', serif">UC-7: Yeni Hayvan Kaydı &amp; Küpe No Üretme</text>

    <!-- UC-7 Include -->
    <ellipse cx="370" cy="560" rx="120" ry="19" fill="#ffffff" stroke="#000000" stroke-width="1.2" stroke-dasharray="4,3" />
    <text x="370" y="564" font-size="10" font-style="italic" text-anchor="middle" font-family="'Times New Roman', serif">&lt;&lt;include&gt;&gt; Dinamik QR Kod Basımı</text>
    <line x1="370" y1="515" x2="370" y2="541" stroke="#000000" stroke-width="1.2" stroke-dasharray="4,3" />

    <!-- UC-8: Tedavi / Aşı Girişi -->
    <ellipse cx="370" cy="625" rx="145" ry="25" fill="#ffffff" stroke="#000000" stroke-width="1.8" />
    <text x="370" y="629" font-size="11" font-weight="bold" text-anchor="middle" font-family="'Times New Roman', serif">UC-8: Aşı, Kısırlaştırma &amp; Tedavi Girişi</text>

    <!-- UC-9: Acil İhbar Yönetimi -->
    <ellipse cx="370" cy="695" rx="140" ry="24" fill="#ffffff" stroke="#000000" stroke-width="1.6" />
    <text x="370" y="699" font-size="11" font-weight="bold" text-anchor="middle" font-family="'Times New Roman', serif">UC-9: Acil İhbar Durumunu Yönet ("Yolda")</text>

    <!-- UC-10: JSON Yedekleme -->
    <ellipse cx="370" cy="765" rx="135" ry="22" fill="#ffffff" stroke="#000000" stroke-width="1.6" />
    <text x="370" y="769" font-size="10.5" font-weight="bold" text-anchor="middle" font-family="'Times New Roman', serif">UC-10: JSON Veri İçe / Dışa Aktarma</text>

    <!-- İLİŞKİ ÇİZGİLERİ -->
    <line x1="75" y1="155" x2="240" y2="70" stroke="#000000" stroke-width="1.3" />
    <line x1="75" y1="155" x2="228" y2="135" stroke="#000000" stroke-width="1.3" />
    <line x1="75" y1="155" x2="235" y2="205" stroke="#000000" stroke-width="1.3" />
    <line x1="75" y1="155" x2="230" y2="275" stroke="#000000" stroke-width="1.4" />
    <line x1="75" y1="155" x2="225" y2="345" stroke="#000000" stroke-width="1.3" />
    <line x1="75" y1="155" x2="235" y2="415" stroke="#000000" stroke-width="1.3" />

    <line x1="75" y1="535" x2="235" y2="205" stroke="#000000" stroke-width="1.3" />
    <line x1="75" y1="535" x2="230" y2="490" stroke="#000000" stroke-width="1.3" />
    <line x1="75" y1="535" x2="235" y2="695" stroke="#000000" stroke-width="1.3" />
    <line x1="75" y1="535" x2="225" y2="345" stroke="#000000" stroke-width="1.3" />

    <line x1="640" y1="155" x2="510" y2="135" stroke="#000000" stroke-width="1.3" />
    <line x1="640" y1="155" x2="510" y2="490" stroke="#000000" stroke-width="1.3" />
    <line x1="640" y1="155" x2="510" y2="625" stroke="#000000" stroke-width="1.5" />
    <line x1="640" y1="155" x2="505" y2="695" stroke="#000000" stroke-width="1.3" />

    <line x1="640" y1="535" x2="510" y2="490" stroke="#000000" stroke-width="1.3" />
    <line x1="640" y1="535" x2="505" y2="695" stroke="#000000" stroke-width="1.3" />
    <line x1="640" y1="535" x2="500" y2="765" stroke="#000000" stroke-width="1.5" />
</svg>`;

// 3. SORU 4: E-R SVG
const svg4 = `<svg viewBox="0 0 740 830" xmlns="http://www.w3.org/2000/svg">
    <text x="370" y="24" font-size="12.5" font-weight="bold" text-anchor="middle" font-family="'Times New Roman', serif">
        PATİDESTEK E-R (ENTITY - RELATIONSHIP) VERİTABANI DİYAGRAMI
    </text>
    <text x="370" y="39" font-size="9.5" text-anchor="middle" font-family="'Times New Roman', serif">
        [PK: Birincil Anahtar, FK: Yabancı Anahtar, 1-N: Bire-Çok İlişki Kardinalitesi]
    </text>

    <!-- 1. MERKEZİ VARLIK: HAYVANLAR -->
    <rect x="245" y="255" width="250" height="205" fill="#ffffff" stroke="#000000" stroke-width="2" />
    <rect x="245" y="255" width="250" height="28" fill="#f0f0f0" stroke="#000000" stroke-width="1.2" />
    <text x="370" y="274" font-size="11.5" font-weight="bold" text-anchor="middle" font-family="'Times New Roman', serif">HAYVANLAR (tbl_hayvan)</text>

    <text x="255" y="302" font-size="10" font-weight="bold" font-family="'Times New Roman', serif">PK  hayvan_id : BIGINT (Auto)</text>
    <text x="255" y="317" font-size="10" font-weight="bold" font-family="'Times New Roman', serif">UQ  kupe_no : VARCHAR(35)</text>
    <text x="255" y="332" font-size="9.5" font-family="'Times New Roman', serif">• ad : VARCHAR(50)</text>
    <text x="255" y="347" font-size="9.5" font-family="'Times New Roman', serif">• tur : VARCHAR(20) [Kedi, Köpek..]</text>
    <text x="255" y="362" font-size="9.5" font-family="'Times New Roman', serif">• renk, cinsiyet, yas : VARCHAR</text>
    <text x="255" y="377" font-size="9.5" font-family="'Times New Roman', serif">• kisir_durum, asi_durum : VARCHAR</text>
    <text x="255" y="392" font-size="9.5" font-family="'Times New Roman', serif">• durum : VARCHAR (Sokak, Sahiplen)</text>
    <text x="255" y="407" font-size="9.5" font-family="'Times New Roman', serif">• lat, lng : DECIMAL(10,8) [GPS]</text>
    <text x="255" y="422" font-size="9.5" font-family="'Times New Roman', serif">• konum_metni : VARCHAR(255)</text>
    <text x="255" y="437" font-size="9.5" font-family="'Times New Roman', serif">• foto_url, kayit_tarihi</text>
    <text x="255" y="452" font-size="9.5" font-weight="bold" font-family="'Times New Roman', serif">FK  kaydeden_id : INT</text>

    <!-- 2. VARLIK: SAĞLIK GEÇMİŞİ -->
    <rect x="510" y="60" width="215" height="150" fill="#ffffff" stroke="#000000" stroke-width="1.8" />
    <rect x="510" y="60" width="215" height="26" fill="#f0f0f0" stroke="#000000" stroke-width="1.2" />
    <text x="617" y="77" font-size="11" font-weight="bold" text-anchor="middle" font-family="'Times New Roman', serif">SAGLIK_GECMISI</text>

    <text x="520" y="103" font-size="9.5" font-weight="bold" font-family="'Times New Roman', serif">PK  saglik_id : INT (Auto)</text>
    <text x="520" y="118" font-size="9.5" font-weight="bold" font-family="'Times New Roman', serif">FK  hayvan_id : BIGINT</text>
    <text x="520" y="133" font-size="9.5" font-family="'Times New Roman', serif">• islem_turu : VARCHAR(50)</text>
    <text x="520" y="148" font-size="9.5" font-family="'Times New Roman', serif">• uygulayan_yetkili : VARCHAR(120)</text>
    <text x="520" y="163" font-size="9.5" font-family="'Times New Roman', serif">• aciklama : TEXT</text>
    <text x="520" y="178" font-size="9.5" font-family="'Times New Roman', serif">• islem_tarihi : DATE</text>

    <!-- İLİŞKİ 1 -->
    <polygon points="450,175 485,195 450,215 415,195" fill="#ffffff" stroke="#000000" stroke-width="1.4" />
    <text x="450" y="199" font-size="9" font-weight="bold" text-anchor="middle" font-family="'Times New Roman', serif">Sahiptir</text>
    <line x1="380" y1="255" x2="425" y2="205" stroke="#000000" stroke-width="1.4" />
    <line x1="475" y1="195" x2="510" y2="175" stroke="#000000" stroke-width="1.4" />
    <text x="375" y="243" font-size="10" font-weight="bold">1</text>
    <text x="495" y="167" font-size="10" font-weight="bold">N</text>

    <!-- 3. VARLIK: GÖZLEMLER -->
    <rect x="510" y="510" width="215" height="150" fill="#ffffff" stroke="#000000" stroke-width="1.8" />
    <rect x="510" y="510" width="215" height="26" fill="#f0f0f0" stroke="#000000" stroke-width="1.2" />
    <text x="617" y="527" font-size="11" font-weight="bold" text-anchor="middle" font-family="'Times New Roman', serif">GOZLEMLER (tbl_gozlem)</text>

    <text x="520" y="553" font-size="9.5" font-weight="bold" font-family="'Times New Roman', serif">PK  gozlem_id : INT (Auto)</text>
    <text x="520" y="568" font-size="9.5" font-weight="bold" font-family="'Times New Roman', serif">FK  hayvan_id : BIGINT</text>
    <text x="520" y="583" font-size="9.5" font-family="'Times New Roman', serif">• gozlemci_adi : VARCHAR(80)</text>
    <text x="520" y="598" font-size="9.5" font-family="'Times New Roman', serif">• konum_notu : VARCHAR(255)</text>
    <text x="520" y="613" font-size="9.5" font-family="'Times New Roman', serif">• not_metni : TEXT</text>
    <text x="520" y="628" font-size="9.5" font-family="'Times New Roman', serif">• gozlem_tarihi : DATETIME</text>

    <!-- İLİŞKİ 2 -->
    <polygon points="450,495 485,515 450,535 415,515" fill="#ffffff" stroke="#000000" stroke-width="1.4" />
    <text x="450" y="519" font-size="9" font-weight="bold" text-anchor="middle" font-family="'Times New Roman', serif">Alır</text>
    <line x1="400" y1="460" x2="425" y2="505" stroke="#000000" stroke-width="1.4" />
    <line x1="475" y1="520" x2="510" y2="535" stroke="#000000" stroke-width="1.4" />
    <text x="390" y="477" font-size="10" font-weight="bold">1</text>
    <text x="495" y="550" font-size="10" font-weight="bold">N</text>

    <!-- 4. VARLIK: SAHİPLENME -->
    <rect x="15" y="510" width="215" height="150" fill="#ffffff" stroke="#000000" stroke-width="1.8" />
    <rect x="15" y="510" width="215" height="26" fill="#f0f0f0" stroke="#000000" stroke-width="1.2" />
    <text x="122" y="527" font-size="11" font-weight="bold" text-anchor="middle" font-family="'Times New Roman', serif">SAHIPLENME_BASVURU</text>

    <text x="25" y="553" font-size="9.5" font-weight="bold" font-family="'Times New Roman', serif">PK  basvuru_id : INT (Auto)</text>
    <text x="25" y="568" font-size="9.5" font-weight="bold" font-family="'Times New Roman', serif">FK  hayvan_id : BIGINT</text>
    <text x="25" y="583" font-size="9.5" font-family="'Times New Roman', serif">• ad_soyad : VARCHAR(80)</text>
    <text x="25" y="598" font-size="9.5" font-family="'Times New Roman', serif">• telefon : VARCHAR(20)</text>
    <text x="25" y="613" font-size="9.5" font-family="'Times New Roman', serif">• eposta, adres : TEXT</text>
    <text x="25" y="628" font-size="9.5" font-family="'Times New Roman', serif">• durum, basvuru_tarihi</text>

    <!-- İLİŞKİ 3 -->
    <polygon points="295,495 330,515 295,535 260,515" fill="#ffffff" stroke="#000000" stroke-width="1.4" />
    <text x="295" y="519" font-size="9" font-weight="bold" text-anchor="middle" font-family="'Times New Roman', serif">Konudur</text>
    <line x1="330" y1="460" x2="310" y2="500" stroke="#000000" stroke-width="1.4" />
    <line x1="270" y1="520" x2="230" y2="535" stroke="#000000" stroke-width="1.4" />
    <text x="335" y="477" font-size="10" font-weight="bold">1</text>
    <text x="238" y="550" font-size="10" font-weight="bold">N</text>

    <!-- 5. VARLIK: ACİL YARDIM BİLDİRİMİ -->
    <rect x="15" y="60" width="215" height="150" fill="#ffffff" stroke="#000000" stroke-width="1.8" />
    <rect x="15" y="60" width="215" height="26" fill="#f0f0f0" stroke="#000000" stroke-width="1.2" />
    <text x="122" y="77" font-size="11" font-weight="bold" text-anchor="middle" font-family="'Times New Roman', serif">ACIL_BILDIRIM</text>

    <text x="25" y="103" font-size="9.5" font-weight="bold" font-family="'Times New Roman', serif">PK  bildirim_id : INT (Auto)</text>
    <text x="25" y="118" font-size="9.5" font-weight="bold" font-family="'Times New Roman', serif">UQ  takip_no : VARCHAR(25)</text>
    <text x="25" y="133" font-size="9.5" font-family="'Times New Roman', serif">• hayvan_turu : VARCHAR(30)</text>
    <text x="25" y="148" font-size="9.5" font-family="'Times New Roman', serif">• yardim_turu : VARCHAR(60)</text>
    <text x="25" y="163" font-size="9.5" font-family="'Times New Roman', serif">• lat, lng, konum_metni</text>
    <text x="25" y="178" font-size="9.5" font-family="'Times New Roman', serif">• durum, bildirim_tarihi</text>

    <!-- İLİŞKİ 4 -->
    <polygon points="295,175 330,195 295,215 260,195" fill="#ffffff" stroke="#000000" stroke-width="1.4" />
    <text x="295" y="199" font-size="9" font-weight="bold" text-anchor="middle" font-family="'Times New Roman', serif">Açar</text>
    <line x1="230" y1="175" x2="265" y2="195" stroke="#000000" stroke-width="1.4" />
    <line x1="325" y1="205" x2="350" y2="255" stroke="#000000" stroke-width="1.4" />
    <text x="238" y="167" font-size="10" font-weight="bold">N</text>
    <text x="358" y="243" font-size="10" font-weight="bold">1</text>

    <!-- 6. VARLIK: KULLANICILAR -->
    <rect x="250" y="695" width="240" height="120" fill="#ffffff" stroke="#000000" stroke-width="1.8" />
    <rect x="250" y="695" width="240" height="26" fill="#f0f0f0" stroke="#000000" stroke-width="1.2" />
    <text x="370" y="712" font-size="11" font-weight="bold" text-anchor="middle" font-family="'Times New Roman', serif">KULLANICILAR (tbl_kullanici)</text>

    <text x="260" y="737" font-size="9.5" font-weight="bold" font-family="'Times New Roman', serif">PK  kullanici_id : INT (Auto)</text>
    <text x="260" y="752" font-size="9.5" font-family="'Times New Roman', serif">• ad_soyad : VARCHAR(80)</text>
    <text x="260" y="767" font-size="9.5" font-weight="bold" font-family="'Times New Roman', serif">UQ  eposta : VARCHAR(100)</text>
    <text x="260" y="782" font-size="9.5" font-family="'Times New Roman', serif">• rol : ENUM ('Vatandas', 'Vet', 'Admin')</text>
    <text x="260" y="797" font-size="9.5" font-family="'Times New Roman', serif">• telefon, kayit_tarihi</text>

    <line x1="370" y1="460" x2="370" y2="695" stroke="#000000" stroke-width="1.2" stroke-dasharray="4,4" />
    <text x="378" y="680" font-size="9" font-weight="bold">1 (Yönetir)</text>
</svg>`;

fs.writeFileSync(path.resolve(__dirname, 'diagram_soru2_flowchart.svg'), svg2, 'utf-8');
fs.writeFileSync(path.resolve(__dirname, 'diagram_soru3_usecase.svg'), svg3, 'utf-8');
fs.writeFileSync(path.resolve(__dirname, 'diagram_soru4_er.svg'), svg4, 'utf-8');

renderSvgToPng(path.resolve(__dirname, 'diagram_soru2_flowchart.svg'), path.resolve(__dirname, 'diagram_soru2_flowchart.png'), 1000, 1150);
renderSvgToPng(path.resolve(__dirname, 'diagram_soru3_usecase.svg'), path.resolve(__dirname, 'diagram_soru3_usecase.png'), 1000, 1150);
renderSvgToPng(path.resolve(__dirname, 'diagram_soru4_er.svg'), path.resolve(__dirname, 'diagram_soru4_er.png'), 1000, 1150);
