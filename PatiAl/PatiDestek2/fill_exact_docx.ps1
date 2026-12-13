$ErrorActionPreference = "Stop"

$desktopDir = "C:\Users\EXCALİBUR\OneDrive\Resimler\Ekler\Desktop"
$baseDir = "C:\Users\EXCALİBUR\OneDrive\Resimler\Ekler\Desktop\PatiDestek2"

$origDocx = Join-Path $desktopDir "mesleki_cozumleme_formlar_ve_belgeler_v2_20250528101554.docx"
$desktopPdf = Join-Path $desktopDir "PatiDestek_Sinav_Dokumani.pdf"
$desktopPdf2 = Join-Path $desktopDir "mesleki_cozumleme_formlar_ve_belgeler_v2_20250528101554.pdf"
$folderPdf = Join-Path $baseDir "PatiDestek_Sinav_Dokumani.pdf"
$folderDocx = Join-Path $baseDir "mesleki_cozumleme_BP207_sinav_dolu.docx"

$imgSoru2 = Join-Path $baseDir "diagram_soru2_flowchart.png"
$imgSoru3 = Join-Path $baseDir "diagram_soru3_usecase.png"
$imgSoru4 = Join-Path $baseDir "diagram_soru4_er.png"

Write-Output "Starting Word COM automation..."
$word = New-Object -ComObject Word.Application
$word.Visible = $false
$word.DisplayAlerts = 0

try {
    $doc = $word.Documents.Open($origDocx)
    Write-Output "Opened original docx. Tables count: $($doc.Tables.Count)"

    # --- TABLE 1: HEADER TABLE ---
    $tbl1 = $doc.Tables.Item(1)
    # Row 4, Cell 2: Student Number and Name
    $cellStudent = $tbl1.Cell(4, 2)
    $cellStudent.Range.Text = "254309038 / Cemre Sütlü"
    $cellStudent.Range.Font.Name = "Times New Roman"
    $cellStudent.Range.Font.Size = 11
    $cellStudent.Range.Font.Bold = 1
    Write-Output "Filled Student Name & Number in Table 1: 254309038 / Cemre Sütlü"

    # --- TABLE 2: QUESTIONS AND ANSWERS ---
    $tbl2 = $doc.Tables.Item(2)

    # 1. ROW 1 (SORU 1)
    Write-Output "Filling Row 1 (Soru 1)..."
    $cell1 = $tbl2.Cell(1, 1)
    # Remove empty paragraphs
    $pCount1 = $cell1.Range.Paragraphs.Count
    for ($i = $pCount1; $i -gt 1; $i--) {
        try {
            $p = $cell1.Range.Paragraphs.Item($i)
            if ($p.Range.Text.Trim() -eq "") { $p.Range.Delete() }
        } catch {}
    }
    $ans1 = @"

1. Proje Adı:
PatiDestek: Sokak Hayvanları Akıllı QR Küpe/Tasma Destekli Takip, Canlı Konum ve Acil Destek Portalı

2. Temel Motivasyon:
Sokak hayvanlarının aşı, kısırlaştırma ve tedavi geçmişlerinin düzenli tutulamaması; kaybolma, trafik kazası ve acil yaralanma durumlarında yerel yönetimler, veteriner klinikleri ve duyarlı vatandaşlar arasındaki koordinasyon eksikliği can kayıplarına yol açmaktadır. Projenin temel motivasyonu; sahipsiz sokak hayvanlarının sağlık karnelerini dijitalleştirerek şeffaf ve sürdürülebilir bir takip altyapısı kurmak, acil yardım çağrılarında zaman kaybını önleyerek koordineli müdahale sağlamak ve sokak hayvanlarının sahiplendirilmesini hızlandırmaktır.

3. Özgünlük Değerlendirmesi:
PatiDestek; geleneksel kulak küpesi ve tasmaları dinamik QR kod entegrasyonuyla "Dijital Hayvan Pasaportu"na dönüştürür. Vatandaşlar, herhangi bir mobil uygulama yükleme zorunluluğu olmadan cep telefonu kamerasıyla QR kodu taratarak hayvanın aşı ve operasyon geçmişini görebilir; tek dokunuşla canlı GPS besleme ve gözlem notu ekleyebilir. Leaflet tabanlı interaktif harita, acil durum takip kodları (PATI-XXXX), nöbetçi veteriner çağrı rehberi ve çevrimdışı yerel yedekleme mimarisiyle belediye barınak sistemlerine kolayca entegre edilebilir, düşük maliyetli ve özgün bir çözüm sunar.

(Kelime Sayısı: 148 Kelime - Azami 200 Kelime Kuralına Tam Uygundur.)
"@
    $r1 = $cell1.Range
    $r1.Collapse(0)
    $r1.MoveEnd(1, -1)
    $r1.InsertAfter($ans1)
    $r1.Font.Name = "Times New Roman"
    $r1.Font.Size = 10.5
    $r1.ParagraphFormat.LineSpacingRule = 0
    $r1.ParagraphFormat.SpaceAfter = 3

    # 2. ROW 2 (SORU 2 FLOWCHART)
    Write-Output "Filling Row 2 (Soru 2 Flowchart)..."
    $cell2 = $tbl2.Cell(2, 1)
    $pCount2 = $cell2.Range.Paragraphs.Count
    for ($i = $pCount2; $i -gt 1; $i--) {
        try {
            $p = $cell2.Range.Paragraphs.Item($i)
            if ($p.Range.Text.Trim() -eq "") { $p.Range.Delete() }
        } catch {}
    }
    $r2 = $cell2.Range
    $r2.Collapse(0)
    $r2.MoveEnd(1, -1)
    $shape2 = $r2.InlineShapes.AddPicture($imgSoru2, $false, $true)
    $shape2.Width = 420
    $shape2.Height = 460

    # 3. ROW 3 (SORU 3 USE-CASE)
    Write-Output "Filling Row 3 (Soru 3 Use-Case)..."
    $cell3 = $tbl2.Cell(3, 1)
    $pCount3 = $cell3.Range.Paragraphs.Count
    for ($i = $pCount3; $i -gt 1; $i--) {
        try {
            $p = $cell3.Range.Paragraphs.Item($i)
            if ($p.Range.Text.Trim() -eq "") { $p.Range.Delete() }
        } catch {}
    }
    $r3 = $cell3.Range
    $r3.Collapse(0)
    $r3.MoveEnd(1, -1)
    $shape3 = $r3.InlineShapes.AddPicture($imgSoru3, $false, $true)
    $shape3.Width = 420
    $shape3.Height = 460

    # 4. ROW 4 (SORU 4 E-R)
    Write-Output "Filling Row 4 (Soru 4 E-R)..."
    $cell4 = $tbl2.Cell(4, 1)
    $pCount4 = $cell4.Range.Paragraphs.Count
    for ($i = $pCount4; $i -gt 1; $i--) {
        try {
            $p = $cell4.Range.Paragraphs.Item($i)
            if ($p.Range.Text.Trim() -eq "") { $p.Range.Delete() }
        } catch {}
    }
    $r4 = $cell4.Range
    $r4.Collapse(0)
    $r4.MoveEnd(1, -1)
    $shape4 = $r4.InlineShapes.AddPicture($imgSoru4, $false, $true)
    $shape4.Width = 420
    $shape4.Height = 460

    # 5. ROW 5 (SORU 5 SQL)
    Write-Output "Filling Row 5 (Soru 5 SQL)..."
    $cell5 = $tbl2.Cell(5, 1)
    $pCount5 = $cell5.Range.Paragraphs.Count
    for ($i = $pCount5; $i -gt 1; $i--) {
        try {
            $p = $cell5.Range.Paragraphs.Item($i)
            if ($p.Range.Text.Trim() -eq "") { $p.Range.Delete() }
        } catch {}
    }
    $ans5 = @"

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

-- 3. GÖZLEMLER TABLOSU (1-N İlişki)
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
    $r5 = $cell5.Range
    $r5.Collapse(0)
    $r5.MoveEnd(1, -1)
    $r5.InsertAfter($ans5)
    $r5.Font.Name = "Consolas"
    $r5.Font.Size = 7.5
    $r5.ParagraphFormat.LineSpacingRule = 0
    $r5.ParagraphFormat.SpaceAfter = 0

    $totalPages = $doc.ComputeStatistics(2)
    Write-Output "COMPUTED PAGE COUNT IN WORD: $totalPages"

    # Save directly to the original docx on Desktop
    $doc.Save()
    Write-Output "Saved directly to original docx: $origDocx"

    # Also save a backup copy in PatiDestek2
    $doc.SaveCopyAs($folderDocx)
    Write-Output "Saved copy to: $folderDocx"

    # Export to PDF
    Write-Output "Exporting to PDFs..."
    $doc.ExportAsFixedFormat($desktopPdf, 17)
    Write-Output "Exported to Desktop PDF: $desktopPdf"

    $doc.ExportAsFixedFormat($desktopPdf2, 17)
    Write-Output "Exported to Desktop PDF 2: $desktopPdf2"

    $doc.ExportAsFixedFormat($folderPdf, 17)
    Write-Output "Exported to Folder PDF: $folderPdf"

    Write-Output "ALL EXPORTS COMPLETED SUCCESSFULLY!"
} catch {
    Write-Output "ERROR: $_"
} finally {
    if ($doc) { $doc.Close($false) }
    $word.Quit()
    [System.Runtime.Interopservices.Marshal]::ReleaseComObject($word) | Out-Null
    [System.GC]::Collect()
    [System.GC]::WaitForPendingFinalizers()
}
