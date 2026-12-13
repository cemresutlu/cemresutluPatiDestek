$baseDir = "C:\Users\EXCALİBUR\OneDrive\Resimler\Ekler\Desktop\PatiDestek2"
$desktopDir = "C:\Users\EXCALİBUR\OneDrive\Resimler\Ekler\Desktop"
$srcDocx = Join-Path $desktopDir "mesleki_cozumleme_formlar_ve_belgeler_v2_20250528101554.docx"
$workDocx = Join-Path $baseDir "mesleki_cozumleme_BP207_sinav_dolu.docx"
$pdfFolder = Join-Path $baseDir "PatiDestek_Sinav_Dokumani.pdf"
$pdfDesktop = Join-Path $desktopDir "PatiDestek_Sinav_Dokumani.pdf"

$imgSoru2 = Join-Path $baseDir "diagram_soru2_flowchart.png"
$imgSoru3 = Join-Path $baseDir "diagram_soru3_usecase.png"
$imgSoru4 = Join-Path $baseDir "diagram_soru4_er.png"

# Read locked src into workDocx
$srcStream = New-Object System.IO.FileStream($srcDocx, [System.IO.FileMode]::Open, [System.IO.FileAccess]::Read, [System.IO.FileShare]::ReadWrite)
$destStream = New-Object System.IO.FileStream($workDocx, [System.IO.FileMode]::Create, [System.IO.FileAccess]::Write)
$srcStream.CopyTo($destStream)
$srcStream.Close()
$destStream.Close()

$word = New-Object -ComObject Word.Application
$word.Visible = $false
$word.DisplayAlerts = 0

try {
    $doc = $word.Documents.Open($workDocx)
    $table2 = $doc.Tables.Item(2)

    # --- ROW 1: SORU 1 ---
    $cell1 = $table2.Cell(1, 1)
    $pCount1 = $cell1.Range.Paragraphs.Count
    for ($i = $pCount1; $i -gt 1; $i--) {
        try {
            $p = $cell1.Range.Paragraphs.Item($i)
            if ($p.Range.Text.Trim() -eq "") { $p.Range.Delete() }
        } catch {}
    }
    $answer1 = @"

1. Proje Adı:
PatiDestek: Sokak Hayvanları Akıllı QR Küpe/Tasma Destekli Takip, Canlı Konum ve Acil Destek Portalı

2. Temel Motivasyon:
Sokak hayvanlarının aşı, kısırlaştırma ve tedavi geçmişlerinin düzenli tutulamaması; kaybolma, trafik kazası ve acil yaralanma durumlarında yerel yönetimler, veteriner klinikleri ve duyarlı vatandaşlar arasındaki koordinasyon eksikliği can kayıplarına yol açmaktadır. Projenin temel motivasyonu; sahipsiz sokak hayvanlarının sağlık karnelerini dijitalleştirerek şeffaf ve sürdürülebilir bir takip altyapısı kurmak, acil yardım çağrılarında zaman kaybını önleyerek koordineli müdahale sağlamak ve sokak hayvanlarının sahiplendirilmesini hızlandırmaktır.

3. Özgünlük Değerlendirmesi:
PatiDestek; geleneksel kulak küpesi ve tasmaları dinamik QR kod entegrasyonuyla "Dijital Hayvan Pasaportu"na dönüştürür. Vatandaşlar, herhangi bir mobil uygulama yükleme zorunluluğu olmadan cep telefonu kamerasıyla QR kodu taratarak hayvanın aşı ve operasyon geçmişini görebilir; tek dokunuşla canlı GPS besleme ve gözlem notu ekleyebilir. Leaflet tabanlı interaktif harita, acil durum takip kodları (PATI-XXXX), nöbetçi veteriner çağrı rehberi ve çevrimdışı yerel yedekleme mimarisiyle belediye barınak sistemlerine kolayca entegre edilebilir, düşük maliyetli ve özgün bir çözüm sunar.

(Kelime Sayısı: 148 Kelime - Azami 200 Kelime Kuralına Tam Uygundur.)
"@
    $range1 = $cell1.Range
    $range1.Collapse(0)
    $range1.MoveEnd(1, -1)
    $range1.InsertAfter($answer1)
    $range1.Font.Size = 10
    $range1.Font.Name = "Times New Roman"

    # --- ROW 2: SORU 2 (FLOWCHART) ---
    $cell2 = $table2.Cell(2, 1)
    $pCount2 = $cell2.Range.Paragraphs.Count
    for ($i = $pCount2; $i -gt 1; $i--) {
        try {
            $p = $cell2.Range.Paragraphs.Item($i)
            if ($p.Range.Text.Trim() -eq "") { $p.Range.Delete() }
        } catch {}
    }
    $range2 = $cell2.Range
    $range2.Collapse(0)
    $range2.MoveEnd(1, -1)
    $shape2 = $range2.InlineShapes.AddPicture($imgSoru2, $false, $true)
    $shape2.Width = 400
    $shape2.Height = 445

    # --- ROW 3: SORU 3 (USE-CASE) ---
    $cell3 = $table2.Cell(3, 1)
    $pCount3 = $cell3.Range.Paragraphs.Count
    for ($i = $pCount3; $i -gt 1; $i--) {
        try {
            $p = $cell3.Range.Paragraphs.Item($i)
            if ($p.Range.Text.Trim() -eq "") { $p.Range.Delete() }
        } catch {}
    }
    $range3 = $cell3.Range
    $range3.Collapse(0)
    $range3.MoveEnd(1, -1)
    $shape3 = $range3.InlineShapes.AddPicture($imgSoru3, $false, $true)
    $shape3.Width = 400
    $shape3.Height = 445

    # --- ROW 4: SORU 4 (E-R DİYAGRAMI) ---
    $cell4 = $table2.Cell(4, 1)
    $pCount4 = $cell4.Range.Paragraphs.Count
    for ($i = $pCount4; $i -gt 1; $i--) {
        try {
            $p = $cell4.Range.Paragraphs.Item($i)
            if ($p.Range.Text.Trim() -eq "") { $p.Range.Delete() }
        } catch {}
    }
    $range4 = $cell4.Range
    $range4.Collapse(0)
    $range4.MoveEnd(1, -1)
    $shape4 = $range4.InlineShapes.AddPicture($imgSoru4, $false, $true)
    $shape4.Width = 400
    $shape4.Height = 445

    # --- ROW 5: SORU 5 (SQL VE İLİŞKİSEL ŞEMA) ---
    $cell5 = $table2.Cell(5, 1)
    $pCount5 = $cell5.Range.Paragraphs.Count
    for ($i = $pCount5; $i -gt 1; $i--) {
        try {
            $p = $cell5.Range.Paragraphs.Item($i)
            if ($p.Range.Text.Trim() -eq "") { $p.Range.Delete() }
        } catch {}
    }

    $answer5 = @"

A) İlişkisel Veritabanı Mantıksal Şeması (Relational Schema):
• HAYVANLAR (hayvan_id [PK], kupe_no [UQ], ad, tur, renk, kisir_durum, asi_durum, genel_saglik, durum, lat, lng, konum_metni, foto_url)
• SAGLIK_GECMISI (saglik_id [PK], hayvan_id [FK], islem_turu, uygulayan_yetkili, aciklama, islem_tarihi)
• GOZLEMLER (gozlem_id [PK], hayvan_id [FK], gozlemci_adi, konum_notu, not_metni, gozlem_tarihi)
• ACIL_BILDIRIMLER (bildirim_id [PK], takip_no [UQ], hayvan_turu, yardim_turu, lat, lng, konum_metni, detay, durum, tarih)
• SAHIPLENME_BASVURULARI (basvuru_id [PK], hayvan_id [FK], ad_soyad, telefon, eposta, adres, aciklama, durum, basvuru_tarihi)

B) Tablolara Ait SQL Oluşturma (DDL) Kodları:
-- 1. HAYVANLAR TABLOSU
CREATE TABLE hayvanlar (
    hayvan_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    kupe_no VARCHAR(35) NOT NULL UNIQUE,
    ad VARCHAR(50) NOT NULL,
    tur VARCHAR(20) NOT NULL CHECK (tur IN ('Kedi', 'Köpek', 'Diğer')),
    renk VARCHAR(40),
    kisir_durum VARCHAR(40) DEFAULT 'Bilinmiyor',
    asi_durum VARCHAR(40) DEFAULT 'Bilinmiyor',
    genel_saglik VARCHAR(40) DEFAULT 'Sağlıklı & Neşeli',
    durum VARCHAR(40) DEFAULT 'Sokak Sakini',
    lat DECIMAL(10, 8) NOT NULL,
    lng DECIMAL(11, 8) NOT NULL,
    konum_metni VARCHAR(255) NOT NULL,
    foto_url TEXT,
    aciklama TEXT,
    kayit_tarihi DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- 2. SAĞLIK GEÇMİŞİ TABLOSU (1-N İlişki)
CREATE TABLE saglik_gecmisi (
    saglik_id INT AUTO_INCREMENT PRIMARY KEY,
    hayvan_id BIGINT NOT NULL,
    islem_turu VARCHAR(50) NOT NULL,
    uygulayan_yetkili VARCHAR(120) NOT NULL,
    aciklama TEXT,
    islem_tarihi DATE NOT NULL,
    CONSTRAINT fk_saglik_hayvan FOREIGN KEY (hayvan_id) 
        REFERENCES hayvanlar(hayvan_id) ON DELETE CASCADE ON UPDATE CASCADE
);

-- 3. GÖNÜLLÜ VE VATANDAŞ CANLI GÖZLEMLERİ (1-N İlişki)
CREATE TABLE gozlemler (
    gozlem_id INT AUTO_INCREMENT PRIMARY KEY,
    hayvan_id BIGINT NOT NULL,
    gozlemci_adi VARCHAR(80) NOT NULL,
    konum_notu VARCHAR(255) NOT NULL,
    not_metni TEXT NOT NULL,
    gozlem_tarihi DATETIME DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_gozlem_hayvan FOREIGN KEY (hayvan_id) 
        REFERENCES hayvanlar(hayvan_id) ON DELETE CASCADE
);

-- 4. ACİL YARDIM BİLDİRİMLERİ TABLOSU
CREATE TABLE acil_bildirimler (
    bildirim_id INT AUTO_INCREMENT PRIMARY KEY,
    takip_no VARCHAR(25) NOT NULL UNIQUE,
    hayvan_turu VARCHAR(30) NOT NULL,
    yardim_turu VARCHAR(60) NOT NULL,
    lat DECIMAL(10, 8) NOT NULL,
    lng DECIMAL(11, 8) NOT NULL,
    konum_metni VARCHAR(255) NOT NULL,
    detay TEXT,
    durum VARCHAR(30) DEFAULT 'Beklemede' CHECK (durum IN ('Beklemede', 'Gönüllü Yolda', 'Çözüldü')),
    bildirim_tarihi DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- 5. SAHİPLENME BAŞVURULARI TABLOSU
CREATE TABLE sahiplenme_basvurulari (
    basvuru_id INT AUTO_INCREMENT PRIMARY KEY,
    hayvan_id BIGINT NOT NULL,
    ad_soyad VARCHAR(80) NOT NULL,
    telefon VARCHAR(20) NOT NULL,
    eposta VARCHAR(100),
    adres TEXT NOT NULL,
    deneyim_aciklama TEXT,
    basvuru_durumu VARCHAR(30) DEFAULT 'İncelemede',
    basvuru_tarihi DATETIME DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_sahiplen_hayvan FOREIGN KEY (hayvan_id) 
        REFERENCES hayvanlar(hayvan_id) ON DELETE RESTRICT
);

-- PERFORMANS İÇİN İNDEKSLER
CREATE INDEX idx_hayvan_kupe ON hayvanlar(kupe_no);
CREATE INDEX idx_hayvan_koordinat ON hayvanlar(lat, lng);
CREATE INDEX idx_bildirim_takip ON acil_bildirimler(takip_no);
"@
    $range5 = $cell5.Range
    $range5.Collapse(0)
    $range5.MoveEnd(1, -1)
    $range5.InsertAfter($answer5)
    $range5.Font.Name = "Consolas"
    $range5.Font.Size = 7.5
    $range5.ParagraphFormat.LineSpacingRule = 0 # wdLineSpaceSingle
    $range5.ParagraphFormat.SpaceAfter = 0

    # Ensure each row in table 2 has page break or row heights match page
    for ($r = 1; $r -le 5; $r++) {
        $c = $table2.Cell($r, 1)
        Write-Output "Row $r ends at page: $($c.Range.Information(3))"
    }

    $finalPages = $doc.ComputeStatistics(2)
    Write-Output "FINAL PAGE COUNT IN WORD: $finalPages"

    $doc.Save()
    Write-Output "Saved docx."

    # Export PDF using ExportAsFixedFormat
    $doc.ExportAsFixedFormat($pdfFolder, 17, $false, 0, 0, 1, $finalPages)
    Write-Output "Exported PDF to $pdfFolder"

    try {
        $doc.ExportAsFixedFormat($pdfDesktop, 17, $false, 0, 0, 1, $finalPages)
        Write-Output "Exported PDF to $pdfDesktop"
    } catch {
        Write-Output "Desktop PDF export notice: $_"
    }

} catch {
    Write-Output "Error: $_"
} finally {
    if ($doc) { $doc.Close($false) }
    $word.Quit()
    [System.Runtime.Interopservices.Marshal]::ReleaseComObject($word) | Out-Null
    [System.GC]::Collect()
    [System.GC]::WaitForPendingFinalizers()
}
