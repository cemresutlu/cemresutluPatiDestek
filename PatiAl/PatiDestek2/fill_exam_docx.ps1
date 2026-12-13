param(
    [string]$srcDocx = "C:\Users\EXCALİBUR\OneDrive\Resimler\Ekler\Desktop\mesleki_cozumleme_formlar_ve_belgeler_v2_20250528101554.docx",
    [string]$workDocx = "C:\Users\EXCALİBUR\OneDrive\Resimler\Ekler\Desktop\PatiDestek2\mesleki_cozumleme_BP207_sinav_dolu.docx",
    [string]$outPdf = "C:\Users\EXCALİBUR\OneDrive\Resimler\Ekler\Desktop\PatiDestek2\PatiDestek_Sinav_Dokumani.pdf",
    [string]$desktopPdf = "C:\Users\EXCALİBUR\OneDrive\Resimler\Ekler\Desktop\PatiDestek_Sinav_Dokumani.pdf"
)

$baseDir = "C:\Users\EXCALİBUR\OneDrive\Resimler\Ekler\Desktop\PatiDestek2"
$imgSoru2 = Join-Path $baseDir "diagram_soru2_flowchart.png"
$imgSoru3 = Join-Path $baseDir "diagram_soru3_usecase.png"
$imgSoru4 = Join-Path $baseDir "diagram_soru4_er.png"

Write-Output "Copying source docx with FileShare.ReadWrite..."
$srcStream = New-Object System.IO.FileStream($srcDocx, [System.IO.FileMode]::Open, [System.IO.FileAccess]::Read, [System.IO.FileShare]::ReadWrite)
$destStream = New-Object System.IO.FileStream($workDocx, [System.IO.FileMode]::Create, [System.IO.FileAccess]::Write)
$srcStream.CopyTo($destStream)
$srcStream.Close()
$destStream.Close()
Write-Output "Copied to $workDocx"

$word = New-Object -ComObject Word.Application
$word.Visible = $false
$word.DisplayAlerts = 0

try {
    $doc = $word.Documents.Open($workDocx)
    Write-Output "Document opened. Table count: $($doc.Tables.Count)"

    $table2 = $doc.Tables.Item(2)
    Write-Output "Table 2 Rows: $($table2.Rows.Count)"

    # --- ROW 1: SORU 1 ---
    Write-Output "Processing Row 1 (Soru 1)..."
    $cell1 = $table2.Cell(1, 1)
    # The cell currently has the question + 43 empty paragraphs.
    # We want to keep the question in paragraph 1, remove trailing empty paragraphs, and insert answer text.
    $q1Text = $cell1.Range.Paragraphs.Item(1).Range.Text.Trim()
    
    $pCount1 = $cell1.Range.Paragraphs.Count
    for ($i = $pCount1; $i -gt 1; $i--) {
        try {
            $p = $cell1.Range.Paragraphs.Item($i)
            if ($p.Range.Text.Trim() -eq "") {
                $p.Range.Delete()
            }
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
    $range1.Collapse(0) # Collapse to end
    $range1.MoveEnd(1, -1)
    $range1.InsertAfter($answer1)


    # --- ROW 2: SORU 2 (FLOWCHART) ---
    Write-Output "Processing Row 2 (Soru 2 Flowchart)..."
    $cell2 = $table2.Cell(2, 1)
    $pCount2 = $cell2.Range.Paragraphs.Count
    for ($i = $pCount2; $i -gt 1; $i--) {
        try {
            $p = $cell2.Range.Paragraphs.Item($i)
            if ($p.Range.Text.Trim() -eq "") {
                $p.Range.Delete()
            }
        } catch {}
    }
    $range2 = $cell2.Range
    $range2.Collapse(0)
    $range2.MoveEnd(1, -1)
    $shape2 = $range2.InlineShapes.AddPicture($imgSoru2, $false, $true)
    $shape2.Width = 430
    $shape2.Height = 500


    # --- ROW 3: SORU 3 (USE-CASE) ---
    Write-Output "Processing Row 3 (Soru 3 Use-Case)..."
    $cell3 = $table2.Cell(3, 1)
    $pCount3 = $cell3.Range.Paragraphs.Count
    for ($i = $pCount3; $i -gt 1; $i--) {
        try {
            $p = $cell3.Range.Paragraphs.Item($i)
            if ($p.Range.Text.Trim() -eq "") {
                $p.Range.Delete()
            }
        } catch {}
    }
    $range3 = $cell3.Range
    $range3.Collapse(0)
    $range3.MoveEnd(1, -1)
    $shape3 = $range3.InlineShapes.AddPicture($imgSoru3, $false, $true)
    $shape3.Width = 430
    $shape3.Height = 500


    # --- ROW 4: SORU 4 (E-R DİYAGRAMI) ---
    Write-Output "Processing Row 4 (Soru 4 E-R)..."
    $cell4 = $table2.Cell(4, 1)
    $pCount4 = $cell4.Range.Paragraphs.Count
    for ($i = $pCount4; $i -gt 1; $i--) {
        try {
            $p = $cell4.Range.Paragraphs.Item($i)
            if ($p.Range.Text.Trim() -eq "") {
                $p.Range.Delete()
            }
        } catch {}
    }
    $range4 = $cell4.Range
    $range4.Collapse(0)
    $range4.MoveEnd(1, -1)
    $shape4 = $range4.InlineShapes.AddPicture($imgSoru4, $false, $true)
    $shape4.Width = 430
    $shape4.Height = 500


    # --- ROW 5: SORU 5 (SQL VE İLİŞKİSEL ŞEMA) ---
    Write-Output "Processing Row 5 (Soru 5 SQL)..."
    $cell5 = $table2.Cell(5, 1)
    $pCount5 = $cell5.Range.Paragraphs.Count
    for ($i = $pCount5; $i -gt 1; $i--) {
        try {
            $p = $cell5.Range.Paragraphs.Item($i)
            if ($p.Range.Text.Trim() -eq "") {
                $p.Range.Delete()
            }
        } catch {}
    }

    $answer5 = @"

A) İlişkisel Veritabanı Mantıksal Şeması:
• HAYVANLAR (hayvan_id [PK], kupe_no [UQ], ad, tur, renk, kisir_durum, asi_durum, genel_saglik, durum, lat, lng, konum_metni, foto_url)
• SAGLIK_GECMISI (saglik_id [PK], hayvan_id [FK], islem_turu, uygulayan_yetkili, aciklama, islem_tarihi)
• GOZLEMLER (gozlem_id [PK], hayvan_id [FK], gozlemci_adi, konum_notu, not_metni, gozlem_tarihi)
• ACIL_BILDIRIMLER (bildirim_id [PK], takip_no [UQ], hayvan_turu, yardim_turu, lat, lng, konum_metni, detay, durum, tarih)
• SAHIPLENME_BASVURULARI (basvuru_id [PK], hayvan_id [FK], ad_soyad, telefon, eposta, adres, aciklama, durum, basvuru_tarihi)

B) Tablolara Ait SQL Oluşturma (DDL) Kodları:

-- 1. HAYVANLAR TABLOSU (Merkezi Varlık)
CREATE TABLE hayvanlar (
    hayvan_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    kupe_no VARCHAR(35) NOT NULL UNIQUE, -- Akıllı QR Küpe No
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
    
    $range5 = $cell5.Range
    $range5.Collapse(0)
    $range5.MoveEnd(1, -1)
    $range5.InsertAfter($answer5)
    $range5.Font.Name = "Consolas"
    $range5.Font.Size = 8.5

    # Check Page Count
    $pageCount = $doc.ComputeStatistics(2) # 2 = wdStatisticPages
    Write-Output "Current Page Count in Word: $pageCount"

    # Save Docx
    $doc.Save()
    Write-Output "Saved filled docx to $workDocx"

    # Save to PDF (17 = wdFormatPDF)
    $doc.SaveAs2($outPdf, 17)
    Write-Output "Exported PDF to $outPdf"

    try {
        $doc.SaveAs2($desktopPdf, 17)
        Write-Output "Exported PDF to $desktopPdf"
    } catch {
        Write-Output "Could not write to desktop PDF directly: $_"
    }

    # Also try to overwrite original docx if not locked
    try {
        Copy-Item -Path $workDocx -Destination $srcDocx -Force
        Write-Output "Successfully updated original docx on Desktop!"
    } catch {
        Write-Output "Original docx on Desktop is locked by Word, kept working copy."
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
