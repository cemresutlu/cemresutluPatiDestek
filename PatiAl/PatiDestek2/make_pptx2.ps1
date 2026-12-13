# PatiDestek PPTX Olusturucu v2 - Benzersiz shape ID'leri ile
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem

$outPath = "C:\Users\EXCALİBUR\OneDrive\Resimler\Ekler\Desktop\PatiDestek2\PatiDestek_Sunum.pptx"
if (Test-Path $outPath) { Remove-Item $outPath -Force }

# Global shape ID sayaci (her slayt icin sifirlanir)
$global:shapeId = 2

function Reset-ShapeId { $global:shapeId = 2 }
function Next-Id { $id = $global:shapeId; $global:shapeId++; return $id }

# Slayt boyutu: 25.4cm x 14.29cm (16:9), 1cm = 360000 EMU
$CX = 9144000
$CY = 5143500

# Renkler
$DARK    = "1A1A2E"
$CARD    = "16213E"
$CARD2   = "0D1526"
$NAVY    = "1A2744"
$ORANGE  = "FF6B35"
$TEAL    = "4ECDC4"
$GREEN   = "2ECC71"
$RED     = "E74C3C"
$YELLOW  = "F39C12"
$PURPLE  = "9B59B6"
$WHITE   = "FFFFFF"
$GRAY    = "AAAACC"
$LGRAY   = "CCCCDD"
$PINK    = "FF69B4"

# ---- Yardimci: Dikdortgen (dolgu, kenarsiz) ----
function R($x,$y,$cx,$cy,$fill) {
    $id = Next-Id
    return @"
<p:sp><p:nvSpPr><p:cNvPr id="$id" name="r$id"/><p:cNvSpPr><a:spLocks noGrp="1"/></p:cNvSpPr><p:nvPr/></p:nvSpPr>
<p:spPr><a:xfrm><a:off x="$x" y="$y"/><a:ext cx="$cx" cy="$cy"/></a:xfrm>
<a:prstGeom prst="rect"><a:avLst/></a:prstGeom>
<a:solidFill><a:srgbClr val="$fill"/></a:solidFill><a:ln><a:noFill/></a:ln></p:spPr>
<p:txBody><a:bodyPr/><a:lstStyle/><a:p/></p:txBody></p:sp>
"@
}

# ---- Yardimci: Yuvarlak kose dikdortgen (dolgu + kenar) ----
function RR($x,$y,$cx,$cy,$fill,$border) {
    $id = Next-Id
    return @"
<p:sp><p:nvSpPr><p:cNvPr id="$id" name="rr$id"/><p:cNvSpPr><a:spLocks noGrp="1"/></p:cNvSpPr><p:nvPr/></p:nvSpPr>
<p:spPr><a:xfrm><a:off x="$x" y="$y"/><a:ext cx="$cx" cy="$cy"/></a:xfrm>
<a:prstGeom prst="roundRect"><a:avLst><a:gd name="adj" fmla="val 8000"/></a:avLst></a:prstGeom>
<a:solidFill><a:srgbClr val="$fill"/></a:solidFill>
<a:ln w="20000"><a:solidFill><a:srgbClr val="$border"/></a:solidFill></a:ln></p:spPr>
<p:txBody><a:bodyPr/><a:lstStyle/><a:p/></p:txBody></p:sp>
"@
}

# ---- Yardimci: Metin kutusu (tek satir) ----
function T($x,$y,$cx,$cy,$text,$sz,$bold,$color,$align="l") {
    $id = Next-Id
    $b = if($bold){"1"}else{"0"}
    # XML icin ozel karakterleri escape et
    $text = $text -replace '&','&amp;' -replace '<','&lt;' -replace '>','&gt;' -replace '"','&quot;'
    return @"
<p:sp><p:nvSpPr><p:cNvPr id="$id" name="t$id"/><p:cNvSpPr><a:spLocks noGrp="1"/></p:cNvSpPr><p:nvPr/></p:nvSpPr>
<p:spPr><a:xfrm><a:off x="$x" y="$y"/><a:ext cx="$cx" cy="$cy"/></a:xfrm>
<a:prstGeom prst="rect"><a:avLst/></a:prstGeom><a:noFill/></p:spPr>
<p:txBody><a:bodyPr wrap="square" lIns="45720" rIns="45720" tIns="22860" bIns="22860" autofit="spAutoFit"/>
<a:lstStyle/><a:p><a:pPr algn="$align"/><a:r>
<a:rPr lang="tr-TR" sz="$sz" b="$b" dirty="0">
<a:solidFill><a:srgbClr val="$color"/></a:solidFill>
<a:latin typeface="Calibri"/></a:rPr>
<a:t>$text</a:t></a:r></a:p></p:txBody></p:sp>
"@
}

# ---- Yardimci: Cok satirli metin ----
function ML($x,$y,$cx,$cy,$lines,$sz,$bold,$color,$align="l") {
    $id = Next-Id
    $b = if($bold){"1"}else{"0"}
    $paras = ""
    foreach ($line in $lines) {
        $escaped = $line -replace '&','&amp;' -replace '<','&lt;' -replace '>','&gt;' -replace '"','&quot;'
        $paras += @"
<a:p><a:pPr algn="$align" spc="-100"/><a:r>
<a:rPr lang="tr-TR" sz="$sz" b="$b" dirty="0">
<a:solidFill><a:srgbClr val="$color"/></a:solidFill>
<a:latin typeface="Calibri"/></a:rPr>
<a:t>$escaped</a:t></a:r></a:p>
"@
    }
    return @"
<p:sp><p:nvSpPr><p:cNvPr id="$id" name="ml$id"/><p:cNvSpPr><a:spLocks noGrp="1"/></p:cNvSpPr><p:nvPr/></p:nvSpPr>
<p:spPr><a:xfrm><a:off x="$x" y="$y"/><a:ext cx="$cx" cy="$cy"/></a:xfrm>
<a:prstGeom prst="rect"><a:avLst/></a:prstGeom><a:noFill/></p:spPr>
<p:txBody><a:bodyPr wrap="square" lIns="45720" rIns="45720" tIns="22860" bIns="22860"/>
<a:lstStyle/>$paras</p:txBody></p:sp>
"@
}

# ---- Slayt XML sarmalayici ----
function Slide($body) {
    return @"
<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<p:sld xmlns:a="http://schemas.openxmlformats.org/drawingml/2006/main"
       xmlns:p="http://schemas.openxmlformats.org/presentationml/2006/main"
       xmlns:r="http://schemas.openxmlformats.org/officeDocument/2006/relationships">
<p:cSld><p:spTree>
<p:nvGrpSpPr><p:cNvPr id="1" name=""/><p:cNvGrpSpPr/><p:nvPr/></p:nvGrpSpPr>
<p:grpSpPr><a:xfrm><a:off x="0" y="0"/><a:ext cx="$CX" cy="$CY"/>
<a:chOff x="0" y="0"/><a:chExt cx="$CX" cy="$CY"/></a:xfrm></p:grpSpPr>
$body
</p:spTree></p:cSld>
</p:sld>
"@
}

# ===========================================================
# SLIDE 1: KAPAK
# ===========================================================
Reset-ShapeId
$b = ""
$b += R 0 0 $CX $CY $DARK
$b += R 0 0 480000 $CY $ORANGE
$b += R 7800000 0 1344000 $CY "11112A"

# Baslik
$b += T 650000 420000 8000000 1000000 "PatiDestek" 8800 $true $WHITE "l"
$b += T 650000 1380000 8000000 420000 "Sokak Hayvanları İçin Dijital Destek Platformu" 2800 $false $TEAL "l"

# Ayraç çizgisi
$b += R 650000 1900000 3200000 60000 $ORANGE

# Ozellikler listesi
$b += ML 650000 2050000 4500000 2000000 @(
    "  QR Kupe & Tasma ile Dijital Saglik Takibi",
    "  Interaktif Leaflet.js Harita & Canli Konum",
    "  Acil Yardim Bildirim Sistemi",
    "  Sahiplendirme & Mutlu Sonlar Platformu",
    "  Vatandas Gozlem & Gonullu Koordinasyonu"
) 1600 $false $LGRAY "l"

# Sag bilgi karti
$b += RR 5100000 1000000 3700000 3200000 "16213E" $TEAL
$b += T 5300000 1150000 3300000 500000 "PROJE" 1200 $false $TEAL "c"
$b += T 5300000 1500000 3300000 500000 "PatiDestek" 2800 $true $WHITE "c"
$b += T 5300000 1980000 3300000 400000 "Basvuru: Isparta" 1200 $false $GRAY "c"
$b += T 5300000 2250000 3300000 400000 "Yil: 2026" 1200 $false $GRAY "c"
$b += T 5300000 2600000 3300000 400000 "Teknoloji: HTML5 / CSS3 / JS" 1200 $false $GRAY "c"
$b += T 5300000 2900000 3300000 400000 "Harita: Leaflet.js" 1200 $false $GRAY "c"
$b += T 5300000 3200000 3300000 400000 "QR: qrcode.js" 1200 $false $GRAY "c"

# Alt serit
$b += R 0 ($CY-250000) $CX 250000 "0D0D1A"
$b += T 650000 ($CY-220000) 5000000 190000 "Sosyal Sorumluluk Projesi  |  2026" 1200 $false "666688" "l"
$b += T 6000000 ($CY-220000) 2900000 190000 "patidestek.local" 1200 $false $ORANGE "r"

$slides = @((Slide $b))

# ===========================================================
# SLIDE 2: PROBLEM & COZUM
# ===========================================================
Reset-ShapeId
$b = ""
$b += R 0 0 $CX $CY $DARK
$b += R 0 0 $CX 650000 $NAVY
$b += T 280000 160000 8600000 380000 "Problem ve Cozum Yaklasimi" 2800 $true $WHITE "l"
$b += R 0 630000 $CX 60000 $ORANGE

# Problem Kutusu (Sol)
$b += RR 180000 800000 4100000 4100000 $CARD $RED
$b += R 180000 800000 4100000 320000 $RED
$b += T 300000 840000 3900000 260000 "MEVCUT PROBLEM" 1600 $true $WHITE "l"
$b += ML 300000 1200000 3800000 3500000 @(
    "Sokak hayvanlarinin sistematik",
    "kaydi ve takibi yapilmiyor.",
    "",
    "Asi ve kisirlaştirma bilgileri",
    "dagitik, ulasimi imkansiz.",
    "",
    "Acil durumlarda koordinasyon",
    "ve iletisim eksikligi yasaniyor.",
    "",
    "Vatandas yardim etmek istiyor",
    "ama nereye basvuracagini",
    "bilemiyor.",
    "",
    "Hayvan kayiplari takip",
    "edilemiyor, kayip aninda",
    "haber verilemez."
) 1400 $false $LGRAY "l"

# Cozum Kutusu (Sag)
$b += RR 4500000 800000 4450000 4100000 $CARD $GREEN
$b += R 4500000 800000 4450000 320000 $GREEN
$b += T 4650000 840000 4100000 260000 "PATIDESTEK COZUMU" 1600 $true $WHITE "l"
$b += ML 4650000 1200000 4100000 3500000 @(
    "QR kodlu dijital kupe/tasma ile",
    "her hayvanin kimligi ve saglik",
    "karnesi ceplerinizde.",
    "",
    "Leaflet.js tabanli interaktif",
    "harita ile canli konum takibi.",
    "",
    "Tek tikla acil yardim bildirimi",
    "ve gonullu koordinasyonu.",
    "",
    "Vatandas anlik gozlem ekleyerek",
    "sistemi besliyor, gonullular",
    "hemen harekete geciyor.",
    "",
    "QR taramasi ile kayip hayvanin",
    "bilgilerine saniyeler icinde",
    "ulasilabiliyor."
) 1400 $false $LGRAY "l"

$slides += (Slide $b)

# ===========================================================
# SLIDE 3: SISTEM ISLEYISI
# ===========================================================
Reset-ShapeId
$b = ""
$b += R 0 0 $CX $CY $DARK
$b += R 0 0 $CX 650000 $NAVY
$b += T 280000 160000 8600000 380000 "Sistemin Isleyisi - 5 Adim" 2800 $true $WHITE "l"
$b += R 0 630000 $CX 60000 $TEAL

$stepW = 1680000
$stepH = 3700000
$stepY = 850000
$stepCols  = @($ORANGE,$TEAL,$GREEN,$YELLOW,$PURPLE)
$stepIcons = @("QR KUPE","KAYIT","HARITA","ACIL","YUVA")
$stepTitles = @("1. QR Kupe Tak","2. Sisteme Kaydet","3. Haritada Goster","4. Acil Bildir","5. Yuva Bul")
$stepDescs = @(
    @("Hayvana benzersiz","TR-PATI kodlu","QR kupe veya tasma","takilir.","","Kameral okutunca","saglik karnesi acilir."),
    @("Asi, kisirlaştirma,","saglik bilgileri","forma girilir.","","Fotograf yuklenir,","konum eklenir.","LocalStorage'a kaydedilir."),
    @("Kayitli hayvanlar","Leaflet haritasinda","pin olarak belirir.","","Vatandas yakinindaki","hayvanlari gorerek","gozlem ekleyebilir."),
    @("Yarali veya kayip","hayvan goruldugunde","tek tikla bildirim","olusturulur.","","Aktif bildirimler","listede gosterilir."),
    @("Yuva arayan","hayvanlar ayri","listede gorunur.","","Sahiplendirme","talepleri platforma","iletilir.")
)

for ($i = 0; $i -lt 5; $i++) {
    $sx = 160000 + $i * ($stepW + 90000)
    $sc = $stepCols[$i]
    $b += RR $sx $stepY $stepW $stepH $CARD $sc
    $b += R $sx $stepY $stepW 300000 $sc
    $b += T ($sx+80000) ($stepY+40000) ($stepW-160000) 230000 $stepIcons[$i] 1200 $true $WHITE "c"
    $b += T ($sx+80000) ($stepY+340000) ($stepW-160000) 320000 $stepTitles[$i] 1400 $true $sc "c"
    $b += ML ($sx+100000) ($stepY+700000) ($stepW-200000) ($stepH-750000) $stepDescs[$i] 1200 $false $LGRAY "l"
}

$slides += (Slide $b)

# ===========================================================
# SLIDE 4: ANA SAYFA ARAYUZU
# ===========================================================
Reset-ShapeId
$b = ""
$b += R 0 0 $CX $CY $DARK
$b += R 0 0 $CX 650000 $NAVY
$b += T 280000 160000 7000000 380000 "Arayuz #1 - Ana Sayfa ve Istatistikler" 2800 $true $WHITE "l"
$b += T 7200000 160000 1760000 380000 "Ana Sayfa" 1400 $false $TEAL "r"
$b += R 0 630000 $CX 60000 $ORANGE

# --- Mock Navbar ---
$b += R 150000 790000 8850000 320000 $NAVY
$b += T 280000 850000 1500000 200000 "PatiDestek" 1400 $true $ORANGE "l"
$b += ML 1900000 850000 4800000 200000 @("Ana Sayfa   Pati Haritasi   Hayvanlarimiz   Hayvan Ekle   Acil Yardim") 900 $false $GRAY "l"
$b += T 7700000 850000 1200000 200000 "Acil Hatlar" 1000 $false $TEAL "r"

# --- Hero (Sol) ---
$b += R 150000 1180000 4600000 2050000 $CARD
$b += T 280000 1240000 2200000 240000 "DIJITAL QR KUPE SISTEMI" 900 $false $TEAL "l"
$b += T 280000 1510000 4300000 540000 "Onlarin Dunyasini" 2600 $true $WHITE "l"
$b += T 280000 2010000 4300000 540000 "Birlikte Guzellestirelim!" 2600 $true $ORANGE "l"
$b += ML 280000 2560000 4300000 350000 @("QR tasma ve kupe ile saglik gecmisi, harita takibi, acil yardim!") 1000 $false $GRAY "l"

# Hero butonlar
$b += R 280000 2990000 1600000 270000 $ORANGE
$b += T 310000 3010000 1540000 230000 "Hayvanlari Gor" 1000 $true $WHITE "c"
$b += RR 1980000 2990000 1300000 270000 $CARD2 $TEAL
$b += T 2010000 3010000 1240000 230000 "Canli Harita" 1000 $false $TEAL "c"
$b += RR 3390000 2990000 1200000 270000 "2A0D0D" $RED
$b += T 3420000 3010000 1140000 230000 "Yardim Bildir" 1000 $false $RED "c"

# --- Hero Kart (Sag) ---
$b += RR 4950000 1180000 3200000 2050000 "1E3050" $TEAL
$b += T 5050000 1430000 3000000 600000 "QR Kupe ile Guvende!" 2000 $true $WHITE "c"
$b += ML 5050000 2050000 3000000 900000 @("Tasma QR kodunu tara,","saglik gecmisini gor","ve aninda gozlem ekle.") 1100 $false $GRAY "c"

# --- Istatistik Kartlari ---
$statC = @($ORANGE,$RED,$PURPLE,$TEAL,$GREEN)
$statI = @("PATI","YARDIM","KEDI","KOPEK","YUVA")
$statV = @("47","12","28","19","8")
$statL = @("Kayitli Dost","Yardim Bildir.","Kedi","Kopek","Yuva Arayan")
for ($i = 0; $i -lt 5; $i++) {
    $sx = 150000 + $i * 1770000
    $b += RR $sx 3370000 1650000 1550000 $CARD $statC[$i]
    $b += T ($sx+100000) 3450000 1450000 400000 $statI[$i] 1000 $true $statC[$i] "c"
    $b += T ($sx+100000) 3830000 1450000 500000 $statV[$i] 2800 $true $WHITE "c"
    $b += T ($sx+100000) 4320000 1450000 300000 $statL[$i] 900 $false $GRAY "c"
}

$slides += (Slide $b)

# ===========================================================
# SLIDE 5: PATI HARITASI
# ===========================================================
Reset-ShapeId
$b = ""
$b += R 0 0 $CX $CY $DARK
$b += R 0 0 $CX 650000 $NAVY
$b += T 280000 160000 7000000 380000 "Arayuz #2 - Interaktif Pati Haritasi" 2800 $true $WHITE "l"
$b += T 7200000 160000 1760000 380000 "Pati Haritasi" 1400 $false $TEAL "r"
$b += R 0 630000 $CX 60000 $TEAL

# Harita alan arkaplan
$b += R 150000 790000 8850000 4160000 "1E2F3A"

# Izgara cizgileri (yatay)
for ($gi = 1; $gi -le 5; $gi++) {
    $gy = 790000 + $gi * 700000
    $b += R 150000 $gy 8850000 15000 "253545"
}
# Izgara cizgileri (dikey)
for ($gi = 1; $gi -le 8; $gi++) {
    $gx = 150000 + $gi * 1100000
    $b += R $gx 790000 15000 4160000 "253545"
}

# Filtre barı
$b += R 150000 790000 8850000 290000 "111E2A"
$b += R 180000 810000 900000 250000 $ORANGE
$b += T 200000 825000 860000 220000 "Tumunu Goster" 900 $true $WHITE "c"
$b += RR 1130000 810000 1250000 250000 "1A2A3A" $TEAL
$b += T 1150000 825000 1210000 220000 "Hayvan Kayitlari" 900 $false $TEAL "c"
$b += RR 2440000 810000 1250000 250000 "2A1A1A" $RED
$b += T 2460000 825000 1210000 220000 "Acil Bildirimler" 900 $false $RED "c"
$b += RR 7700000 810000 700000 250000 "1A2A3A" $TEAL
$b += T 7720000 825000 660000 220000 "Sokak" 900 $true $TEAL "c"
$b += RR 8450000 810000 500000 250000 "1A1A2A" "555577"
$b += T 8470000 825000 460000 220000 "Uydu" 900 $false "555577" "c"

# Harita pinleri
$pins = @(
    @{x=950000; y=1900000; c=$GREEN;  ad="Pamuk (Kedi)"}
    @{x=2500000;y=2300000; c=$ORANGE; ad="Bobi (Kopek)"}
    @{x=4200000;y=1700000; c=$RED;    ad="Tekir (Acil!)"}
    @{x=6000000;y=2600000; c=$YELLOW; ad="Karabas (Kayip)"}
    @{x=3500000;y=3200000; c=$TEAL;   ad="Minnoş (Kedi)"}
    @{x=7300000;y=2000000; c=$GREEN;  ad="Comar (Kopek)"}
    @{x=1600000;y=3400000; c=$RED;    ad="ACIL BILDIRIM"}
)
foreach ($p in $pins) {
    # Pin kare (sade dikdortgen, kucuk)
    $b += R ($p.x - 100000) ($p.y - 350000) 200000 350000 $p.c
    $b += R ($p.x - 150000) ($p.y - 420000) 300000 100000 $p.c
    $b += T ($p.x - 400000) ($p.y - 650000) 1000000 240000 $p.ad 850 $false $WHITE "c"
}

# Popup bilgi karti (sag taraf)
$b += RR 6400000 1700000 2450000 2250000 $CARD $TEAL
$b += R 6400000 1700000 2450000 300000 $TEAL
$b += T 6530000 1740000 2200000 240000 "Pamuk - Profil" 1400 $true $WHITE "l"
$b += T 6530000 2080000 2200000 220000 "Tur: Kedi  |  Disi" 1100 $false $GRAY "l"
$b += T 6530000 2290000 2200000 220000 "Asi: Tam" 1100 $false $GREEN "l"
$b += T 6530000 2500000 2200000 220000 "Kisirlaştirma: Evet" 1100 $false $GREEN "l"
$b += T 6530000 2710000 2200000 220000 "Konum: Isparta Merkez" 1100 $false $TEAL "l"
$b += R 6530000 2980000 2100000 260000 $ORANGE
$b += T 6560000 3000000 2060000 220000 "Profili Goruntule" 1000 $true $WHITE "c"

# Canli konum butonu
$b += RR 3300000 4650000 2450000 260000 "1A2A3A" $TEAL
$b += T 3360000 4668000 2330000 224000 "Canli Konumuma Odaklan" 1000 $false $TEAL "c"

$slides += (Slide $b)

# ===========================================================
# SLIDE 6: HAYVAN KAYIT FORMU
# ===========================================================
Reset-ShapeId
$b = ""
$b += R 0 0 $CX $CY $DARK
$b += R 0 0 $CX 650000 $NAVY
$b += T 280000 160000 7000000 380000 "Arayuz #3 - Hayvan Kayit ve QR Kupe Formu" 2800 $true $WHITE "l"
$b += T 7200000 160000 1760000 380000 "Kayit Formu" 1400 $false $ORANGE "r"
$b += R 0 630000 $CX 60000 $ORANGE

# Form karti (sol+orta)
$b += RR 150000 790000 5500000 4210000 $CARD "2A3A5A"
$b += T 300000 860000 5000000 300000 "Yeni Hayvan ve Dijital Kupe Kaydi Olustur" 1600 $true $WHITE "l"

# Form alanlari (2 sutun)
$fields = @(
    @{l="Hayvanin Adi";     v="Pamuk";                  x=250000;  y=1230000}
    @{l="Hayvan Turu";      v="Kedi";                   x=2950000; y=1230000}
    @{l="Kupe / Tasma No";  v="TR-PATI-32-0047  [Uret]";x=250000;  y=1900000}
    @{l="Renk ve Ozellik";  v="Beyaz, sol kulagi kesik"; x=2950000; y=1900000}
    @{l="Kisirlaştirma";    v="Evet (Kisirlaştirildi)"; x=250000;  y=2570000}
    @{l="Asi Durumu";       v="Asilari Tam (Kuduz/Karma)";x=2950000;y=2570000}
    @{l="Saglik Durumu";    v="Saglikli ve Neseli";     x=250000;  y=3240000}
    @{l="Platform Durumu";  v="Sokak Sakini (Besleniyor)";x=2950000;y=3240000}
)
foreach ($f in $fields) {
    $b += T ($f.x+30000) ($f.y-200000) 2500000 200000 $f.l 950 $false $GRAY "l"
    $b += R $f.x $f.y 2500000 220000 $CARD2
    $b += T ($f.x+60000) ($f.y+15000) 2380000 190000 $f.v 1050 $true $WHITE "l"
}

# Konum satiri
$b += T 250000 3880000 5000000 200000 "Bulundugu Konum / Mahalle" 950 $false $GRAY "l"
$b += R 250000 4080000 3800000 220000 $CARD2
$b += T 310000 4095000 3680000 190000 "Isparta Merkez, Ataturk Caddesi yakini" 1050 $true $WHITE "l"
$b += R 4150000 4075000 1300000 240000 $TEAL
$b += T 4180000 4093000 1240000 206000 "Konumumu Al" 1000 $true $WHITE "c"

# Kaydet butonu
$b += R 250000 4440000 5250000 310000 $ORANGE
$b += T 300000 4470000 5150000 250000 "Dostumuzu ve QR Kupesini Kaydet" 1600 $true $WHITE "c"

# Sag: Fotograf alani
$b += RR 5900000 790000 3100000 2100000 $CARD "2A3A5A"
$b += T 6050000 870000 2800000 280000 "Fotograf Yukle" 1400 $true $WHITE "l"
$b += R 5950000 1180000 3100000 1600000 $CARD2
$b += T 5950000 1680000 3100000 600000 "(Fotograf Alani)" 1800 $false "333355" "c"
$b += T 5950000 2300000 3100000 250000 "Tiklayarak sec veya surukle" 950 $false "555577" "c"
$b += T 5950000 2530000 3100000 220000 "Maks. 5 MB - Optimize edilir" 900 $false "444466" "c"

# Sag: Aciklama kutusu
$b += RR 5900000 3030000 3100000 1370000 $CARD "2A3A5A"
$b += T 6050000 3100000 2800000 280000 "Ekstra Aciklama / Hikayesi" 1400 $true $WHITE "l"
$b += R 5950000 3400000 3100000 870000 $CARD2
$b += ML 6010000 3430000 3000000 820000 @("Asi gecmisi, huyu, beslenme","durumu veya ozel bir not...") 950 $false "555577" "l"

$slides += (Slide $b)

# ===========================================================
# SLIDE 7: QR KUPE DIJITAL KIMLIK
# ===========================================================
Reset-ShapeId
$b = ""
$b += R 0 0 $CX $CY $DARK
$b += R 0 0 $CX 650000 $NAVY
$b += T 280000 160000 7000000 380000 "Arayuz #4 - QR Kupe ve Dijital Saglik Karnesi" 2800 $true $WHITE "l"
$b += T 7200000 160000 1760000 380000 "QR Kimlik" 1400 $false $TEAL "r"
$b += R 0 630000 $CX 60000 $TEAL

# Sol: Tasma etiketi karti
$b += RR 150000 790000 4100000 4000000 "1E2A40" $ORANGE
$b += R 150000 790000 4100000 350000 $ORANGE
$b += T 280000 835000 2600000 270000 "PATIDESTEK KORUMASINDA" 1400 $true $WHITE "l"
$b += T 3500000 835000 650000 270000 "KEDI" 1400 $true "FFEECC" "r"

# QR kod simulasyonu (beyaz kare + siyah hücreler)
$b += R 300000 1250000 1600000 1600000 $WHITE
# QR koyu hücreler (5x5 grid simule)
$qCells = @(
    @{r=0;c=0},@{r=0;c=1},@{r=0;c=2},@{r=0;c=4},
    @{r=1;c=0},@{r=1;c=2},@{r=1;c=3},
    @{r=2;c=0},@{r=2;c=1},@{r=2;c=4},
    @{r=3;c=1},@{r=3;c=3},@{r=3;c=4},
    @{r=4;c=0},@{r=4;c=2},@{r=4;c=3},@{r=4;c=4}
)
foreach ($qc in $qCells) {
    $qx = 350000 + $qc.c * 290000
    $qy = 1300000 + $qc.r * 290000
    $b += R $qx $qy 260000 260000 $DARK
}
$b += T 300000 2920000 1600000 220000 "KAMERAYLA TARA" 1000 $true $DARK "c"

# Hayvan foto alani (sag ust)
$b += R 2050000 1250000 2000000 1600000 "2A3F50"
$b += T 2050000 1750000 2000000 600000 "(Hayvan Fotografi)" 1200 $false "444466" "c"

# Bilgi alani
$b += T 350000 2970000 3700000 400000 "Pamuk" 2800 $true $WHITE "c"
$b += R 400000 3380000 3400000 50000 $ORANGE
$b += T 400000 3460000 1500000 220000 "KUPE/CIP NO:" 1000 $false $GRAY "l"
$b += T 1950000 3460000 1800000 220000 "TR-PATI-32-0047" 1200 $true $TEAL "l"
$b += ML 400000 3730000 3600000 450000 @("Bu hayvan PatiDestek sistemine kayitlidir.","Asi ve saglik gecmisini gormek icin QR kodu okutunuz.") 950 $false $GRAY "l"

# Aksiyon butonlari
$b += R 350000 4290000 1700000 270000 $ORANGE
$b += T 380000 4310000 1640000 230000 "Tasma Etiketini Yazdir" 950 $true $WHITE "c"
$b += RR 2200000 4290000 1850000 270000 "1E3050" $TEAL
$b += T 2240000 4310000 1770000 230000 "Dijital Profili Ac" 950 $false $TEAL "c"

# Sag: Dijital saglik karnesi
$b += RR 4500000 790000 4450000 4000000 $CARD "2A3A5A"
$b += T 4660000 870000 4100000 300000 "Dijital Saglik Karnesi" 1800 $true $WHITE "l"

# Saglik bilgi satirlari
$karneItems = @(
    @{l="Kisirlaştirma"; v="Evet - Kisirlaştirildi";    c=$GREEN}
    @{l="Asi Durumu";    v="Asilari Tam (Kuduz/Karma)"; c=$GREEN}
    @{l="Saglik";        v="Saglikli ve Neseli";         c=$GREEN}
    @{l="Konum";         v="Isparta Merkez";             c=$TEAL}
    @{l="Durum";         v="Sokak Sakini";               c=$TEAL}
    @{l="Son Guncelleme";v="30 Kasim 2026";              c=$GRAY}
)
for ($i = 0; $i -lt $karneItems.Count; $i++) {
    $ky = 1250000 + $i * 490000
    $b += R 4600000 $ky 4200000 460000 $CARD2
    $b += T 4660000 ($ky+30000) 2000000 190000 $karneItems[$i].l 1000 $false $GRAY "l"
    $b += T 4660000 ($ky+220000) 4100000 210000 $karneItems[$i].v 1200 $true $karneItems[$i].c "l"
}

# Vatandas aksiyonlari
$b += RR 4600000 4150000 1900000 280000 "2A0D0D" $RED
$b += T 4650000 4175000 1800000 230000 "Kayip / Tehlikede Bildir" 950 $false $RED "c"
$b += RR 6600000 4150000 1750000 280000 "1A2A3A" $TEAL
$b += T 6650000 4175000 1650000 230000 "Gozlem Ekle" 950 $false $TEAL "c"

$slides += (Slide $b)

# ===========================================================
# SLIDE 8: ACIL YARDIM
# ===========================================================
Reset-ShapeId
$b = ""
$b += R 0 0 $CX $CY $DARK
$b += R 0 0 $CX 650000 $NAVY
$b += T 280000 160000 7000000 380000 "Arayuz #5 - Acil Yardim Bildirimi" 2800 $true $WHITE "l"
$b += T 7200000 160000 1760000 380000 "Acil Yardim" 1400 $false $RED "r"
$b += R 0 630000 $CX 60000 $RED

# Sol: Bildirim formu
$b += RR 150000 790000 4300000 4210000 $CARD $RED
$b += R 150000 790000 4300000 320000 $RED
$b += T 300000 830000 3900000 260000 "Yeni Bildirim Olustur" 1600 $true $WHITE "l"

$yFields = @(
    @{l="Hayvan Turu";     v="Kedi";                      y=1200000}
    @{l="Ihtiyac Turu";    v="Yarali / Acil Mudahale";     y=1870000}
    @{l="Bulundugu Konum"; v="Isparta, Cunur Mahallesi Parki";y=2540000}
)
foreach ($f in $yFields) {
    $b += T 300000 ($f.y-200000) 3900000 200000 $f.l 950 $false $GRAY "l"
    $b += R 300000 $f.y 3900000 220000 $CARD2
    $b += T 360000 ($f.y+15000) 3780000 190000 $f.v 1050 $true $WHITE "l"
}
# Detay metin kutusu
$b += T 300000 3160000 3900000 200000 "Durum Detayi / Aciliyet" 950 $false $GRAY "l"
$b += R 300000 3360000 3900000 480000 $CARD2
$b += ML 360000 3390000 3780000 440000 @("Sag on bacaginda derin yara mevcut,","yerde yatiyor, hareket edemiyor.","Acil mudahale gerekiyor!") 1000 $false $LGRAY "l"
$b += R 300000 3990000 3900000 310000 $RED
$b += T 350000 4020000 3800000 250000 "Bildirimi Yayinla" 1600 $true $WHITE "c"

# Sag: Acil rehber
$b += RR 4650000 790000 4300000 1750000 "1E0D0D" $RED
$b += T 4810000 860000 3980000 300000 "Acil Durum Iletisim Rehberi" 1600 $true $RED "l"
$agilNos = @(
    @{no="112 HAYDI";      desc="Hayvan Durum Izleme (Emniyet)"}
    @{no="153 Beyaz Masa"; desc="Belediye Hayvan Barinagi"}
    @{no="Nobetci Vet.";   desc="Isparta / Yerel 7/24 Klinikler"}
)
for ($i = 0; $i -lt $agilNos.Count; $i++) {
    $ay = 1240000 + $i * 450000
    $b += R 4700000 $ay 150000 350000 $RED
    $b += T 4900000 ($ay+30000) 2200000 200000 $agilNos[$i].no 1300 $true $WHITE "l"
    $b += T 4900000 ($ay+230000) 2200000 190000 $agilNos[$i].desc 950 $false $GRAY "l"
    $b += R 7700000 ($ay+30000) 1050000 280000 $GREEN
    $b += T 7730000 ($ay+55000) 990000 230000 "Ara" 1100 $true $WHITE "c"
}

# Aktif bildirimler
$b += T 4650000 2650000 4300000 280000 "Aktif Yardim Bildirimleri" 1600 $true $WHITE "l"
$bildList = @(
    @{tip="Yarali";   hay="Kedi";           konum="Cunur Parki";    sure="2 dk"; c=$RED}
    @{tip="Mama";     hay="Kopek";          konum="Ataturk Cad.";   sure="15 dk";c=$YELLOW}
    @{tip="Yavru";    hay="Kedi Yavrusu";   konum="Isparta Merkez"; sure="1 sa"; c=$PURPLE}
    @{tip="Barinma";  hay="Kopek";          konum="Hukumet Mah.";   sure="3 sa"; c=$TEAL}
)
for ($i = 0; $i -lt $bildList.Count; $i++) {
    $by = 3030000 + $i * 450000
    $b += RR 4650000 $by 4300000 400000 "1A2030" $bildList[$i].c
    $b += R 4650000 $by 180000 400000 $bildList[$i].c
    $b += T 4900000 ($by+40000) 2500000 200000 "$($bildList[$i].tip) - $($bildList[$i].hay)" 1100 $true $WHITE "l"
    $b += T 4900000 ($by+240000) 2500000 190000 "Konum: $($bildList[$i].konum)" 950 $false $GRAY "l"
    $b += T 7900000 ($by+100000) 900000 200000 $bildList[$i].sure 1000 $false "888899" "r"
}

$slides += (Slide $b)

# ===========================================================
# SLIDE 9: MUTLU SONLAR
# ===========================================================
Reset-ShapeId
$b = ""
$b += R 0 0 $CX $CY $DARK
$b += R 0 0 $CX 650000 $NAVY
$b += T 280000 160000 7000000 380000 "Arayuz #6 - Mutlu Sonlar ve Basari Hikayeleri" 2800 $true $WHITE "l"
$b += T 7200000 160000 1760000 380000 "Mutlu Sonlar" 1400 $false $PINK "r"
$b += R 0 630000 $CX 60000 $PINK

# Alt aciklama (ust)
$b += T 280000 760000 8600000 280000 "Sizlerin destekiyle hayata tutunan ve sicak yuvalarina kavusan dostlarimiz." 1300 $false $GRAY "c"

$hikayeler = @(
    @{emoji="(Kopek Resmi)"; name="Şanslı'nın Yeni Hayati"; tag="Yuva Buldu"; tagC=$GREEN; tarih="Şubat 2026";
      lines=@("Ayagi kirik halde yol","kenarinda bulunan Şanşli,","platformumuzdaki bildirim","sayesinde 1 saatte kliniğe","ulastirildi.","Şimdi sevgi dolu bir ailesi var!")}
    @{emoji="(Kedi Resmi)"; name="Pamuk Artik Koşabiliyor"; tag="Tamamen Iyilesti"; tagC=$TEAL; tarih="Ocak 2026";
      lines=@("Goz enfeksiyonu sebebiyle","gorme yetisini kaybetmek","uzere olan kucuk Pamuk,","gonullu veterinerlerimizin","tedavisiyle sagligina kavustu.")}
    @{emoji="(Kopek Resmi)"; name="Bobi'nin Bahceli Yuvasi"; tag="Sahiplenildi"; tagC=$PINK; tarih="Mart 2026";
      lines=@("Kis sogugunda ac ve yalniz","kalan Bobi, PatiDestek","uzerinden goruldu ve ertesi","gun sicak yuvasina kavustu.","Artik her gun kuyruk sallıyor.")}
)
for ($i = 0; $i -lt $hikayeler.Count; $i++) {
    $hx = 160000 + $i * 2960000
    $h = $hikayeler[$i]
    $b += RR $hx 1070000 2800000 3900000 $CARD "2A3A5A"

    # Resim alani
    $b += R $hx 1070000 2800000 1600000 "2A3F50"
    $b += T $hx 1500000 2800000 500000 $h.emoji 1300 $false "444466" "c"

    # Etiket
    $b += R ($hx+100000) 2730000 1500000 240000 $h.tagC
    $b += T ($hx+130000) 2750000 1440000 200000 $h.tag 1000 $true $WHITE "c"

    # Baslik
    $b += T ($hx+80000) 3030000 2600000 350000 $h.name 1500 $true $WHITE "l"

    # Metin
    $b += ML ($hx+80000) 3400000 2620000 1200000 $h.lines 1100 $false $LGRAY "l"

    # Tarih
    $b += T ($hx+80000) 4620000 2600000 220000 "Tarih: $($h.tarih)" 1000 $false "666688" "l"
}

# Alt bilgi seridi
$b += R 0 ($CY-250000) $CX 250000 "0D0D1A"
$b += T 280000 ($CY-230000) 8600000 210000 "Bu basari hikayeleri, PatiDestek platformu uzerinden gerceklestirilen bildirimler ve gonullu koordinasyonu sayesinde mumkun olmustur." 1000 $false "666688" "c"

$slides += (Slide $b)

# ===========================================================
# SLIDE 10: MEVCUT DURUM & YOL HARITASI
# ===========================================================
Reset-ShapeId
$b = ""
$b += R 0 0 $CX $CY $DARK
$b += R 0 0 $CX 650000 $NAVY
$b += T 280000 160000 8600000 380000 "Mevcut Durum ve Yol Haritasi" 2800 $true $WHITE "l"
$b += R 0 630000 $CX 60000 $GREEN

# Sol: Tamamlananlar
$b += T 220000 780000 4000000 320000 "Tamamlanan Ozellikler" 1800 $true $GREEN "l"
$doneList = @(
    "Responsive HTML/CSS/JS arayuz (tum ekranlar)",
    "Hayvan kayit formu ve localStorage kaliciligi",
    "QR kod uretimi (qrcode.js kutuphanesi)",
    "Leaflet.js interaktif harita ve GPS destegi",
    "Acil yardim bildirim sistemi",
    "Karanlik / Aydinlik tema gecisi",
    "Disa / Ice aktarma (JSON)",
    "Mobil uyumlu tasarim (responsive)"
)
for ($i = 0; $i -lt $doneList.Count; $i++) {
    $dy = 1180000 + $i * 490000
    $b += R 220000 $dy 300000 380000 $GREEN
    $b += T 580000 ($dy+70000) 3700000 240000 $doneList[$i] 1200 $false $LGRAY "l"
}

# Sag: Plananlar
$b += T 4700000 780000 4200000 320000 "Planlanan Gelistirmeler" 1800 $true $ORANGE "l"
$todoList = @(
    @{f="Gercek veritabani (Firebase/Supabase)";c=$TEAL}
    @{f="Progressive Web App (PWA) donusumu";   c=$TEAL}
    @{f="AI destekli saglik analizi ve tahmin";  c=$ORANGE}
    @{f="E-posta / SMS yardim bildirimi";        c=$YELLOW}
    @{f="Belediye API entegrasyonu";             c=$YELLOW}
    @{f="Kullanici hesaplari ve gonullu sistemi";c=$PURPLE}
    @{f="Fotografli QR okuyucu (mobil)";         c=$PURPLE}
)
for ($i = 0; $i -lt $todoList.Count; $i++) {
    $ty = 1180000 + $i * 530000
    $b += RR 4700000 $ty 4300000 460000 "1A1E2A" $todoList[$i].c
    $b += R 4700000 $ty 180000 460000 $todoList[$i].c
    $b += T 4950000 ($ty+110000) 3950000 240000 $todoList[$i].f 1200 $false $LGRAY "l"
}

# Alt: Teknoloji yigini
$b += R 0 ($CY-350000) $CX 350000 "0D0D1A"
$b += T 280000 ($CY-320000) 8600000 290000 "Teknoloji: HTML5  |  CSS3  |  Vanilla JS (ES6+)  |  Leaflet.js  |  qrcode.js  |  LocalStorage API  |  Font Awesome  |  Google Fonts" 1200 $false $TEAL "c"

$slides += (Slide $b)

# ===========================================================
# PPTX ZIP PAKETI OLUSTUR
# ===========================================================
$ms = New-Object System.IO.MemoryStream
$archive = New-Object System.IO.Compression.ZipArchive($ms, [System.IO.Compression.ZipArchiveMode]::Create, $true)

function Add-Entry($archive, $path, $content) {
    $entry = $archive.CreateEntry($path, [System.IO.Compression.CompressionLevel]::Optimal)
    $stream = $entry.Open()
    $bytes  = [System.Text.Encoding]::UTF8.GetBytes($content)
    $stream.Write($bytes, 0, $bytes.Length)
    $stream.Close()
}

# [Content_Types].xml
$slideOverrides = ""
for ($i = 1; $i -le $slides.Count; $i++) {
    $slideOverrides += "<Override PartName=""/ppt/slides/slide$i.xml"" ContentType=""application/vnd.openxmlformats-officedocument.presentationml.slide+xml""/>`n"
}
Add-Entry $archive "[Content_Types].xml" @"
<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types">
  <Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml"/>
  <Default Extension="xml"  ContentType="application/xml"/>
  <Override PartName="/ppt/presentation.xml" ContentType="application/vnd.openxmlformats-officedocument.presentationml.presentation.main+xml"/>
  <Override PartName="/ppt/theme/theme1.xml" ContentType="application/vnd.openxmlformats-officedocument.theme+xml"/>
  <Override PartName="/ppt/slideMasters/slideMaster1.xml" ContentType="application/vnd.openxmlformats-officedocument.presentationml.slideMaster+xml"/>
  <Override PartName="/ppt/slideLayouts/slideLayout1.xml" ContentType="application/vnd.openxmlformats-officedocument.presentationml.slideLayout+xml"/>
  $slideOverrides
</Types>
"@

# _rels/.rels
Add-Entry $archive "_rels/.rels" @"
<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">
  <Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/officeDocument" Target="ppt/presentation.xml"/>
</Relationships>
"@

# ppt/_rels/presentation.xml.rels
$presRelsContent = ""
for ($i = 1; $i -le $slides.Count; $i++) {
    $presRelsContent += "  <Relationship Id=""rId$i"" Type=""http://schemas.openxmlformats.org/officeDocument/2006/relationships/slide"" Target=""slides/slide$i.xml""/>`n"
}
$masterRId = $slides.Count + 1
$themeRId  = $slides.Count + 2
$presRelsContent += "  <Relationship Id=""rId$masterRId"" Type=""http://schemas.openxmlformats.org/officeDocument/2006/relationships/slideMaster"" Target=""slideMasters/slideMaster1.xml""/>`n"
$presRelsContent += "  <Relationship Id=""rId$themeRId"" Type=""http://schemas.openxmlformats.org/officeDocument/2006/relationships/theme"" Target=""theme/theme1.xml""/>`n"
Add-Entry $archive "ppt/_rels/presentation.xml.rels" @"
<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">
$presRelsContent
</Relationships>
"@

# ppt/presentation.xml
$sldIdListXml = ""
for ($i = 1; $i -le $slides.Count; $i++) {
    $idv = 256 + $i
    $sldIdListXml += "<p:sldId id=""$idv"" r:id=""rId$i""/>"
}
Add-Entry $archive "ppt/presentation.xml" @"
<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<p:presentation xmlns:a="http://schemas.openxmlformats.org/drawingml/2006/main"
                xmlns:p="http://schemas.openxmlformats.org/presentationml/2006/main"
                xmlns:r="http://schemas.openxmlformats.org/officeDocument/2006/relationships">
  <p:sldMasterIdLst>
    <p:sldMasterId id="2147483648" r:id="rId$masterRId"/>
  </p:sldMasterIdLst>
  <p:sldIdLst>$sldIdListXml</p:sldIdLst>
  <p:sldSz cx="$CX" cy="$CY" type="custom"/>
  <p:notesSz cx="6858000" cy="9144000"/>
</p:presentation>
"@

# ppt/theme/theme1.xml
Add-Entry $archive "ppt/theme/theme1.xml" @"
<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<a:theme xmlns:a="http://schemas.openxmlformats.org/drawingml/2006/main" name="PatiDestek">
  <a:themeElements>
    <a:clrScheme name="PatiDestek">
      <a:dk1><a:srgbClr val="1A1A2E"/></a:dk1><a:lt1><a:srgbClr val="FFFFFF"/></a:lt1>
      <a:dk2><a:srgbClr val="16213E"/></a:dk2><a:lt2><a:srgbClr val="F8F9FA"/></a:lt2>
      <a:accent1><a:srgbClr val="FF6B35"/></a:accent1>
      <a:accent2><a:srgbClr val="4ECDC4"/></a:accent2>
      <a:accent3><a:srgbClr val="2ECC71"/></a:accent3>
      <a:accent4><a:srgbClr val="E74C3C"/></a:accent4>
      <a:accent5><a:srgbClr val="F39C12"/></a:accent5>
      <a:accent6><a:srgbClr val="9B59B6"/></a:accent6>
      <a:hlink><a:srgbClr val="4ECDC4"/></a:hlink>
      <a:folHlink><a:srgbClr val="FF6B35"/></a:folHlink>
    </a:clrScheme>
    <a:fontScheme name="PatiDestek">
      <a:majorFont><a:latin typeface="Calibri"/><a:ea typeface=""/><a:cs typeface=""/></a:majorFont>
      <a:minorFont><a:latin typeface="Calibri"/><a:ea typeface=""/><a:cs typeface=""/></a:minorFont>
    </a:fontScheme>
    <a:fmtScheme name="Office">
      <a:fillStyleLst>
        <a:solidFill><a:schemeClr val="phClr"/></a:solidFill>
        <a:solidFill><a:schemeClr val="phClr"/></a:solidFill>
        <a:solidFill><a:schemeClr val="phClr"/></a:solidFill>
      </a:fillStyleLst>
      <a:lnStyleLst>
        <a:ln w="6350"><a:solidFill><a:schemeClr val="phClr"/></a:solidFill></a:ln>
        <a:ln w="12700"><a:solidFill><a:schemeClr val="phClr"/></a:solidFill></a:ln>
        <a:ln w="19050"><a:solidFill><a:schemeClr val="phClr"/></a:solidFill></a:ln>
      </a:lnStyleLst>
      <a:effectStyleLst>
        <a:effectStyle><a:effectLst/></a:effectStyle>
        <a:effectStyle><a:effectLst/></a:effectStyle>
        <a:effectStyle><a:effectLst/></a:effectStyle>
      </a:effectStyleLst>
      <a:bgFillStyleLst>
        <a:solidFill><a:schemeClr val="phClr"/></a:solidFill>
        <a:solidFill><a:schemeClr val="phClr"/></a:solidFill>
        <a:solidFill><a:schemeClr val="phClr"/></a:solidFill>
      </a:bgFillStyleLst>
    </a:fmtScheme>
  </a:themeElements>
</a:theme>
"@

# slideMaster1.xml
Add-Entry $archive "ppt/slideMasters/slideMaster1.xml" @"
<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<p:sldMaster xmlns:a="http://schemas.openxmlformats.org/drawingml/2006/main"
             xmlns:p="http://schemas.openxmlformats.org/presentationml/2006/main"
             xmlns:r="http://schemas.openxmlformats.org/officeDocument/2006/relationships">
  <p:cSld>
    <p:bg><p:bgRef idx="1001"><a:schemeClr val="bg1"/></p:bgRef></p:bg>
    <p:spTree>
      <p:nvGrpSpPr><p:cNvPr id="1" name=""/><p:cNvGrpSpPr/><p:nvPr/></p:nvGrpSpPr>
      <p:grpSpPr><a:xfrm><a:off x="0" y="0"/><a:ext cx="0" cy="0"/>
      <a:chOff x="0" y="0"/><a:chExt cx="0" cy="0"/></a:xfrm></p:grpSpPr>
    </p:spTree>
  </p:cSld>
  <p:txStyles>
    <p:titleStyle><a:lstStyle/></p:titleStyle>
    <p:bodyStyle><a:lstStyle/></p:bodyStyle>
    <p:otherStyle><a:lstStyle/></p:otherStyle>
  </p:txStyles>
</p:sldMaster>
"@

Add-Entry $archive "ppt/slideMasters/_rels/slideMaster1.xml.rels" @"
<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">
  <Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/slideLayout" Target="../slideLayouts/slideLayout1.xml"/>
  <Relationship Id="rId2" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/theme" Target="../theme/theme1.xml"/>
</Relationships>
"@

# slideLayout1.xml
Add-Entry $archive "ppt/slideLayouts/slideLayout1.xml" @"
<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<p:sldLayout xmlns:a="http://schemas.openxmlformats.org/drawingml/2006/main"
             xmlns:p="http://schemas.openxmlformats.org/presentationml/2006/main"
             xmlns:r="http://schemas.openxmlformats.org/officeDocument/2006/relationships"
             type="blank" preserve="1">
  <p:cSld name="Blank"><p:spTree>
    <p:nvGrpSpPr><p:cNvPr id="1" name=""/><p:cNvGrpSpPr/><p:nvPr/></p:nvGrpSpPr>
    <p:grpSpPr><a:xfrm><a:off x="0" y="0"/><a:ext cx="0" cy="0"/>
    <a:chOff x="0" y="0"/><a:chExt cx="0" cy="0"/></a:xfrm></p:grpSpPr>
  </p:spTree></p:cSld>
</p:sldLayout>
"@

Add-Entry $archive "ppt/slideLayouts/_rels/slideLayout1.xml.rels" @"
<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">
  <Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/slideMaster" Target="../slideMasters/slideMaster1.xml"/>
</Relationships>
"@

# Slide XML'leri + rels
for ($i = 0; $i -lt $slides.Count; $i++) {
    $n = $i + 1
    Add-Entry $archive "ppt/slides/slide$n.xml" $slides[$i]
    Add-Entry $archive "ppt/slides/_rels/slide$n.xml.rels" @"
<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">
  <Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/slideLayout" Target="../slideLayouts/slideLayout1.xml"/>
</Relationships>
"@
}

$archive.Dispose()
$bytes = $ms.ToArray()
$ms.Dispose()

[System.IO.File]::WriteAllBytes($outPath, $bytes)
Write-Host "TAMAMLANDI: $outPath ($([math]::Round($bytes.Length/1024)) KB)"
Write-Host "Toplam slide: $($slides.Count)"
