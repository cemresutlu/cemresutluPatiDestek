# PatiDestek PPTX v3 - R aliasi sorunu duzeltildi, fonksiyon adlari degistirildi
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem

$outPath = "C:\Users\EXCALİBUR\OneDrive\Resimler\Ekler\Desktop\PatiDestek2\PatiDestek_Sunum.pptx"
if (Test-Path $outPath) { Remove-Item $outPath -Force }

$global:SID = 2
function ResetID { $global:SID = 2 }
function NID { $i = $global:SID; $global:SID++; return $i }

$CX = 9144000
$CY = 5143500

$DARK   = "1A1A2E"; $CARD  = "16213E"; $CARD2 = "0D1526"; $NAVY  = "1A2744"
$ORANGE = "FF6B35"; $TEAL  = "4ECDC4"; $GREEN = "2ECC71"; $RED   = "E74C3C"
$YELLOW = "F39C12"; $PURPL = "9B59B6"; $WHITE = "FFFFFF"; $GRAY  = "AAAACC"
$LGRAY  = "CCCCDD"; $PINK  = "FF69B4"

# Dikdortgen (dolgu)
function Rect($x,$y,$cx,$cy,$fill) {
    $id = NID
    return "<p:sp><p:nvSpPr><p:cNvPr id=`"$id`" name=`"s$id`"/><p:cNvSpPr><a:spLocks noGrp=`"1`"/></p:cNvSpPr><p:nvPr/></p:nvSpPr><p:spPr><a:xfrm><a:off x=`"$x`" y=`"$y`"/><a:ext cx=`"$cx`" cy=`"$cy`"/></a:xfrm><a:prstGeom prst=`"rect`"><a:avLst/></a:prstGeom><a:solidFill><a:srgbClr val=`"$fill`"/></a:solidFill><a:ln><a:noFill/></a:ln></p:spPr><p:txBody><a:bodyPr/><a:lstStyle/><a:p/></p:txBody></p:sp>"
}

# Yuvarlak kose (kenarli)
function RRect($x,$y,$cx,$cy,$fill,$border) {
    $id = NID
    return "<p:sp><p:nvSpPr><p:cNvPr id=`"$id`" name=`"rr$id`"/><p:cNvSpPr><a:spLocks noGrp=`"1`"/></p:cNvSpPr><p:nvPr/></p:nvSpPr><p:spPr><a:xfrm><a:off x=`"$x`" y=`"$y`"/><a:ext cx=`"$cx`" cy=`"$cy`"/></a:xfrm><a:prstGeom prst=`"roundRect`"><a:avLst><a:gd name=`"adj`" fmla=`"val 7000`"/></a:avLst></a:prstGeom><a:solidFill><a:srgbClr val=`"$fill`"/></a:solidFill><a:ln w=`"20000`"><a:solidFill><a:srgbClr val=`"$border`"/></a:solidFill></a:ln></p:spPr><p:txBody><a:bodyPr/><a:lstStyle/><a:p/></p:txBody></p:sp>"
}

# Tek satir metin
function Txt($x,$y,$cx,$cy,$text,$sz,$bold,$color,$align="l") {
    $id = NID
    $bv = if($bold){"1"}else{"0"}
    $escaped = $text -replace '&','&amp;' -replace '<','&lt;' -replace '>','&gt;'
    return "<p:sp><p:nvSpPr><p:cNvPr id=`"$id`" name=`"t$id`"/><p:cNvSpPr><a:spLocks noGrp=`"1`"/></p:cNvSpPr><p:nvPr/></p:nvSpPr><p:spPr><a:xfrm><a:off x=`"$x`" y=`"$y`"/><a:ext cx=`"$cx`" cy=`"$cy`"/></a:xfrm><a:prstGeom prst=`"rect`"><a:avLst/></a:prstGeom><a:noFill/></p:spPr><p:txBody><a:bodyPr wrap=`"square`" lIns=`"45720`" rIns=`"45720`" tIns=`"22860`" bIns=`"22860`"/><a:lstStyle/><a:p><a:pPr algn=`"$align`"/><a:r><a:rPr lang=`"tr-TR`" sz=`"$sz`" b=`"$bv`" dirty=`"0`"><a:solidFill><a:srgbClr val=`"$color`"/></a:solidFill><a:latin typeface=`"Calibri`"/></a:rPr><a:t>$escaped</a:t></a:r></a:p></p:txBody></p:sp>"
}

# Cok satirli metin
function MlTxt($x,$y,$cx,$cy,$lines,$sz,$bold,$color,$align="l") {
    $id = NID
    $bv = if($bold){"1"}else{"0"}
    $paras = ""
    foreach ($line in $lines) {
        $esc = $line -replace '&','&amp;' -replace '<','&lt;' -replace '>','&gt;'
        $paras += "<a:p><a:pPr algn=`"$align`" spc=`"-100`"/><a:r><a:rPr lang=`"tr-TR`" sz=`"$sz`" b=`"$bv`" dirty=`"0`"><a:solidFill><a:srgbClr val=`"$color`"/></a:solidFill><a:latin typeface=`"Calibri`"/></a:rPr><a:t>$esc</a:t></a:r></a:p>"
    }
    return "<p:sp><p:nvSpPr><p:cNvPr id=`"$id`" name=`"ml$id`"/><p:cNvSpPr><a:spLocks noGrp=`"1`"/></p:cNvSpPr><p:nvPr/></p:nvSpPr><p:spPr><a:xfrm><a:off x=`"$x`" y=`"$y`"/><a:ext cx=`"$cx`" cy=`"$cy`"/></a:xfrm><a:prstGeom prst=`"rect`"><a:avLst/></a:prstGeom><a:noFill/></p:spPr><p:txBody><a:bodyPr wrap=`"square`" lIns=`"45720`" rIns=`"45720`" tIns=`"22860`" bIns=`"22860`"/><a:lstStyle/>$paras</p:txBody></p:sp>"
}

# Slide XML sarmalayicisi
function MakeSlide($body) {
    return "<?xml version=`"1.0`" encoding=`"UTF-8`" standalone=`"yes`"?>
<p:sld xmlns:a=`"http://schemas.openxmlformats.org/drawingml/2006/main`"
       xmlns:p=`"http://schemas.openxmlformats.org/presentationml/2006/main`"
       xmlns:r=`"http://schemas.openxmlformats.org/officeDocument/2006/relationships`">
<p:cSld><p:spTree>
<p:nvGrpSpPr><p:cNvPr id=`"1`" name=`"`"/><p:cNvGrpSpPr/><p:nvPr/></p:nvGrpSpPr>
<p:grpSpPr><a:xfrm><a:off x=`"0`" y=`"0`"/><a:ext cx=`"$CX`" cy=`"$CY`"/><a:chOff x=`"0`" y=`"0`"/><a:chExt cx=`"$CX`" cy=`"$CY`"/></a:xfrm></p:grpSpPr>
$body
</p:spTree></p:cSld>
</p:sld>"
}

$allSlides = @()

# ============================================================
# SLIDE 1: KAPAK
# ============================================================
ResetID; $b = ""
$b += Rect 0 0 $CX $CY $DARK
$b += Rect 0 0 500000 $CY $ORANGE
$b += Rect 7900000 0 1244000 $CY "111130"
$b += Txt 650000 350000 7500000 950000 "PatiDestek" 9000 $true $WHITE "l"
$b += Txt 650000 1300000 7500000 450000 "Sokak Hayvanlari icin Dijital Destek Platformu" 2800 $false $TEAL "l"
$b += Rect 650000 1870000 3400000 55000 $ORANGE
$b += MlTxt 650000 2000000 4600000 1900000 @(
    "  QR Kupe ve Tasma ile Dijital Saglik Takibi",
    "  Interaktif Leaflet.js Harita ve Canli Konum",
    "  Acil Yardim Bildirim Sistemi",
    "  Sahiplendirme ve Mutlu Sonlar Platformu",
    "  Vatandas Gozlem ve Gonullu Koordinasyonu"
) 1600 $false $LGRAY "l"
$b += RRect 5300000 950000 3550000 3000000 $CARD $TEAL
$b += Txt 5500000 1100000 3200000 320000 "PROJE BILGISI" 1200 $false $TEAL "c"
$b += Txt 5500000 1430000 3200000 420000 "PatiDestek" 2800 $true $WHITE "c"
$b += MlTxt 5500000 1950000 3200000 1700000 @(
    "Basvuru: Isparta",
    "Yil: 2026",
    "",
    "Teknoloji Yigini:",
    "HTML5 / CSS3 / JavaScript",
    "Leaflet.js  |  qrcode.js",
    "LocalStorage API"
) 1200 $false $GRAY "c"
$b += Rect 0 ($CY - 240000) $CX 240000 "0A0A1A"
$b += Txt 650000 ($CY - 215000) 5000000 190000 "Sosyal Sorumluluk Projesi  |  2026" 1200 $false "555577" "l"
$b += Txt 6200000 ($CY - 215000) 2700000 190000 "patidestek.local" 1200 $false $ORANGE "r"
$allSlides += MakeSlide $b

# ============================================================
# SLIDE 2: PROBLEM VE COZUM
# ============================================================
ResetID; $b = ""
$b += Rect 0 0 $CX $CY $DARK
$b += Rect 0 0 $CX 650000 $NAVY
$b += Txt 280000 150000 8600000 380000 "Problem ve Cozum Yaklasimi" 2800 $true $WHITE "l"
$b += Rect 0 630000 $CX 55000 $ORANGE

# Problem (Sol)
$b += RRect 170000 790000 4150000 4150000 $CARD $RED
$b += Rect 170000 790000 4150000 300000 $RED
$b += Txt 310000 820000 3900000 250000 "MEVCUT PROBLEM" 1600 $true $WHITE "l"
$b += MlTxt 310000 1180000 3850000 3600000 @(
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
) 1350 $false $LGRAY "l"

# Cozum (Sag)
$b += RRect 4530000 790000 4450000 4150000 $CARD $GREEN
$b += Rect 4530000 790000 4450000 300000 $GREEN
$b += Txt 4680000 820000 4100000 250000 "PATIDESTEK COZUMU" 1600 $true $WHITE "l"
$b += MlTxt 4680000 1180000 4100000 3600000 @(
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
) 1350 $false $LGRAY "l"
$allSlides += MakeSlide $b

# ============================================================
# SLIDE 3: SISTEM ISLEYISI
# ============================================================
ResetID; $b = ""
$b += Rect 0 0 $CX $CY $DARK
$b += Rect 0 0 $CX 650000 $NAVY
$b += Txt 280000 150000 8600000 380000 "Sistemin Isleyisi - 5 Temel Adim" 2800 $true $WHITE "l"
$b += Rect 0 630000 $CX 55000 $TEAL

$stColors = @($ORANGE,$TEAL,$GREEN,$YELLOW,$PURPL)
$stTitles = @("1. QR Kupe Tak","2. Sisteme Kaydet","3. Haritada Goster","4. Acil Bildir","5. Yuva Bul")
$stDescs = @(
    @("Hayvana benzersiz","TR-PATI kodlu QR","kupe veya tasma takilir.","","Kamerayla okutunca","saglik karnesi acilir.")
    @("Asi, kisirlaştirma,","saglik bilgileri","forma girilir.","","Fotograf ve konum eklenir.","LocalStorage kaydedilir.")
    @("Kayitli hayvanlar","Leaflet haritasinda","pin olarak belirir.","","Vatandas yakinindaki","hayvanlari gorerek","gozlem ekleyebilir.")
    @("Yarali veya kayip","hayvan goruldugunde","tek tikla bildirim","olusturulur.","","Aktif bildirimler","listede gosterilir.")
    @("Yuva arayan","hayvanlar ayri","listede gorunur.","","Sahiplendirme","talepleri platforma","iletilir.")
)
$stW = 1680000
$stH = 3760000
$stY = 790000
for ($i = 0; $i -lt 5; $i++) {
    $sx = 160000 + $i * ($stW + 90000)
    $sc = $stColors[$i]
    $b += RRect $sx $stY $stW $stH $CARD $sc
    $b += Rect $sx $stY $stW 280000 $sc
    $b += Txt ($sx + 80000) ($stY + 30000) ($stW - 160000) 220000 $stTitles[$i] 1300 $true $WHITE "c"
    $b += MlTxt ($sx + 100000) ($stY + 330000) ($stW - 200000) ($stH - 380000) $stDescs[$i] 1200 $false $LGRAY "l"
}
$allSlides += MakeSlide $b

# ============================================================
# SLIDE 4: ANA SAYFA ARAYUZU
# ============================================================
ResetID; $b = ""
$b += Rect 0 0 $CX $CY $DARK
$b += Rect 0 0 $CX 650000 $NAVY
$b += Txt 280000 150000 7000000 380000 "Arayuz #1 - Ana Sayfa ve Istatistikler" 2800 $true $WHITE "l"
$b += Txt 7200000 150000 1760000 380000 "Ana Sayfa" 1400 $false $TEAL "r"
$b += Rect 0 630000 $CX 55000 $ORANGE

# Navbar Mock
$b += Rect 150000 790000 8850000 290000 $NAVY
$b += Txt 280000 835000 1500000 200000 "PatiDestek" 1400 $true $ORANGE "l"
$b += Txt 1900000 835000 5200000 200000 "Ana Sayfa   Pati Haritasi   Hayvanlarimiz   Hayvan Ekle   Acil Yardim" 950 $false $GRAY "l"
$b += Txt 7800000 835000 1100000 200000 "Acil Hatlar" 950 $false $TEAL "r"

# Hero Sol
$b += Rect 150000 1150000 4700000 2000000 $CARD
$b += Txt 300000 1210000 2300000 230000 "DIJITAL QR KUPE SISTEMI" 900 $false $TEAL "l"
$b += Txt 300000 1480000 4350000 540000 "Onlarin Dunyasini" 2600 $true $WHITE "l"
$b += Txt 300000 1980000 4350000 540000 "Birlikte Guzellestirelim!" 2600 $true $ORANGE "l"
$b += Txt 300000 2560000 4350000 320000 "QR tasma ile saglik gecmisi, harita, acil yardim!" 1050 $false $GRAY "l"

# Hero butonlar
$b += Rect 300000 2960000 1600000 260000 $ORANGE
$b += Txt 330000 2980000 1540000 220000 "Hayvanlari Gor" 1000 $true $WHITE "c"
$b += RRect 2010000 2960000 1250000 260000 $CARD2 $TEAL
$b += Txt 2040000 2980000 1190000 220000 "Canli Harita" 1000 $false $TEAL "c"
$b += RRect 3380000 2960000 1300000 260000 "2A0D0D" $RED
$b += Txt 3410000 2980000 1240000 220000 "Yardim Bildir" 1000 $false $RED "c"

# Hero kart sag
$b += RRect 5050000 1150000 3050000 2000000 "1E3050" $TEAL
$b += Txt 5150000 1430000 2850000 350000 "QR Kupe ile Guvende!" 2000 $true $WHITE "c"
$b += MlTxt 5150000 1850000 2850000 1000000 @("Tasma QR kodunu tara,","saglik gecmisini gor","ve aninda gozlem ekle.") 1100 $false $GRAY "c"

# Istatistik kartlari
$stC = @($ORANGE,$RED,$PURPL,$TEAL,$GREEN)
$stI = @("PATI","YARDIM","KEDI","KOPEK","YUVA")
$stV = @("47","12","28","19","8")
$stL = @("Kayitli Dost","Bildirim","Kedi","Kopek","Yuva Arayan")
for ($i = 0; $i -lt 5; $i++) {
    $sx = 150000 + $i * 1770000
    $b += RRect $sx 3350000 1660000 1580000 $CARD $stC[$i]
    $b += Txt ($sx + 80000) 3430000 1500000 350000 $stI[$i] 1000 $true $stC[$i] "c"
    $b += Txt ($sx + 80000) 3800000 1500000 500000 $stV[$i] 2800 $true $WHITE "c"
    $b += Txt ($sx + 80000) 4310000 1500000 280000 $stL[$i] 900 $false $GRAY "c"
}
$allSlides += MakeSlide $b

# ============================================================
# SLIDE 5: PATI HARITASI
# ============================================================
ResetID; $b = ""
$b += Rect 0 0 $CX $CY $DARK
$b += Rect 0 0 $CX 650000 $NAVY
$b += Txt 280000 150000 7000000 380000 "Arayuz #2 - Interaktif Pati Haritasi" 2800 $true $WHITE "l"
$b += Txt 7200000 150000 1760000 380000 "Pati Haritasi" 1400 $false $TEAL "r"
$b += Rect 0 630000 $CX 55000 $TEAL

# Harita arka plan
$b += Rect 150000 790000 8850000 4160000 "1E2F3A"
# Izgara cizgileri
for ($gi = 1; $gi -le 5; $gi++) { $gy = 790000 + $gi*700000; $b += Rect 150000 $gy 8850000 12000 "253545" }
for ($gi = 1; $gi -le 7; $gi++) { $gx = 150000 + $gi*1265000; $b += Rect $gx 790000 12000 4160000 "253545" }

# Filtre bari
$b += Rect 150000 790000 8850000 275000 "0D1A26"
$b += Rect 180000 808000 950000 240000 $ORANGE
$b += Txt 205000 823000 900000 210000 "Tumunu Goster" 900 $true $WHITE "c"
$b += RRect 1180000 808000 1200000 240000 $CARD $TEAL
$b += Txt 1205000 823000 1150000 210000 "Hayvan Kayitlari" 900 $false $TEAL "c"
$b += RRect 2430000 808000 1200000 240000 "2A1A1A" $RED
$b += Txt 2455000 823000 1150000 210000 "Acil Bildirimler" 900 $false $RED "c"
$b += RRect 7800000 808000 650000 240000 $CARD $TEAL
$b += Txt 7825000 823000 600000 210000 "Sokak" 900 $true $TEAL "c"
$b += RRect 8500000 808000 450000 240000 "1A1A2A" "555577"
$b += Txt 8525000 823000 400000 210000 "Uydu" 900 $false "555577" "c"

# Pinler (sade dikdortgen + etiket)
$pins = @(
    @{x=950000;  y=1900000; c=$GREEN;  ad="Pamuk (Kedi)"}
    @{x=2500000; y=2300000; c=$ORANGE; ad="Bobi (Kopek)"}
    @{x=4200000; y=1700000; c=$RED;    ad="Tekir (Acil!)"}
    @{x=5900000; y=2600000; c=$YELLOW; ad="Karabas (Kayip)"}
    @{x=3400000; y=3100000; c=$TEAL;   ad="Minnos (Kedi)"}
    @{x=7200000; y=2000000; c=$GREEN;  ad="Comar (Kopek)"}
    @{x=1600000; y=3400000; c=$RED;    ad="ACIL BILDIRIM"}
)
foreach ($p in $pins) {
    $b += Rect ($p.x - 90000) ($p.y - 320000) 180000 320000 $p.c
    $b += Rect ($p.x - 150000) ($p.y - 380000) 300000 90000 $p.c
    $b += Txt ($p.x - 500000) ($p.y - 630000) 1100000 230000 $p.ad 850 $true $WHITE "c"
}

# Popup bilgi karti (sag)
$b += RRect 6350000 1680000 2500000 2200000 $CARD $TEAL
$b += Rect 6350000 1680000 2500000 290000 $TEAL
$b += Txt 6490000 1715000 2230000 240000 "Pamuk - Profil" 1400 $true $WHITE "l"
$b += Txt 6490000 2060000 2230000 220000 "Tur: Kedi  |  Disi" 1100 $false $GRAY "l"
$b += Txt 6490000 2275000 2230000 220000 "Asi Durumu: Tam" 1100 $false $GREEN "l"
$b += Txt 6490000 2490000 2230000 220000 "Kisirlaştirma: Evet" 1100 $false $GREEN "l"
$b += Txt 6490000 2705000 2230000 220000 "Konum: Isparta Merkez" 1100 $false $TEAL "l"
$b += Rect 6490000 2970000 2100000 240000 $ORANGE
$b += Txt 6520000 2990000 2040000 200000 "Profili Goruntule" 1000 $true $WHITE "c"

# Canli konum butonu
$b += RRect 3300000 4650000 2450000 260000 $CARD $TEAL
$b += Txt 3360000 4668000 2330000 224000 "Canli Konumuma Odaklan" 1000 $false $TEAL "c"
$allSlides += MakeSlide $b

# ============================================================
# SLIDE 6: HAYVAN KAYIT FORMU
# ============================================================
ResetID; $b = ""
$b += Rect 0 0 $CX $CY $DARK
$b += Rect 0 0 $CX 650000 $NAVY
$b += Txt 280000 150000 7000000 380000 "Arayuz #3 - Hayvan Kayit ve QR Kupe Formu" 2800 $true $WHITE "l"
$b += Txt 7200000 150000 1760000 380000 "Kayit Formu" 1400 $false $ORANGE "r"
$b += Rect 0 630000 $CX 55000 $ORANGE

# Form ana kart
$b += RRect 150000 790000 5500000 4210000 $CARD "2A3A5A"
$b += Txt 300000 855000 5100000 280000 "Yeni Hayvan ve Dijital Kupe Kaydi Olustur" 1600 $true $WHITE "l"

# Form alanlari (2 sutun x 4 satir)
$fData = @(
    @{l="Hayvanin Adi";     v="Pamuk";                      x=250000;  y=1230000}
    @{l="Hayvan Turu";      v="Kedi";                        x=2920000; y=1230000}
    @{l="Kupe / Tasma No";  v="TR-PATI-32-0047";             x=250000;  y=1900000}
    @{l="Renk ve Ozellik";  v="Beyaz, sol kulagi kesik";     x=2920000; y=1900000}
    @{l="Kisirlaştirma";    v="Evet (Kisirlaştirildi)";     x=250000;  y=2570000}
    @{l="Asi Durumu";       v="Asilari Tam (Kuduz/Karma)";   x=2920000; y=2570000}
    @{l="Saglik Durumu";    v="Saglikli ve Neseli";          x=250000;  y=3240000}
    @{l="Platform Durumu";  v="Sokak Sakini (Besleniyor)";   x=2920000; y=3240000}
)
foreach ($fd in $fData) {
    $b += Txt ($fd.x + 30000) ($fd.y - 190000) 2450000 190000 $fd.l 950 $false $GRAY "l"
    $b += Rect $fd.x $fd.y 2500000 220000 $CARD2
    $b += Txt ($fd.x + 60000) ($fd.y + 15000) 2380000 190000 $fd.v 1050 $true $WHITE "l"
}

# Konum
$b += Txt 280000 3875000 5000000 190000 "Bulundugu Konum / Mahalle" 950 $false $GRAY "l"
$b += Rect 280000 4065000 3750000 220000 $CARD2
$b += Txt 340000 4080000 3630000 190000 "Isparta Merkez, Ataturk Cad. yakini" 1050 $true $WHITE "l"
$b += Rect 4080000 4055000 1350000 240000 $TEAL
$b += Txt 4110000 4075000 1290000 200000 "Konumumu Al" 1000 $true $WHITE "c"

# Kaydet butonu
$b += Rect 280000 4440000 5220000 310000 $ORANGE
$b += Txt 310000 4467000 5160000 256000 "Dostumuzu ve QR Kupesini Kaydet" 1600 $true $WHITE "c"

# Sag: Fotograf alani
$b += RRect 5850000 790000 3100000 2050000 $CARD "2A3A5A"
$b += Txt 6000000 860000 2800000 270000 "Fotograf Yukle" 1400 $true $WHITE "l"
$b += Rect 5900000 1150000 3100000 1570000 $CARD2
$b += Txt 5900000 1670000 3100000 400000 "(Fotograf Alani)" 1800 $false "333355" "c"
$b += Txt 5900000 2130000 3100000 220000 "Tiklayarak sec veya surukle" 950 $false "555577" "c"
$b += Txt 5900000 2360000 3100000 200000 "Maks. 5 MB - Optimize edilir" 900 $false "444466" "c"

# Sag: Aciklama
$b += RRect 5850000 2990000 3100000 1400000 $CARD "2A3A5A"
$b += Txt 6000000 3060000 2800000 270000 "Ekstra Aciklama / Hikayesi" 1400 $true $WHITE "l"
$b += Rect 5900000 3360000 3100000 900000 $CARD2
$b += MlTxt 5960000 3390000 3000000 850000 @("Asi gecmisi, huyu, beslenme","durumu veya ozel bir not...") 950 $false "555577" "l"
$allSlides += MakeSlide $b

# ============================================================
# SLIDE 7: QR KUPE DIJITAL KIMLIK
# ============================================================
ResetID; $b = ""
$b += Rect 0 0 $CX $CY $DARK
$b += Rect 0 0 $CX 650000 $NAVY
$b += Txt 280000 150000 7000000 380000 "Arayuz #4 - QR Kupe ve Dijital Saglik Karnesi" 2800 $true $WHITE "l"
$b += Txt 7200000 150000 1760000 380000 "QR Kimlik" 1400 $false $TEAL "r"
$b += Rect 0 630000 $CX 55000 $TEAL

# Tasma etiketi (sol)
$b += RRect 150000 790000 4200000 4100000 "1E2A40" $ORANGE
$b += Rect 150000 790000 4200000 300000 $ORANGE
$b += Txt 280000 825000 2700000 240000 "PATIDESTEK KORUMASINDA" 1300 $true $WHITE "l"
$b += Txt 3600000 825000 650000 240000 "KEDI" 1300 $true "FFEECC" "r"

# QR kod (sol - 5x5 grid)
$b += Rect 300000 1200000 1500000 1500000 $WHITE
$qcells = @(
    @(0,0),@(0,1),@(0,2),@(0,4),
    @(1,0),@(1,2),@(1,3),
    @(2,0),@(2,1),@(2,4),
    @(3,1),@(3,3),@(3,4),
    @(4,0),@(4,2),@(4,3),@(4,4)
)
foreach ($qc in $qcells) {
    $qx = 350000 + $qc[1] * 265000
    $qy = 1250000 + $qc[0] * 265000
    $b += Rect $qx $qy 240000 240000 $DARK
}
$b += Txt 300000 2770000 1500000 220000 "KAMERAYLA TARA" 950 $true $DARK "c"

# Hayvan foto (orta)
$b += Rect 2000000 1200000 2100000 1500000 "2A3F50"
$b += Txt 2000000 1700000 2100000 400000 "(Hayvan Foto)" 1200 $false "444466" "c"

# Hayvan bilgi alani
$b += Txt 300000 3060000 3850000 400000 "Pamuk" 2800 $true $WHITE "c"
$b += Rect 400000 3480000 3400000 50000 $ORANGE
$b += Txt 400000 3570000 1500000 220000 "KUPE/CIP NO:" 1000 $false $GRAY "l"
$b += Txt 1980000 3570000 1700000 220000 "TR-PATI-32-0047" 1200 $true $TEAL "l"
$b += MlTxt 400000 3850000 3700000 450000 @("Bu hayvan PatiDestek sistemine kayitlidir.","Saglik gecmisini gormek icin QR kodu okutunuz.") 950 $false $GRAY "l"

# Aksiyon butonlari
$b += Rect 300000 4350000 1800000 260000 $ORANGE
$b += Txt 330000 4370000 1740000 220000 "Tasma Etiketini Yazdir" 950 $true $WHITE "c"
$b += RRect 2250000 4350000 1850000 260000 "1E3050" $TEAL
$b += Txt 2280000 4370000 1790000 220000 "Dijital Profili Ac" 950 $false $TEAL "c"

# Saglik karnesi (sag)
$b += RRect 4550000 790000 4400000 4100000 $CARD "2A3A5A"
$b += Txt 4710000 860000 4100000 280000 "Dijital Saglik Karnesi" 1800 $true $WHITE "l"
$kItems = @(
    @{l="Kisirlaştirma"; v="Evet - Kisirlaştirildi";    c=$GREEN}
    @{l="Asi Durumu";    v="Asilari Tam (Kuduz/Karma)"; c=$GREEN}
    @{l="Saglik";        v="Saglikli ve Neseli";         c=$GREEN}
    @{l="Konum";         v="Isparta Merkez";             c=$TEAL}
    @{l="Durum";         v="Sokak Sakini";               c=$TEAL}
    @{l="Son Guncelleme";v="30 Kasim 2026";              c=$GRAY}
)
for ($i = 0; $i -lt $kItems.Count; $i++) {
    $ky = 1240000 + $i * 480000
    $b += Rect 4620000 $ky 4200000 445000 $CARD2
    $b += Txt 4680000 ($ky + 25000) 2200000 185000 $kItems[$i].l 1000 $false $GRAY "l"
    $b += Txt 4680000 ($ky + 215000) 4100000 210000 $kItems[$i].v 1200 $true $kItems[$i].c "l"
}
$b += RRect 4620000 4160000 1950000 270000 "2A0D0D" $RED
$b += Txt 4660000 4183000 1870000 224000 "Kayip Bildir" 950 $false $RED "c"
$b += RRect 6680000 4160000 1870000 270000 "1A2A3A" $TEAL
$b += Txt 6720000 4183000 1790000 224000 "Gozlem Ekle" 950 $false $TEAL "c"
$allSlides += MakeSlide $b

# ============================================================
# SLIDE 8: ACIL YARDIM
# ============================================================
ResetID; $b = ""
$b += Rect 0 0 $CX $CY $DARK
$b += Rect 0 0 $CX 650000 $NAVY
$b += Txt 280000 150000 7000000 380000 "Arayuz #5 - Acil Yardim Bildirimi" 2800 $true $WHITE "l"
$b += Txt 7200000 150000 1760000 380000 "Acil Yardim" 1400 $false $RED "r"
$b += Rect 0 630000 $CX 55000 $RED

# Bildirim formu (sol)
$b += RRect 150000 790000 4350000 4210000 $CARD $RED
$b += Rect 150000 790000 4350000 290000 $RED
$b += Txt 300000 820000 4000000 245000 "Yeni Bildirim Olustur" 1600 $true $WHITE "l"

$yfd = @(
    @{l="Hayvan Turu";     v="Kedi";                           y=1180000}
    @{l="Ihtiyac Turu";    v="Yarali / Acil Mudahale";          y=1840000}
    @{l="Bulundugu Konum"; v="Isparta, Cunur Mahallesi Parki";  y=2500000}
)
foreach ($fd in $yfd) {
    $b += Txt 300000 ($fd.y - 190000) 3950000 190000 $fd.l 950 $false $GRAY "l"
    $b += Rect 300000 $fd.y 3950000 215000 $CARD2
    $b += Txt 360000 ($fd.y + 15000) 3830000 185000 $fd.v 1050 $true $WHITE "l"
}
$b += Txt 300000 3160000 3950000 190000 "Durum Detayi / Aciliyet" 950 $false $GRAY "l"
$b += Rect 300000 3350000 3950000 480000 $CARD2
$b += MlTxt 360000 3380000 3830000 440000 @("Sag on bacaginda derin yara mevcut,","yerde yatiyor, hareket edemiyor.","Acil mudahale gerekiyor!") 1000 $false $LGRAY "l"
$b += Rect 300000 3990000 3950000 300000 $RED
$b += Txt 350000 4015000 3850000 250000 "Bildirimi Yayinla" 1600 $true $WHITE "c"

# Acil rehber (sag ust)
$b += RRect 4700000 790000 4250000 1750000 "1E0D0D" $RED
$b += Txt 4870000 855000 3900000 290000 "Acil Durum Iletisim Rehberi" 1600 $true $RED "l"
$aNos = @(
    @{no="112 HAYDI";      desc="Hayvan Durum Izleme (Emniyet)"}
    @{no="153 Beyaz Masa"; desc="Belediye Hayvan Barinagi"}
    @{no="Nobetci Vet.";   desc="Isparta / Yerel 7/24 Klinikler"}
)
for ($i = 0; $i -lt $aNos.Count; $i++) {
    $ay = 1240000 + $i * 450000
    $b += Rect 4750000 $ay 140000 330000 $RED
    $b += Txt 4940000 ($ay + 25000) 2200000 190000 $aNos[$i].no 1300 $true $WHITE "l"
    $b += Txt 4940000 ($ay + 215000) 2200000 185000 $aNos[$i].desc 950 $false $GRAY "l"
    $b += Rect 7700000 ($ay + 25000) 1050000 275000 $GREEN
    $b += Txt 7730000 ($ay + 50000) 990000 225000 "Ara" 1100 $true $WHITE "c"
}

# Aktif bildirimler (sag alt)
$b += Txt 4700000 2650000 4250000 275000 "Aktif Yardim Bildirimleri" 1600 $true $WHITE "l"
$blst = @(
    @{tip="Yarali";   hay="Kedi";           yer="Cunur Parki";    sre="2 dk";  c=$RED}
    @{tip="Mama";     hay="Kopek";          yer="Ataturk Cad.";   sre="15 dk"; c=$YELLOW}
    @{tip="Yavru";    hay="Kedi Yavrusu";   yer="Isparta Merkez"; sre="1 sa";  c=$PURPL}
    @{tip="Barinma";  hay="Kopek";          yer="Hukumet Mah.";   sre="3 sa";  c=$TEAL}
)
for ($i = 0; $i -lt $blst.Count; $i++) {
    $by = 3030000 + $i * 450000
    $b += RRect 4700000 $by 4250000 400000 "1A2030" $blst[$i].c
    $b += Rect 4700000 $by 165000 400000 $blst[$i].c
    $b += Txt 4930000 ($by + 35000) 2500000 195000 "$($blst[$i].tip) - $($blst[$i].hay)" 1100 $true $WHITE "l"
    $b += Txt 4930000 ($by + 230000) 2500000 185000 "Konum: $($blst[$i].yer)" 950 $false $GRAY "l"
    $b += Txt 7900000 ($by + 100000) 900000 200000 $blst[$i].sre 1000 $false "888899" "r"
}
$allSlides += MakeSlide $b

# ============================================================
# SLIDE 9: MUTLU SONLAR
# ============================================================
ResetID; $b = ""
$b += Rect 0 0 $CX $CY $DARK
$b += Rect 0 0 $CX 650000 $NAVY
$b += Txt 280000 150000 7000000 380000 "Arayuz #6 - Mutlu Sonlar ve Basari Hikayeleri" 2800 $true $WHITE "l"
$b += Txt 7200000 150000 1760000 380000 "Mutlu Sonlar" 1400 $false $PINK "r"
$b += Rect 0 630000 $CX 55000 $PINK
$b += Txt 280000 760000 8600000 265000 "Sizlerin destekiyle hayata tutunan ve sicak yuvalarina kavusan dostlarimiz." 1300 $false $GRAY "c"

$hkys = @(
    @{en="(Kopek Resmi)"; nm="Sansli'nin Yeni Hayati"; tg="Yuva Buldu"; tc=$GREEN; tr="Subat 2026";
      ln=@("Ayagi kirik halde yol","kenarinda bulunan Sansli,","platformumuzdaki bildirim","sayesinde 1 saatte kliniğe","ulastirildi.","Simdi sevgi dolu bir ailesi var!")}
    @{en="(Kedi Resmi)"; nm="Pamuk Artik Kosabiliyor"; tg="Tamamen Iyilesti"; tc=$TEAL; tr="Ocak 2026";
      ln=@("Goz enfeksiyonu sebebiyle","gorme yetisini kaybetmek","uzere olan kucuk Pamuk,","gonullu veterinerlerimizin","tedavisiyle sagligina kavustu.")}
    @{en="(Kopek Resmi)"; nm="Bobi'nin Bahceli Yuvasi"; tg="Sahiplenildi"; tc=$PINK; tr="Mart 2026";
      ln=@("Kis sogugunda ac ve yalniz","kalan Bobi, PatiDestek","uzerinden goruldu ve ertesi","gun sicak yuvasina kavustu.","Artik her gun kuyruk sallıyor.")}
)
for ($i = 0; $i -lt $hkys.Count; $i++) {
    $hx = 160000 + $i * 2970000
    $h = $hkys[$i]
    $b += RRect $hx 1050000 2820000 3920000 $CARD "2A3A5A"
    $b += Rect $hx 1050000 2820000 1550000 "2A3F50"
    $b += Txt $hx 1550000 2820000 400000 $h.en 1200 $false "444466" "c"
    $b += Rect ($hx + 90000) 2660000 1550000 235000 $h.tc
    $b += Txt ($hx + 120000) 2680000 1490000 195000 $h.tg 1000 $true $WHITE "c"
    $b += Txt ($hx + 80000) 2960000 2650000 320000 $h.nm 1500 $true $WHITE "l"
    $b += MlTxt ($hx + 80000) 3320000 2650000 1300000 $h.ln 1100 $false $LGRAY "l"
    $b += Txt ($hx + 80000) 4620000 2650000 220000 "Tarih: $($h.tr)" 1000 $false "666688" "l"
}
$b += Rect 0 ($CY - 240000) $CX 240000 "0A0A1A"
$b += Txt 280000 ($CY - 215000) 8600000 190000 "Bu basari hikayeleri, PatiDestek platformu uzerinden gerceklestirilen bildirimler ve gonullu koordinasyonu sayesinde mumkun olmustur." 1000 $false "555577" "c"
$allSlides += MakeSlide $b

# ============================================================
# SLIDE 10: MEVCUT DURUM
# ============================================================
ResetID; $b = ""
$b += Rect 0 0 $CX $CY $DARK
$b += Rect 0 0 $CX 650000 $NAVY
$b += Txt 280000 150000 8600000 380000 "Mevcut Durum ve Yol Haritasi" 2800 $true $WHITE "l"
$b += Rect 0 630000 $CX 55000 $GREEN

# Tamamlananlar (sol)
$b += Txt 220000 790000 4000000 300000 "Tamamlanan Ozellikler" 1800 $true $GREEN "l"
$dLst = @(
    "Responsive HTML/CSS/JS arayuz"
    "Hayvan kayit formu ve localStorage"
    "QR kod uretimi (qrcode.js)"
    "Leaflet.js interaktif harita + GPS"
    "Acil yardim bildirim sistemi"
    "Karanlik / Aydinlik tema gecisi"
    "Disa / Ice aktarma (JSON)"
    "Mobil uyumlu tasarim (responsive)"
)
for ($i = 0; $i -lt $dLst.Count; $i++) {
    $dy = 1180000 + $i * 490000
    $b += Rect 220000 ($dy + 60000) 300000 310000 $GREEN
    $b += Txt 580000 ($dy + 100000) 3700000 230000 $dLst[$i] 1200 $false $LGRAY "l"
}

# Plananlar (sag)
$b += Txt 4700000 790000 4300000 300000 "Planlanan Gelistirmeler" 1800 $true $ORANGE "l"
$tLst = @(
    @{f="Gercek veritabani (Firebase/Supabase)";c=$TEAL}
    @{f="Progressive Web App (PWA)";            c=$TEAL}
    @{f="AI destekli saglik analizi";            c=$ORANGE}
    @{f="E-posta / SMS bildirimi";               c=$YELLOW}
    @{f="Belediye API entegrasyonu";             c=$YELLOW}
    @{f="Kullanici hesaplari ve gonullu sistemi";c=$PURPL}
    @{f="Fotografli QR okuyucu (mobil)";         c=$PURPL}
)
for ($i = 0; $i -lt $tLst.Count; $i++) {
    $ty = 1180000 + $i * 530000
    $b += RRect 4700000 $ty 4300000 460000 "1A1E2A" $tLst[$i].c
    $b += Rect 4700000 $ty 170000 460000 $tLst[$i].c
    $b += Txt 4930000 ($ty + 115000) 3980000 230000 $tLst[$i].f 1200 $false $LGRAY "l"
}

# Alt: Teknoloji
$b += Rect 0 ($CY - 340000) $CX 340000 "0A0A1A"
$b += Txt 280000 ($CY - 310000) 8600000 280000 "Teknoloji: HTML5  |  CSS3  |  Vanilla JS (ES6+)  |  Leaflet.js  |  qrcode.js  |  LocalStorage API  |  Font Awesome  |  Google Fonts" 1200 $false $TEAL "c"
$allSlides += MakeSlide $b

# ============================================================
# PPTX ZIP PAKETI YAZ
# ============================================================
$ms = New-Object System.IO.MemoryStream
$archive = New-Object System.IO.Compression.ZipArchive($ms, [System.IO.Compression.ZipArchiveMode]::Create, $true)

function AddZipEntry($arc, $path, $content) {
    $entry  = $arc.CreateEntry($path, [System.IO.Compression.CompressionLevel]::Optimal)
    $stream = $entry.Open()
    $bytes  = [System.Text.Encoding]::UTF8.GetBytes($content)
    $stream.Write($bytes, 0, $bytes.Length)
    $stream.Close()
}

# [Content_Types].xml
$slideOvr = ""
for ($i = 1; $i -le $allSlides.Count; $i++) {
    $slideOvr += "<Override PartName=`"/ppt/slides/slide$i.xml`" ContentType=`"application/vnd.openxmlformats-officedocument.presentationml.slide+xml`"/>`n  "
}
AddZipEntry $archive "[Content_Types].xml" "<?xml version=`"1.0`" encoding=`"UTF-8`" standalone=`"yes`"?>
<Types xmlns=`"http://schemas.openxmlformats.org/package/2006/content-types`">
  <Default Extension=`"rels`" ContentType=`"application/vnd.openxmlformats-package.relationships+xml`"/>
  <Default Extension=`"xml`"  ContentType=`"application/xml`"/>
  <Override PartName=`"/ppt/presentation.xml`" ContentType=`"application/vnd.openxmlformats-officedocument.presentationml.presentation.main+xml`"/>
  <Override PartName=`"/ppt/theme/theme1.xml`" ContentType=`"application/vnd.openxmlformats-officedocument.theme+xml`"/>
  <Override PartName=`"/ppt/slideMasters/slideMaster1.xml`" ContentType=`"application/vnd.openxmlformats-officedocument.presentationml.slideMaster+xml`"/>
  <Override PartName=`"/ppt/slideLayouts/slideLayout1.xml`" ContentType=`"application/vnd.openxmlformats-officedocument.presentationml.slideLayout+xml`"/>
  $slideOvr
</Types>"

AddZipEntry $archive "_rels/.rels" "<?xml version=`"1.0`" encoding=`"UTF-8`" standalone=`"yes`"?>
<Relationships xmlns=`"http://schemas.openxmlformats.org/package/2006/relationships`">
  <Relationship Id=`"rId1`" Type=`"http://schemas.openxmlformats.org/officeDocument/2006/relationships/officeDocument`" Target=`"ppt/presentation.xml`"/>
</Relationships>"

$pRelsCnt = ""
for ($i = 1; $i -le $allSlides.Count; $i++) {
    $pRelsCnt += "  <Relationship Id=`"rId$i`" Type=`"http://schemas.openxmlformats.org/officeDocument/2006/relationships/slide`" Target=`"slides/slide$i.xml`"/>`n"
}
$mId = $allSlides.Count + 1; $tId = $allSlides.Count + 2
$pRelsCnt += "  <Relationship Id=`"rId$mId`" Type=`"http://schemas.openxmlformats.org/officeDocument/2006/relationships/slideMaster`" Target=`"slideMasters/slideMaster1.xml`"/>`n"
$pRelsCnt += "  <Relationship Id=`"rId$tId`" Type=`"http://schemas.openxmlformats.org/officeDocument/2006/relationships/theme`" Target=`"theme/theme1.xml`"/>`n"
AddZipEntry $archive "ppt/_rels/presentation.xml.rels" "<?xml version=`"1.0`" encoding=`"UTF-8`" standalone=`"yes`"?>
<Relationships xmlns=`"http://schemas.openxmlformats.org/package/2006/relationships`">
$pRelsCnt</Relationships>"

$sldIds = ""
for ($i = 1; $i -le $allSlides.Count; $i++) { $sldIds += "<p:sldId id=`"$( 256+$i )`" r:id=`"rId$i`"/>"}
AddZipEntry $archive "ppt/presentation.xml" "<?xml version=`"1.0`" encoding=`"UTF-8`" standalone=`"yes`"?>
<p:presentation xmlns:a=`"http://schemas.openxmlformats.org/drawingml/2006/main`"
                xmlns:p=`"http://schemas.openxmlformats.org/presentationml/2006/main`"
                xmlns:r=`"http://schemas.openxmlformats.org/officeDocument/2006/relationships`">
  <p:sldMasterIdLst><p:sldMasterId id=`"2147483648`" r:id=`"rId$mId`"/></p:sldMasterIdLst>
  <p:sldIdLst>$sldIds</p:sldIdLst>
  <p:sldSz cx=`"$CX`" cy=`"$CY`" type=`"custom`"/>
  <p:notesSz cx=`"6858000`" cy=`"9144000`"/>
</p:presentation>"

AddZipEntry $archive "ppt/theme/theme1.xml" "<?xml version=`"1.0`" encoding=`"UTF-8`" standalone=`"yes`"?>
<a:theme xmlns:a=`"http://schemas.openxmlformats.org/drawingml/2006/main`" name=`"PatiDestek`">
  <a:themeElements>
    <a:clrScheme name=`"PatiDestek`">
      <a:dk1><a:srgbClr val=`"1A1A2E`"/></a:dk1><a:lt1><a:srgbClr val=`"FFFFFF`"/></a:lt1>
      <a:dk2><a:srgbClr val=`"16213E`"/></a:dk2><a:lt2><a:srgbClr val=`"F8F9FA`"/></a:lt2>
      <a:accent1><a:srgbClr val=`"FF6B35`"/></a:accent1><a:accent2><a:srgbClr val=`"4ECDC4`"/></a:accent2>
      <a:accent3><a:srgbClr val=`"2ECC71`"/></a:accent3><a:accent4><a:srgbClr val=`"E74C3C`"/></a:accent4>
      <a:accent5><a:srgbClr val=`"F39C12`"/></a:accent5><a:accent6><a:srgbClr val=`"9B59B6`"/></a:accent6>
      <a:hlink><a:srgbClr val=`"4ECDC4`"/></a:hlink><a:folHlink><a:srgbClr val=`"FF6B35`"/></a:folHlink>
    </a:clrScheme>
    <a:fontScheme name=`"PatiDestek`">
      <a:majorFont><a:latin typeface=`"Calibri`"/><a:ea typeface=`"`"/><a:cs typeface=`"`"/></a:majorFont>
      <a:minorFont><a:latin typeface=`"Calibri`"/><a:ea typeface=`"`"/><a:cs typeface=`"`"/></a:minorFont>
    </a:fontScheme>
    <a:fmtScheme name=`"Office`">
      <a:fillStyleLst><a:solidFill><a:schemeClr val=`"phClr`"/></a:solidFill><a:solidFill><a:schemeClr val=`"phClr`"/></a:solidFill><a:solidFill><a:schemeClr val=`"phClr`"/></a:solidFill></a:fillStyleLst>
      <a:lnStyleLst><a:ln w=`"6350`"><a:solidFill><a:schemeClr val=`"phClr`"/></a:solidFill></a:ln><a:ln w=`"12700`"><a:solidFill><a:schemeClr val=`"phClr`"/></a:solidFill></a:ln><a:ln w=`"19050`"><a:solidFill><a:schemeClr val=`"phClr`"/></a:solidFill></a:ln></a:lnStyleLst>
      <a:effectStyleLst><a:effectStyle><a:effectLst/></a:effectStyle><a:effectStyle><a:effectLst/></a:effectStyle><a:effectStyle><a:effectLst/></a:effectStyle></a:effectStyleLst>
      <a:bgFillStyleLst><a:solidFill><a:schemeClr val=`"phClr`"/></a:solidFill><a:solidFill><a:schemeClr val=`"phClr`"/></a:solidFill><a:solidFill><a:schemeClr val=`"phClr`"/></a:solidFill></a:bgFillStyleLst>
    </a:fmtScheme>
  </a:themeElements>
</a:theme>"

AddZipEntry $archive "ppt/slideMasters/slideMaster1.xml" "<?xml version=`"1.0`" encoding=`"UTF-8`" standalone=`"yes`"?>
<p:sldMaster xmlns:a=`"http://schemas.openxmlformats.org/drawingml/2006/main`" xmlns:p=`"http://schemas.openxmlformats.org/presentationml/2006/main`" xmlns:r=`"http://schemas.openxmlformats.org/officeDocument/2006/relationships`">
  <p:cSld><p:bg><p:bgRef idx=`"1001`"><a:schemeClr val=`"bg1`"/></p:bgRef></p:bg>
  <p:spTree><p:nvGrpSpPr><p:cNvPr id=`"1`" name=`"`"/><p:cNvGrpSpPr/><p:nvPr/></p:nvGrpSpPr>
  <p:grpSpPr><a:xfrm><a:off x=`"0`" y=`"0`"/><a:ext cx=`"0`" cy=`"0`"/><a:chOff x=`"0`" y=`"0`"/><a:chExt cx=`"0`" cy=`"0`"/></a:xfrm></p:grpSpPr>
  </p:spTree></p:cSld>
  <p:txStyles><p:titleStyle><a:lstStyle/></p:titleStyle><p:bodyStyle><a:lstStyle/></p:bodyStyle><p:otherStyle><a:lstStyle/></p:otherStyle></p:txStyles>
</p:sldMaster>"

AddZipEntry $archive "ppt/slideMasters/_rels/slideMaster1.xml.rels" "<?xml version=`"1.0`" encoding=`"UTF-8`" standalone=`"yes`"?>
<Relationships xmlns=`"http://schemas.openxmlformats.org/package/2006/relationships`">
  <Relationship Id=`"rId1`" Type=`"http://schemas.openxmlformats.org/officeDocument/2006/relationships/slideLayout`" Target=`"../slideLayouts/slideLayout1.xml`"/>
  <Relationship Id=`"rId2`" Type=`"http://schemas.openxmlformats.org/officeDocument/2006/relationships/theme`" Target=`"../theme/theme1.xml`"/>
</Relationships>"

AddZipEntry $archive "ppt/slideLayouts/slideLayout1.xml" "<?xml version=`"1.0`" encoding=`"UTF-8`" standalone=`"yes`"?>
<p:sldLayout xmlns:a=`"http://schemas.openxmlformats.org/drawingml/2006/main`" xmlns:p=`"http://schemas.openxmlformats.org/presentationml/2006/main`" xmlns:r=`"http://schemas.openxmlformats.org/officeDocument/2006/relationships`" type=`"blank`" preserve=`"1`">
  <p:cSld name=`"Blank`"><p:spTree><p:nvGrpSpPr><p:cNvPr id=`"1`" name=`"`"/><p:cNvGrpSpPr/><p:nvPr/></p:nvGrpSpPr>
  <p:grpSpPr><a:xfrm><a:off x=`"0`" y=`"0`"/><a:ext cx=`"0`" cy=`"0`"/><a:chOff x=`"0`" y=`"0`"/><a:chExt cx=`"0`" cy=`"0`"/></a:xfrm></p:grpSpPr>
  </p:spTree></p:cSld>
</p:sldLayout>"

AddZipEntry $archive "ppt/slideLayouts/_rels/slideLayout1.xml.rels" "<?xml version=`"1.0`" encoding=`"UTF-8`" standalone=`"yes`"?>
<Relationships xmlns=`"http://schemas.openxmlformats.org/package/2006/relationships`">
  <Relationship Id=`"rId1`" Type=`"http://schemas.openxmlformats.org/officeDocument/2006/relationships/slideMaster`" Target=`"../slideMasters/slideMaster1.xml`"/>
</Relationships>"

for ($i = 0; $i -lt $allSlides.Count; $i++) {
    $n = $i + 1
    AddZipEntry $archive "ppt/slides/slide$n.xml" $allSlides[$i]
    AddZipEntry $archive "ppt/slides/_rels/slide$n.xml.rels" "<?xml version=`"1.0`" encoding=`"UTF-8`" standalone=`"yes`"?>
<Relationships xmlns=`"http://schemas.openxmlformats.org/package/2006/relationships`">
  <Relationship Id=`"rId1`" Type=`"http://schemas.openxmlformats.org/officeDocument/2006/relationships/slideLayout`" Target=`"../slideLayouts/slideLayout1.xml`"/>
</Relationships>"
}

$archive.Dispose()
$bytes = $ms.ToArray()
$ms.Dispose()
[System.IO.File]::WriteAllBytes($outPath, $bytes)
Write-Host "TAMAMLANDI: $outPath ($([math]::Round($bytes.Length/1024)) KB) | $($allSlides.Count) slayt"
