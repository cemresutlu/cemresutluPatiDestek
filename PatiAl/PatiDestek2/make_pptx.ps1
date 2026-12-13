# PatiDestek Sunum Olusturucu (Open XML / PPTX)
# Gereksinim: .NET 4.5+ (Windows'ta varsayilan olarak mevcuttur)

Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem

$outPath = "C:\Users\EXCALİBUR\OneDrive\Resimler\Ekler\Desktop\PatiDestek2\PatiDestek_Sunum.pptx"
if (Test-Path $outPath) { Remove-Item $outPath -Force }

# Renk paleti
$PRIMARY   = "FF6B35"   # turuncu
$ACCENT    = "4ECDC4"   # turkuaz
$DARK      = "1A1A2E"   # koyu lacivert
$DARKCARD  = "16213E"   # daha koyu
$WHITE     = "FFFFFF"
$LIGHT     = "F8F9FA"
$SUCCESS   = "2ECC71"
$DANGER    = "E74C3C"
$WARNING   = "F39C12"
$PURPLE    = "9B59B6"

# Slide boyutlari (19.05 cm x 10.71 cm = 16:9 widescreen, EMU)
$CX = 9144000   # 25.4 cm in EMU (1 cm = 360000 EMU)
$CY = 5143500   # 14.29 cm

# ----- Yardimci Fonksiyonlar -----

function Rgb2Hex($hex) { return $hex.TrimStart('#') }

function Make-SolidFill($color) {
    return "<a:solidFill><a:srgbClr val=`"$color`"/></a:solidFill>"
}

function Make-TextBox($x,$y,$cx,$cy,$text,$fontSize,$bold,$color,$align="l",$wrap="square",$fontFamily="Calibri") {
    $bval = if($bold) {"1"} else {"0"}
    return @"
<p:sp>
  <p:nvSpPr>
    <p:cNvPr id="10" name="tb"/>
    <p:cNvSpPr><a:spLocks noGrp="1"/></p:cNvSpPr>
    <p:nvPr/>
  </p:nvSpPr>
  <p:spPr>
    <a:xfrm><a:off x="$x" y="$y"/><a:ext cx="$cx" cy="$cy"/></a:xfrm>
    <a:prstGeom prst="rect"><a:avLst/></a:prstGeom>
    <a:noFill/>
  </p:spPr>
  <p:txBody>
    <a:bodyPr wrap="$wrap" lIns="91440" rIns="91440" tIns="45720" bIns="45720"/>
    <a:lstStyle/>
    <a:p>
      <a:pPr algn="$align"/>
      <a:r>
        <a:rPr lang="tr-TR" sz="$fontSize" b="$bval" dirty="0">
          <a:solidFill><a:srgbClr val="$color"/></a:solidFill>
          <a:latin typeface="$fontFamily"/>
        </a:rPr>
        <a:t>$text</a:t>
      </a:r>
    </a:p>
  </p:txBody>
</p:sp>
"@
}

function Make-MultilineTextBox($x,$y,$cx,$cy,$lines,$fontSize,$bold,$color,$align="l",$fontFamily="Calibri") {
    $bval = if($bold) {"1"} else {"0"}
    $paras = ""
    foreach ($line in $lines) {
        $paras += @"
<a:p>
  <a:pPr algn="$align" spc="-200"/>
  <a:r>
    <a:rPr lang="tr-TR" sz="$fontSize" b="$bval" dirty="0">
      <a:solidFill><a:srgbClr val="$color"/></a:solidFill>
      <a:latin typeface="$fontFamily"/>
    </a:rPr>
    <a:t>$line</a:t>
  </a:r>
</a:p>
"@
    }
    return @"
<p:sp>
  <p:nvSpPr>
    <p:cNvPr id="11" name="ml"/>
    <p:cNvSpPr><a:spLocks noGrp="1"/></p:cNvSpPr>
    <p:nvPr/>
  </p:nvSpPr>
  <p:spPr>
    <a:xfrm><a:off x="$x" y="$y"/><a:ext cx="$cx" cy="$cy"/></a:xfrm>
    <a:prstGeom prst="rect"><a:avLst/></a:prstGeom>
    <a:noFill/>
  </p:spPr>
  <p:txBody>
    <a:bodyPr wrap="square" lIns="91440" rIns="91440" tIns="45720" bIns="45720"/>
    <a:lstStyle/>
    $paras
  </p:txBody>
</p:sp>
"@
}

function Make-Rect($x,$y,$cx,$cy,$fillColor,$round=$false) {
    $geom = if($round) { "roundRect" } else { "rect" }
    $avlst = if($round) { '<a:avLst><a:gd name="adj" fmla="val 20000"/></a:avLst>' } else { '<a:avLst/>' }
    return @"
<p:sp>
  <p:nvSpPr>
    <p:cNvPr id="20" name="rect"/>
    <p:cNvSpPr><a:spLocks noGrp="1"/></p:cNvSpPr>
    <p:nvPr/>
  </p:nvSpPr>
  <p:spPr>
    <a:xfrm><a:off x="$x" y="$y"/><a:ext cx="$cx" cy="$cy"/></a:xfrm>
    <a:prstGeom prst="$geom">$avlst</a:prstGeom>
    <a:solidFill><a:srgbClr val="$fillColor"/></a:solidFill>
    <a:ln><a:noFill/></a:ln>
  </p:spPr>
  <p:txBody><a:bodyPr/><a:lstStyle/><a:p/></p:txBody>
</p:sp>
"@
}

function Make-RectBorder($x,$y,$cx,$cy,$fillColor,$borderColor,$borderWidth=12700) {
    return @"
<p:sp>
  <p:nvSpPr>
    <p:cNvPr id="21" name="rectb"/>
    <p:cNvSpPr><a:spLocks noGrp="1"/></p:cNvSpPr>
    <p:nvPr/>
  </p:nvSpPr>
  <p:spPr>
    <a:xfrm><a:off x="$x" y="$y"/><a:ext cx="$cx" cy="$cy"/></a:xfrm>
    <a:prstGeom prst="roundRect"><a:avLst><a:gd name="adj" fmla="val 10000"/></a:avLst></a:prstGeom>
    <a:solidFill><a:srgbClr val="$fillColor"/></a:solidFill>
    <a:ln w="$borderWidth"><a:solidFill><a:srgbClr val="$borderColor"/></a:solidFill></a:ln>
  </p:spPr>
  <p:txBody><a:bodyPr/><a:lstStyle/><a:p/></p:txBody>
</p:sp>
"@
}

function Make-SlideXml($spTree) {
    return @"
<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<p:sld xmlns:a="http://schemas.openxmlformats.org/drawingml/2006/main"
       xmlns:p="http://schemas.openxmlformats.org/presentationml/2006/main"
       xmlns:r="http://schemas.openxmlformats.org/officeDocument/2006/relationships">
  <p:cSld>
    <p:spTree>
      <p:nvGrpSpPr>
        <p:cNvPr id="1" name=""/>
        <p:cNvGrpSpPr/>
        <p:nvPr/>
      </p:nvGrpSpPr>
      <p:grpSpPr>
        <a:xfrm><a:off x="0" y="0"/><a:ext cx="$CX" cy="$CY"/><a:chOff x="0" y="0"/><a:chExt cx="$CX" cy="$CY"/></a:xfrm>
      </p:grpSpPr>
      $spTree
    </p:spTree>
  </p:cSld>
</p:sld>
"@
}

# =========================================================
# SLIDE TANITIMI
# =========================================================
# Slide 1: Kapak
# Slide 2: Proje Ozeti & Problem
# Slide 3: Cozum Yaklasimlari
# Slide 4: Ana Sayfa Arayuzu
# Slide 5: Pati Haritasi Arayuzu
# Slide 6: Hayvan Kayit Formu
# Slide 7: QR Kupe Dijital Kimlik Karti
# Slide 8: Acil Yardim Bildirimi
# Slide 9: Mutlu Sonlar & Basari Hikayeleri
# Slide 10: Mevcut Durum & Yol Haritasi

$slides = @()

# =========================================================
# SLIDE 1: KAPAK
# =========================================================
$s1 = ""
# Arkaplan - tam siyah lacivert
$s1 += Make-Rect 0 0 $CX $CY $DARK
# Sol renkli serit
$s1 += Make-Rect 0 0 548000 $CY $PRIMARY
# Sag ust dekoratif daire (efekt)
$s1 += Make-Rect 7200000 (-300000) 2500000 2500000 "2A2A5E"
# Buyuk baslik
$s1 += Make-TextBox 700000 500000 7800000 900000 "PatiDestek" 8000 $true $WHITE "l" "square" "Calibri"
$s1 += Make-TextBox 700000 1350000 7800000 600000 "Sokak Hayvanları İçin Dijital Destek Platformu" 2800 $false $ACCENT "l"
# Pati ikonu (metin)
$s1 += Make-TextBox 700000 2050000 400000 400000 "🐾" 2800 $false $WHITE "l"
# Alt aciklama
$s1 += Make-MultilineTextBox 700000 2050000 7000000 1800000 @(
    "  QR Küpe & Tasma ile Dijital Sağlık Takibi",
    "  İnteraktif Harita & Canlı Konum",
    "  Acil Yardım Bildirim Sistemi",
    "  Sahiplendirme & Mutlu Sonlar"
) 1800 $false "BBBBDD" "l"
# Alt bilgi satiri
$s1 += Make-Rect 0 ($CY - 220000) $CX 220000 "11112A"
$s1 += Make-TextBox 700000 ($CY - 200000) 5000000 200000 "Isparta  |  2026  |  Sosyal Sorumluluk Projesi" 1200 $false "8888AA" "l"
$s1 += Make-TextBox 6000000 ($CY - 200000) 3000000 200000 "patidestek.local" 1200 $false $PRIMARY "r"
$slides += $s1

# =========================================================
# SLIDE 2: PROBLEM & COZUM
# =========================================================
$s2 = ""
$s2 += Make-Rect 0 0 $CX $CY "0F1626"
# Baslik barı
$s2 += Make-Rect 0 0 $CX 700000 "1A2744"
$s2 += Make-TextBox 300000 180000 8500000 380000 "🔍  Problem & Çözüm Yaklaşımı" 2800 $true $WHITE "l"
# Problem kutusu (sol)
$s2 += Make-RectBorder 200000 850000 4000000 3800000 "1E1E3A" $DANGER 25400
$s2 += Make-TextBox 350000 950000 3600000 300000 "🚨  Mevcut Problem" 1800 $true $DANGER "l"
$s2 += Make-MultilineTextBox 350000 1300000 3600000 3200000 @(
    "• Sokak hayvanlarının kaydı yok",
    "  herhangi bir takip mekanizması",
    "  bulunmuyor.",
    "",
    "• Aşı/kısırlaştırma bilgileri",
    "  dağınık, erişilemiyor.",
    "",
    "• Acil durumlarda",
    "  koordinasyon eksikliği yaşanıyor.",
    "",
    "• Vatandaşlar yardım etmek",
    "  istese de nereden başlayacağını",
    "  bilemiyor."
) 1400 $false "DDDDEE" "l"

# Cozum kutusu (sag)
$s2 += Make-RectBorder 4500000 850000 4400000 3800000 "1E1E3A" $SUCCESS 25400
$s2 += Make-TextBox 4650000 950000 3800000 300000 "✅  PatiDestek Çözümü" 1800 $true $SUCCESS "l"
$s2 += Make-MultilineTextBox 4650000 1300000 4000000 3200000 @(
    "• QR kodlu dijital küpe/tasma",
    "  ile her hayvanın kimliği ve",
    "  sağlık karnesi cebinizde.",
    "",
    "• Leaflet.js tabanlı interaktif",
    "  harita ile canlı konum takibi.",
    "",
    "• Tek tıkla acil yardım bildirimi",
    "  ve gönüllü koordinasyonu.",
    "",
    "• Vatandaşlar anlık gözlem",
    "  ekleyerek sistemi besliyor."
) 1400 $false "DDDDEE" "l"
$slides += $s2

# =========================================================
# SLIDE 3: SISTEM ISLEYISI
# =========================================================
$s3 = ""
$s3 += Make-Rect 0 0 $CX $CY "0F1626"
$s3 += Make-Rect 0 0 $CX 700000 "1A2744"
$s3 += Make-TextBox 300000 180000 8500000 380000 "⚙️  Sistemin İşleyişi" 2800 $true $WHITE "l"
# Adim kutulari (5 adim yatay)
$stepW = 1600000
$stepH = 2800000
$stepY = 950000
$stepColors = @($PRIMARY, $ACCENT, $SUCCESS, $WARNING, $PURPLE)
$stepIcons =  @("🏷️", "📋", "🗺️", "🚨", "❤️")
$stepTitles = @("QR Küpe", "Kayıt", "Harita", "Acil", "Sahiplendirme")
$stepDescs =  @(
    "Hayvana QR küpe / tasma takılır. Benzersiz TR-PATI kodu üretilir.",
    "Aşı, kısırlaştırma, sağlık bilgileri forma girilir, localStorage'a kaydedilir.",
    "Konum pin olarak Leaflet haritasına düşer. Vatandaşlar haritada görür.",
    "Yardım bildirimi oluşturulur. Bildirimler listede canlı görünür.",
    "Yuva arayan hayvanlar listelenir; sahiplendirme talebi iletilir."
)
for ($i = 0; $i -lt 5; $i++) {
    $sx = 200000 + $i * ($stepW + 100000)
    $sc = $stepColors[$i]
    $s3 += Make-RectBorder $sx $stepY $stepW $stepH "1E2A40" $sc 20000
    $s3 += Make-TextBox ($sx+100000) ($stepY+100000) ($stepW-200000) 500000 "$($stepIcons[$i])  $($stepTitles[$i])" 1600 $true $sc "l"
    $s3 += Make-MultilineTextBox ($sx+100000) ($stepY+620000) ($stepW-200000) ($stepH-700000) ($stepDescs[$i] -split "\.(?=\s)") 1100 $false "CCCCDD" "l"
    # Baglanti oku (son hariç)
    if ($i -lt 4) {
        $arrowX = $sx + $stepW + 10000
        $arrowY = $stepY + $stepH/2 - 100000
        $s3 += Make-TextBox $arrowX $arrowY 90000 200000 "→" 1600 $true $sc "c"
    }
}
$slides += $s3

# =========================================================
# SLIDE 4: ANA SAYFA ARAYUZU
# =========================================================
$s4 = ""
$s4 += Make-Rect 0 0 $CX $CY "0F1626"
$s4 += Make-Rect 0 0 $CX 700000 "1A2744"
$s4 += Make-TextBox 300000 180000 7000000 380000 "🖥️  Arayüz #1 — Ana Sayfa & İstatistikler" 2800 $true $WHITE "l"
$s4 += Make-TextBox 7200000 180000 1800000 380000 "Ana Sayfa" 1400 $false $ACCENT "r"

# Mock navbar
$s4 += Make-Rect 200000 800000 8700000 350000 "1A2744"
$s4 += Make-TextBox 350000 870000 1500000 220000 "🐾 PatiDestek" 1400 $true $PRIMARY "l"
$s4 += Make-TextBox 1900000 870000 5500000 220000 "Ana Sayfa   Pati Haritası   Hayvanlarımız   Hayvan Ekle   Acil Yardım   Mutlu Sonlar" 1000 $false "AAAACC" "l"
$s4 += Make-TextBox 7600000 870000 800000 220000 "🌙  Acil Hatlar" 1000 $false $ACCENT "r"

# Hero bolumu
$s4 += Make-Rect 200000 1200000 4500000 2200000 "16213E"
$s4 += Make-TextBox 400000 1250000 2000000 350000 "📡 DİJİTAL QR KÜPE SİSTEMİ" 900 $false $ACCENT "l"
$s4 += Make-TextBox 400000 1550000 4000000 500000 "Onların Dünyasını" 2200 $true $WHITE "l"
$s4 += Make-TextBox 400000 1950000 4000000 500000 "Birlikte Güzelleştirelim!" 2200 $true $PRIMARY "l"
$s4 += Make-TextBox 400000 2450000 4000000 350000 "QR tasma & küpeyle sağlık geçmişi, harita takibi, acil yardım!" 1100 $false "AAAACC" "l"
# Hero butonlar
$s4 += Make-RectBorder 400000 2850000 1500000 280000 $PRIMARY $PRIMARY 0
$s4 += Make-TextBox 450000 2880000 1400000 220000 "🐾 Hayvanlarımızı Gör" 900 $true $WHITE "l"
$s4 += Make-RectBorder 1980000 2850000 1300000 280000 "1E3A5F" $ACCENT 15000
$s4 += Make-TextBox 2030000 2880000 1200000 220000 "🗺️ Canlı Harita" 900 $false $ACCENT "l"
$s4 += Make-RectBorder 3360000 2850000 1200000 280000 "3A1E1E" $DANGER 15000
$s4 += Make-TextBox 3410000 2880000 1100000 220000 "🚨 Yardım Bildir" 900 $false $DANGER "l"

# Hero gorsel kart (sag)
$s4 += Make-RectBorder 4900000 1200000 3900000 2200000 "1E3050" $ACCENT 20000
$s4 += Make-TextBox 5100000 1350000 3500000 400000 "🐾" 3000 $false $PRIMARY "c"
$s4 += Make-TextBox 5100000 1750000 3500000 300000 "Akıllı QR Küpe ile Güvende!" 1600 $true $WHITE "c"
$s4 += Make-TextBox 5100000 2050000 3500000 300000 "Tasmadaki QR kodu tara, sağlık" 1100 $false "AAAACC" "c"
$s4 += Make-TextBox 5100000 2300000 3500000 300000 "geçmişini gör ve anında gözlem ekle." 1100 $false "AAAACC" "c"

# Istatistik kartlari
$statColors = @("FF6B35","E74C3C","9B59B6","4ECDC4","2ECC71")
$statIcons =  @("🐾","⚠️","🐱","🐶","🏡")
$statLabels = @("Kayıtlı","Yardım","Kedi","Köpek","Yuva Arayan")
$statVals   = @("47","12","28","19","8")
for ($i = 0; $i -lt 5; $i++) {
    $sx = 200000 + $i * 1740000
    $s4 += Make-RectBorder $sx 3600000 1600000 1250000 "16213E" $statColors[$i] 18000
    $s4 += Make-TextBox ($sx+100000) 3680000 1400000 300000 $statIcons[$i] 2000 $false $statColors[$i] "c"
    $s4 += Make-TextBox ($sx+100000) 3980000 1400000 350000 $statVals[$i] 2400 $true $WHITE "c"
    $s4 += Make-TextBox ($sx+100000) 4320000 1400000 250000 $statLabels[$i] 1000 $false "AAAACC" "c"
}
$slides += $s4

# =========================================================
# SLIDE 5: PATI HARITASI
# =========================================================
$s5 = ""
$s5 += Make-Rect 0 0 $CX $CY "0F1626"
$s5 += Make-Rect 0 0 $CX 700000 "1A2744"
$s5 += Make-TextBox 300000 180000 7000000 380000 "🗺️  Arayüz #2 — İnteraktif Pati Haritası" 2800 $true $WHITE "l"
$s5 += Make-TextBox 7200000 180000 1800000 380000 "Pati Haritası" 1400 $false $ACCENT "r"

# Harita arkaplan (OpenStreetMap benzeri)
$s5 += Make-Rect 200000 800000 8700000 4000000 "2A3F50"
# Harita ızgarası (simule)
for ($gi = 0; $gi -lt 8; $gi++) {
    $gx = 200000 + $gi * 1100000
    $s5 += Make-Rect $gx 800000 8000 4000000 "333355"
}
for ($gi = 0; $gi -lt 5; $gi++) {
    $gy = 800000 + $gi * 820000
    $s5 += Make-Rect 200000 $gy 8700000 8000 "333355"
}

# Filtre barı (harita ustu)
$s5 += Make-Rect 200000 800000 8700000 300000 "11223344"
$s5 += Make-RectBorder 350000 830000 900000 240000 $PRIMARY $PRIMARY 0
$s5 += Make-TextBox 380000 848000 840000 200000 "⬛ Tümü" 1000 $true $WHITE "l"
$s5 += Make-RectBorder 1300000 830000 1300000 240000 "1E3050" $ACCENT 15000
$s5 += Make-TextBox 1330000 848000 1240000 200000 "🐾 Hayvan Kayıtları" 1000 $false $ACCENT "l"
$s5 += Make-RectBorder 2660000 830000 1400000 240000 "3A1E1E" $DANGER 15000
$s5 += Make-TextBox 2690000 848000 1340000 200000 "⚠️ Acil Bildirimler" 1000 $false $DANGER "l"
# Uydu/Sokak secenek
$s5 += Make-RectBorder 7000000 830000 800000 240000 "1E3A5F" $ACCENT 15000
$s5 += Make-TextBox 7050000 848000 700000 200000 "🗺️ Sokak" 1000 $true $ACCENT "l"
$s5 += Make-RectBorder 7860000 830000 850000 240000 "1E1E3A" "777799" 15000
$s5 += Make-TextBox 7910000 848000 790000 200000 "🛰️ Uydu" 1000 $false "AAAACC" "l"

# Harita pinleri (hayvan)
$pins = @(
    @{x=1200000;y=1800000;c=$SUCCESS;t="🐱 Pamuk";s="Sokak Sakini"},
    @{x=2800000;y=2200000;c=$PRIMARY;t="🐶 Bobi";s="Yuva Arayan"},
    @{x=4500000;y=1600000;c=$DANGER;t="🐱 Tekir";s="Acil Tedavi"},
    @{x=6200000;y=2500000;c=$WARNING;t="🐶 Karabaş";s="Kayıp"},
    @{x=3800000;y=3000000;c=$ACCENT;t="🐱 Minnoş";s="Sokak Sakini"},
    @{x=7500000;y=1900000;c=$SUCCESS;t="🐶 Çomar";s="Yuva Arayan"},
    @{x=1800000;y=3200000;c=$DANGER;t="⚠️ Acil";s="Yaralı hayvan"}
)
foreach ($pin in $pins) {
    $s5 += Make-Rect ($pin.x - 150000) ($pin.y - 400000) 300000 400000 $pin.c
    $s5 += Make-TextBox ($pin.x - 400000) ($pin.y - 700000) 1000000 350000 $pin.t 900 $true $WHITE "c"
}

# Popup bilgi kutusu (saga)
$s5 += Make-RectBorder 6800000 1500000 2000000 2200000 "1A2744" $ACCENT 25400
$s5 += Make-TextBox 6950000 1600000 1700000 300000 "📌 Pamuk" 1600 $true $WHITE "l"
$s5 += Make-TextBox 6950000 1900000 1700000 220000 "🐱 Kedi  |  Dişi" 1100 $false "AAAACC" "l"
$s5 += Make-TextBox 6950000 2100000 1700000 220000 "💉 Aşıları Tam" 1100 $false $SUCCESS "l"
$s5 += Make-TextBox 6950000 2300000 1700000 220000 "✂️ Kısırlaştırıldı" 1100 $false $SUCCESS "l"
$s5 += Make-TextBox 6950000 2500000 1700000 220000 "📍 Isparta Merkez" 1100 $false $ACCENT "l"
$s5 += Make-RectBorder 6950000 2750000 1500000 240000 $PRIMARY $PRIMARY 0
$s5 += Make-TextBox 7000000 2770000 1400000 200000 "🔍 Profili Görüntüle" 1000 $true $WHITE "l"

# Canlı konum butonu
$s5 += Make-RectBorder 4000000 4500000 2000000 280000 "1E3050" $ACCENT 20000
$s5 += Make-TextBox 4100000 4530000 1800000 220000 "📍 Canlı Konumuma Odaklan" 1000 $false $ACCENT "l"
$slides += $s5

# =========================================================
# SLIDE 6: HAYVAN KAYIT FORMU
# =========================================================
$s6 = ""
$s6 += Make-Rect 0 0 $CX $CY "0F1626"
$s6 += Make-Rect 0 0 $CX 700000 "1A2744"
$s6 += Make-TextBox 300000 180000 7000000 380000 "📝  Arayüz #3 — Hayvan Kayıt & QR Küpe Formu" 2800 $true $WHITE "l"
$s6 += Make-TextBox 7200000 180000 1800000 380000 "Kayıt Formu" 1400 $false $PRIMARY "r"

# Form kartı
$s6 += Make-RectBorder 200000 800000 5400000 4000000 "16213E" "2A3A5A" 20000
$s6 += Make-TextBox 400000 870000 4800000 350000 "📝 Yeni Hayvan & Dijital Küpe Kaydı Oluştur" 1800 $true $WHITE "l"

# Form alanlari
$fields = @(
    @{label="🏷️ Hayvanın Adı";   val="Pamuk"},
    @{label="🐾 Hayvan Türü";    val="🐱 Kedi"},
    @{label="📡 Küpe / Tasma No"; val="TR-PATI-32-0047  [✨ Üret]"},
    @{label="🎨 Renk & Özellik"; val="Beyaz, sol kulağı hafif çentikli"},
    @{label="✂️ Kısırlaştırma";  val="✅ Evet (Kısırlaştırıldı)"},
    @{label="💉 Aşı Durumu";     val="💉 Aşıları Tam (Kuduz/Karma)"},
    @{label="💚 Sağlık Durumu";  val="🟢 Sağlıklı & Neşeli"},
    @{label="🏷️ Platform Durumu"; val="🔵 Sokak Sakini (Besleniyor)"}
)
$fRow = 0
$fCol = 0
for ($i = 0; $i -lt $fields.Count; $i++) {
    $fCol = $i % 2
    $fRow = [math]::Floor($i / 2)
    $fx = 350000 + $fCol * 2600000
    $fy = 1300000 + $fRow * 700000
    $s6 += Make-Rect $fx $fy 2400000 180000 "0D1526"
    $s6 += Make-TextBox $fx ($fy - 160000) 2400000 180000 $fields[$i].label 900 $false "9999BB" "l"
    $s6 += Make-TextBox ($fx + 50000) ($fy + 10000) 2300000 160000 $fields[$i].val 900 $true $WHITE "l"
}

# Konum alani
$s6 += Make-TextBox 350000 4000000 2400000 180000 "📍 Bulunduğu Konum / Mahalle" 900 $false "9999BB" "l"
$s6 += Make-Rect 350000 4170000 4800000 180000 "0D1526"
$s6 += Make-TextBox 400000 4180000 3600000 160000 "Isparta Merkez, Atatürk Caddesi yakını" 900 $true $WHITE "l"
$s6 += Make-RectBorder 4200000 4150000 1100000 220000 $ACCENT $ACCENT 0
$s6 += Make-TextBox 4250000 4170000 1000000 180000 "📍 Konumumu Al" 900 $true $WHITE "l"

# Kaydet butonu
$s6 += Make-Rect 350000 4500000 5050000 320000 $PRIMARY
$s6 += Make-TextBox 400000 4530000 4950000 260000 "🛡️ 🐾  Dostumuzu & QR Küpesini Kaydet" 1600 $true $WHITE "c"

# Sag taraf - foto yukleme + aciklama
$s6 += Make-RectBorder 5800000 800000 3100000 2200000 "16213E" "2A3A5A" 20000
$s6 += Make-TextBox 6000000 870000 2700000 300000 "📷 Fotoğraf Yükle" 1400 $true $WHITE "l"
$s6 += Make-Rect 5900000 1200000 3100000 1600000 "0D1526"
$s6 += Make-TextBox 6200000 1700000 2500000 500000 "☁️" 3000 $false "444466" "c"
$s6 += Make-TextBox 5900000 2050000 3100000 250000 "Fotoğraf seçmek için tıkla veya sürükle" 1000 $false "666688" "c"
$s6 += Make-TextBox 5900000 2300000 3100000 200000 "Maks. 5 MB · Otomatik optimize edilir" 900 $false "555577" "c"

# Aciklama alani (sag alt)
$s6 += Make-RectBorder 5800000 3100000 3100000 1400000 "16213E" "2A3A5A" 20000
$s6 += Make-TextBox 6000000 3170000 2700000 300000 "💬 Ekstra Açıklama / Hikayesi" 1400 $true $WHITE "l"
$s6 += Make-Rect 5900000 3500000 3100000 850000 "0D1526"
$s6 += Make-TextBox 5950000 3530000 3000000 800000 "Aşı geçmişi, huyu, beslenme durumu veya vatandaşlar için özel bir not..." 900 $false "666688" "l"
$slides += $s6

# =========================================================
# SLIDE 7: QR KUPE DIJITAL KIMLIK KARTI
# =========================================================
$s7 = ""
$s7 += Make-Rect 0 0 $CX $CY "0F1626"
$s7 += Make-Rect 0 0 $CX 700000 "1A2744"
$s7 += Make-TextBox 300000 180000 7000000 380000 "📡  Arayüz #4 — QR Küpe & Dijital Sağlık Karnesi" 2800 $true $WHITE "l"
$s7 += Make-TextBox 7200000 180000 1800000 380000 "QR Kimlik" 1400 $false $ACCENT "r"

# Sol: Tasma etiketi karti (basilabilir)
$s7 += Make-RectBorder 200000 800000 4400000 4000000 "1E2A40" $PRIMARY 30000
$s7 += Make-Rect 200000 800000 4400000 350000 $PRIMARY
$s7 += Make-TextBox 400000 850000 2500000 260000 "🐾 PATİDESTEK KORUMASINDA" 1200 $true $WHITE "l"
$s7 += Make-TextBox 3200000 850000 1200000 260000 "🐱 KEDİ" 1200 $true "FFEECC" "r"

# QR kod simülasyonu (sol)
$s7 += Make-Rect 500000 1250000 1500000 1500000 $WHITE
# Küçük QR hücreleri
for ($qi = 0; $qi -lt 5; $qi++) {
    for ($qj = 0; $qj -lt 5; $qj++) {
        $rnd = ($qi * 7 + $qj * 3) % 3
        if ($rnd -ne 1) {
            $s7 += Make-Rect (550000 + $qi*270000) (1300000 + $qj*270000) 240000 240000 $DARK
        }
    }
}
$s7 += Make-TextBox 530000 2820000 1440000 200000 "KAMERAYLA TARA" 900 $true $DARK "c"

# Hayvan foto (sag ust)
$s7 += Make-Rect 2200000 1250000 2200000 1500000 "2A3F50"
$s7 += Make-TextBox 2200000 1700000 2200000 500000 "🐱" 4000 $false "AAAACC" "c"

# Bilgi alani
$s7 += Make-TextBox 350000 2900000 4000000 350000 "Pamuk" 2400 $true $WHITE "c"
$s7 += Make-Rect 400000 3250000 3900000 60000 $PRIMARY
$s7 += Make-TextBox 400000 3330000 1500000 220000 "KÜPE/ÇİP NO:" 1000 $false "AAAACC" "l"
$s7 += Make-TextBox 1950000 3330000 2200000 220000 "TR-PATI-32-0047" 1000 $true $ACCENT "l"
$s7 += Make-TextBox 400000 3580000 3900000 400000 "Bu hayvan PatiDestek sistemine kayıtlıdır. Aşı ve sağlık geçmişini görmek için QR kodu okutunuz." 900 $false "AAAACC" "l"

# Aksiyon butonlari
$s7 += Make-RectBorder 400000 4100000 1900000 280000 $PRIMARY $PRIMARY 0
$s7 += Make-TextBox 450000 4130000 1800000 220000 "🖨️ Tasma Etiketini Yazdır" 900 $true $WHITE "l"
$s7 += Make-RectBorder 2400000 4100000 1900000 280000 "1E3050" $ACCENT 15000
$s7 += Make-TextBox 2450000 4130000 1800000 220000 "📋 Dijital Profili Aç" 900 $false $ACCENT "l"

# Sag: Dijital Saglik Karnesi (profil modal)
$s7 += Make-RectBorder 4800000 800000 4100000 4000000 "16213E" "2A3A5A" 20000
$s7 += Make-TextBox 5000000 870000 3700000 350000 "📋 Dijital Sağlık Karnesi" 1800 $true $WHITE "l"
# Profil ozet
$s7 += Make-Rect 4950000 1250000 1600000 1200000 "2A3F50"
$s7 += Make-TextBox 4950000 1600000 1600000 500000 "🐱" 3000 $false "AAAACC" "c"
# Saglik bilgileri
$karneItems = @(
    @{icon="✂️";label="Kısırlaştırma";val="Evet";c=$SUCCESS},
    @{icon="💉";label="Aşı Durumu";val="Aşıları Tam";c=$SUCCESS},
    @{icon="💚";label="Sağlık";val="Sağlıklı & Neşeli";c=$SUCCESS},
    @{icon="📍";label="Konum";val="Isparta Merkez";c=$ACCENT},
    @{icon="🏷️";label="Durum";val="Sokak Sakini";c=$ACCENT}
)
for ($ki = 0; $ki -lt $karneItems.Count; $ki++) {
    $ky = 1300000 + $ki * 500000
    $s7 += Make-TextBox 6700000 $ky 2000000 220000 "$($karneItems[$ki].icon) $($karneItems[$ki].label)" 1000 $false "9999BB" "l"
    $s7 += Make-TextBox 6700000 ($ky+220000) 2000000 240000 $karneItems[$ki].val 1200 $true $karneItems[$ki].c "l"
}
# Vatandas aksiyonlar
$s7 += Make-RectBorder 4950000 3900000 1750000 280000 "3A1E1E" $DANGER 20000
$s7 += Make-TextBox 5000000 3930000 1650000 220000 "🚨 Kayıp Bildir" 900 $false $DANGER "l"
$s7 += Make-RectBorder 6800000 3900000 1900000 280000 "1E3A5F" $ACCENT 20000
$s7 += Make-TextBox 6850000 3930000 1800000 220000 "👀 Gözlem Ekle" 900 $false $ACCENT "l"
$slides += $s7

# =========================================================
# SLIDE 8: ACIL YARDIM BILDIRIMI
# =========================================================
$s8 = ""
$s8 += Make-Rect 0 0 $CX $CY "0F1626"
$s8 += Make-Rect 0 0 $CX 700000 "1A2744"
$s8 += Make-TextBox 300000 180000 7000000 380000 "🚨  Arayüz #5 — Acil Yardım Bildirimi" 2800 $true $WHITE "l"
$s8 += Make-TextBox 7200000 180000 1800000 380000 "Acil Yardım" 1400 $false $DANGER "r"

# Sol: Bildirim formu
$s8 += Make-RectBorder 200000 800000 4400000 4000000 "16213E" $DANGER 25400
$s8 += Make-TextBox 400000 870000 3800000 350000 "⚠️ Yeni Bildirim Oluştur" 1800 $true $DANGER "l"

$yardimFields = @(
    @{label="🐾 Hayvan Türü";val="🐱 Kedi"},
    @{label="🤲 İhtiyaç Türü";val="🚨 Yaralı / Acil Müdahale"},
    @{label="📍 Bulunduğu Konum";val="Isparta, Çünür Mahallesi Parkı"}
)
for ($i = 0; $i -lt $yardimFields.Count; $i++) {
    $fy = 1300000 + $i * 700000
    $s8 += Make-TextBox 400000 $fy 3800000 200000 $yardimFields[$i].label 900 $false "9999BB" "l"
    $s8 += Make-Rect 400000 ($fy+200000) 3800000 220000 "0D1526"
    $s8 += Make-TextBox 450000 ($fy+215000) 3700000 190000 $yardimFields[$i].val 1000 $true $WHITE "l"
}
$s8 += Make-TextBox 400000 3300000 3800000 200000 "📝 Durum Detayı / Aciliyet" 900 $false "9999BB" "l"
$s8 += Make-Rect 400000 3500000 3800000 450000 "0D1526"
$s8 += Make-TextBox 450000 3530000 3700000 400000 "Sağ ön bacağında derin yara mevcut, yerde yatıyor, hareket edemiyor. Acil müdahale gerekiyor!" 900 $false "CCCCDD" "l"
$s8 += Make-Rect 400000 4100000 3800000 320000 $DANGER
$s8 += Make-TextBox 450000 4130000 3700000 260000 "📢 Bildirimi Yayınla" 1800 $true $WHITE "c"

# Sag: Acil rehber + aktif bildirimler
$s8 += Make-RectBorder 4800000 800000 4100000 1800000 "1E1A1A" "CC2222" 20000
$s8 += Make-TextBox 5000000 870000 3700000 300000 "🚑 Acil Durum İletişim Rehberi" 1600 $true $DANGER "l"
$agilNos = @(
    @{no="112 HAYDİ";desc="Hayvan Durum İzleme (Emniyet)"},
    @{no="153 Beyaz Masa";desc="Belediye Hayvan Barınağı"},
    @{no="Nöbetçi Vet.";desc="Isparta / Yerel 7/24 Klinikler"}
)
for ($i = 0; $i -lt $agilNos.Count; $i++) {
    $ay = 1200000 + $i * 450000
    $s8 += Make-Rect 4950000 $ay 150000 300000 $DANGER
    $s8 += Make-TextBox 5150000 ($ay+30000) 2000000 200000 $agilNos[$i].no 1200 $true $WHITE "l"
    $s8 += Make-TextBox 5150000 ($ay+230000) 2000000 180000 $agilNos[$i].desc 900 $false "AAAACC" "l"
    $s8 += Make-RectBorder 7700000 ($ay+30000) 900000 240000 $SUCCESS $SUCCESS 0
    $s8 += Make-TextBox 7750000 ($ay+55000) 800000 190000 "📞 Ara" 1000 $true $WHITE "c"
}

# Aktif bildirimler listesi
$s8 += Make-TextBox 4800000 2700000 3800000 300000 "📋 Aktif Yardım Bildirimleri" 1600 $true $WHITE "l"
$bildList = @(
    @{tip="🚨 Yaralı";hay="Kedi";konum="Çünür Parkı";sure="2 dk";c=$DANGER},
    @{tip="🥣 Mama";hay="Köpek";konum="Atatürk Cad.";sure="15 dk";c=$WARNING},
    @{tip="🍼 Yavru";hay="Kedi Yavrusu";konum="Isparta Merkez";sure="1 sa";c=$PURPLE},
    @{tip="🏠 Barınma";hay="Köpek";konum="Hükümet Mah.";sure="3 sa";c=$ACCENT}
)
for ($i = 0; $i -lt $bildList.Count; $i++) {
    $by = 3100000 + $i * 450000
    $s8 += Make-RectBorder 4800000 $by 4100000 400000 "1A2030" $bildList[$i].c 15000
    $s8 += Make-Rect 4800000 $by 180000 400000 $bildList[$i].c
    $s8 += Make-TextBox 5050000 ($by+40000) 2000000 200000 "$($bildList[$i].tip) — $($bildList[$i].hay)" 1100 $true $WHITE "l"
    $s8 += Make-TextBox 5050000 ($by+230000) 2000000 180000 "📍 $($bildList[$i].konum)" 900 $false "AAAACC" "l"
    $s8 += Make-TextBox 7700000 ($by+100000) 1000000 200000 "⏱️ $($bildList[$i].sure)" 1000 $false "888899" "r"
}
$slides += $s8

# =========================================================
# SLIDE 9: MUTLU SONLAR
# =========================================================
$s9 = ""
$s9 += Make-Rect 0 0 $CX $CY "0F1626"
$s9 += Make-Rect 0 0 $CX 700000 "1A2744"
$s9 += Make-TextBox 300000 180000 7000000 380000 "💖  Arayüz #6 — Mutlu Sonlar & Başarı Hikayeleri" 2800 $true $WHITE "l"
$s9 += Make-TextBox 7200000 180000 1800000 380000 "Mutlu Sonlar" 1400 $false "FF69B4" "r"

$hikayeler = @(
    @{
        emoji="🐕"
        name="Şanslı'nın Yeni Hayatı"
        tag="🏡 Yuva Buldu"
        tagColor=$SUCCESS
        tarih="Şubat 2026"
        text="Ayağı kırık halde yol kenarında bulunan Şanslı, platformumuzdaki bildirim sayesinde 1 saatte kliniğe ulaştırıldı. Şimdi sevgi dolu bir ailesi var!"
    },
    @{
        emoji="🐱"
        name="Pamuk Artık Koşabiliyor"
        tag="🩺 Tamamen İyileşti"
        tagColor=$ACCENT
        tarih="Ocak 2026"
        text="Göz enfeksiyonu sebebiyle görme yetisini kaybetmek üzere olan Pamuk, gönüllü veterinerlerimizin tedavisiyle sağlığına kavuştu."
    },
    @{
        emoji="🐶"
        name="Bobi'nin Bahçeli Yuvası"
        tag="🏡 Sahiplenildi"
        tagColor="FF69B4"
        tarih="Mart 2026"
        text="Kış soğuğunda aç ve yalnız kalan Bobi, PatiDestek üzerinden görüldü ve ertesi gün sıcak yuvasına kavuştu. Artık her gün kuyruk sallıyor."
    }
)
for ($i = 0; $i -lt $hikayeler.Count; $i++) {
    $hx = 200000 + $i * 2970000
    $h = $hikayeler[$i]
    $s9 += Make-RectBorder $hx 800000 2800000 4000000 "16213E" "2A3A5A" 20000
    # Resim alani
    $s9 += Make-Rect $hx 800000 2800000 1800000 "2A3F50"
    $s9 += Make-TextBox $hx 1200000 2800000 800000 $h.emoji 5000 $false "AAAACC" "c"
    # Etiket
    $s9 += Make-Rect ($hx+100000) ($hx/100+1900000) 1600000 240000 $h.tagColor
    # (etiket pozisyonu sabit)
    $tagY = 2300000
    $s9 += Make-Rect ($hx+100000) $tagY 1600000 240000 $h.tagColor
    $s9 += Make-TextBox ($hx+150000) ($tagY+20000) 1500000 200000 $h.tag 1000 $true $WHITE "l"
    $s9 += Make-TextBox ($hx+100000) 2600000 2600000 350000 $h.name 1600 $true $WHITE "l"
    $s9 += Make-MultilineTextBox ($hx+100000) 2980000 2600000 1400000 @($h.text) 1100 $false "BBBBDD" "l"
    $s9 += Make-TextBox ($hx+100000) 4450000 2600000 250000 "📅 $($h.tarih)" 1000 $false "777799" "l"
}

# Alt bilgi
$s9 += Make-Rect 0 ($CY - 300000) $CX 300000 "1A2744"
$s9 += Make-TextBox 300000 ($CY - 270000) 8500000 240000 "💡  Bu başarı hikayeleri, PatiDestek platformu üzerinden gerçekleştirilen bildirimler ve gönüllü koordinasyonu sayesinde mümkün olmuştur." 1000 $false "AAAACC" "c"
$slides += $s9

# =========================================================
# SLIDE 10: MEVCUT DURUM & YOL HARITASI
# =========================================================
$s10 = ""
$s10 += Make-Rect 0 0 $CX $CY "0F1626"
$s10 += Make-Rect 0 0 $CX 700000 "1A2744"
$s10 += Make-TextBox 300000 180000 7000000 380000 "📊  Mevcut Durum & Yol Haritası" 2800 $true $WHITE "l"

# Sol: Mevcut ilerleme
$s10 += Make-TextBox 300000 800000 4000000 350000 "✅  Tamamlanan Özellikler" 1800 $true $SUCCESS "l"
$doneFeatures = @(
    "✅ Responsive HTML/CSS/JS arayüz (tüm ekranlar)",
    "✅ Hayvan kayıt formu + localStorage kalıcılığı",
    "✅ QR kod üretimi (qrcode.js kütüphanesi)",
    "✅ Leaflet.js interaktif harita + GPS desteği",
    "✅ Acil yardım bildirim sistemi",
    "✅ Karanlık/Aydınlık tema geçişi",
    "✅ Dışa / İçe aktarma (JSON)",
    "✅ Mobil uyumlu tasarım (responsive)"
)
for ($i = 0; $i -lt $doneFeatures.Count; $i++) {
    $dy = 1200000 + $i * 430000
    $s10 += Make-TextBox 300000 $dy 4200000 400000 $doneFeatures[$i] 1200 $false "CCDDCC" "l"
}

# Sag: Planlanan / Gelecek
$s10 += Make-TextBox 4700000 800000 4200000 350000 "🚀  Planlanan Geliştirmeler" 1800 $true $PRIMARY "l"
$todoFeatures = @(
    @{f="🔗 Gerçek veritabanı entegrasyonu (Firebase/Supabase)";c=$ACCENT},
    @{f="📱 Progressive Web App (PWA) dönüşümü";c=$ACCENT},
    @{f="🤖 AI destekli sağlık analizi & tahmin";c=$PRIMARY},
    @{f="📧 E-posta/SMS yardım bildirimi";c=$WARNING},
    @{f="🏛️ Belediye API entegrasyonu";c=$WARNING},
    @{f="👤 Kullanıcı hesapları & gönüllü sistemi";c=$PURPLE},
    @{f="📷 Fotoğraflı QR okuyucu (mobil)";c=$PURPLE}
)
for ($i = 0; $i -lt $todoFeatures.Count; $i++) {
    $ty = 1200000 + $i * 460000
    $s10 += Make-RectBorder 4700000 $ty 4200000 400000 "1A1E2A" $todoFeatures[$i].c 15000
    $s10 += Make-TextBox 4850000 ($ty+80000) 4000000 240000 $todoFeatures[$i].f 1100 $false "CCCCDD" "l"
}

# Alt: Teknoloji yigini
$s10 += Make-Rect 0 ($CY - 500000) $CX 500000 "111A2A"
$s10 += Make-TextBox 300000 ($CY - 450000) 8500000 220000 "🛠️  Teknoloji: HTML5 · CSS3 · Vanilla JS (ES6+) · Leaflet.js · qrcode.js · LocalStorage API · Font Awesome · Google Fonts" 1100 $false $ACCENT "c"
$slides += $s10

# =========================================================
# PPTX OLUSTUR
# =========================================================

$ms = New-Object System.IO.MemoryStream
$archive = New-Object System.IO.Compression.ZipArchive($ms, [System.IO.Compression.ZipArchiveMode]::Create, $true)

function Add-Entry($archive, $path, $content) {
    $entry = $archive.CreateEntry($path, [System.IO.Compression.CompressionLevel]::Optimal)
    $writer = New-Object System.IO.StreamWriter($entry.Open(), [System.Text.Encoding]::UTF8)
    $writer.Write($content)
    $writer.Close()
}

# [Content_Types].xml
$slideTypes = ""
for ($i = 1; $i -le $slides.Count; $i++) {
    $slideTypes += "`n  <Override PartName=""/ppt/slides/slide$i.xml"" ContentType=""application/vnd.openxmlformats-officedocument.presentationml.slide+xml""/>"
    $slideTypes += "`n  <Override PartName=""/ppt/slides/_rels/slide$i.xml.rels"" ContentType=""application/vnd.openxmlformats-officedocument.relationships+xml""/>"
}

$contentTypes = @"
<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types">
  <Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml"/>
  <Default Extension="xml" ContentType="application/xml"/>
  <Override PartName="/ppt/presentation.xml" ContentType="application/vnd.openxmlformats-officedocument.presentationml.presentation.main+xml"/>
  <Override PartName="/ppt/slideLayouts/slideLayout1.xml" ContentType="application/vnd.openxmlformats-officedocument.presentationml.slideLayout+xml"/>
  <Override PartName="/ppt/slideMasters/slideMaster1.xml" ContentType="application/vnd.openxmlformats-officedocument.presentationml.slideMaster+xml"/>
  <Override PartName="/ppt/theme/theme1.xml" ContentType="application/vnd.openxmlformats-officedocument.theme+xml"/>$slideTypes
</Types>
"@
Add-Entry $archive "[Content_Types].xml" $contentTypes

# _rels/.rels
Add-Entry $archive "_rels/.rels" @"
<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">
  <Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/officeDocument" Target="ppt/presentation.xml"/>
</Relationships>
"@

# ppt/_rels/presentation.xml.rels
$presRels = ""
for ($i = 1; $i -le $slides.Count; $i++) {
    $presRels += "`n  <Relationship Id=""rId$i"" Type=""http://schemas.openxmlformats.org/officeDocument/2006/relationships/slide"" Target=""slides/slide$i.xml""/>"
}
$presRels += "`n  <Relationship Id=""rId$($slides.Count+1)"" Type=""http://schemas.openxmlformats.org/officeDocument/2006/relationships/slideMaster"" Target=""slideMasters/slideMaster1.xml""/>"
$presRels += "`n  <Relationship Id=""rId$($slides.Count+2)"" Type=""http://schemas.openxmlformats.org/officeDocument/2006/relationships/theme"" Target=""theme/theme1.xml""/>"

Add-Entry $archive "ppt/_rels/presentation.xml.rels" @"
<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">$presRels
</Relationships>
"@

# presentation.xml
$slideIdList = ""
for ($i = 1; $i -le $slides.Count; $i++) {
    $idVal = 256 + $i
    $slideIdList += "<p:sldId id=""$idVal"" r:id=""rId$i""/>"
}
Add-Entry $archive "ppt/presentation.xml" @"
<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<p:presentation xmlns:a="http://schemas.openxmlformats.org/drawingml/2006/main"
                xmlns:p="http://schemas.openxmlformats.org/presentationml/2006/main"
                xmlns:r="http://schemas.openxmlformats.org/officeDocument/2006/relationships"
                saveSubsetFonts="1">
  <p:sldMasterIdLst>
    <p:sldMasterId id="2147483648" r:id="rId$($slides.Count+1)"/>
  </p:sldMasterIdLst>
  <p:sldIdLst>$slideIdList</p:sldIdLst>
  <p:sldSz cx="$CX" cy="$CY" type="custom"/>
  <p:notesSz cx="6858000" cy="9144000"/>
</p:presentation>
"@

# theme/theme1.xml
Add-Entry $archive "ppt/theme/theme1.xml" @"
<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<a:theme xmlns:a="http://schemas.openxmlformats.org/drawingml/2006/main" name="PatiDestek">
  <a:themeElements>
    <a:clrScheme name="PatiDestek">
      <a:dk1><a:srgbClr val="1A1A2E"/></a:dk1>
      <a:lt1><a:srgbClr val="FFFFFF"/></a:lt1>
      <a:dk2><a:srgbClr val="16213E"/></a:dk2>
      <a:lt2><a:srgbClr val="F8F9FA"/></a:lt2>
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
  <p:cSld><p:bg><p:bgRef idx="1001"><a:schemeClr val="bg1"/></p:bgRef></p:bg>
  <p:spTree><p:nvGrpSpPr><p:cNvPr id="1" name=""/><p:cNvGrpSpPr/><p:nvPr/></p:nvGrpSpPr>
  <p:grpSpPr><a:xfrm><a:off x="0" y="0"/><a:ext cx="0" cy="0"/><a:chOff x="0" y="0"/><a:chExt cx="0" cy="0"/></a:xfrm></p:grpSpPr>
  </p:spTree></p:cSld>
  <p:txStyles>
    <p:titleStyle><a:lstStyle/></p:titleStyle>
    <p:bodyStyle><a:lstStyle/></p:bodyStyle>
    <p:otherStyle><a:lstStyle/></p:otherStyle>
  </p:txStyles>
</p:sldMaster>
"@

# slideMaster1.xml.rels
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
    <p:grpSpPr><a:xfrm><a:off x="0" y="0"/><a:ext cx="0" cy="0"/><a:chOff x="0" y="0"/><a:chExt cx="0" cy="0"/></a:xfrm></p:grpSpPr>
  </p:spTree></p:cSld>
</p:sldLayout>
"@

Add-Entry $archive "ppt/slideLayouts/_rels/slideLayout1.xml.rels" @"
<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">
  <Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/slideMaster" Target="../slideMasters/slideMaster1.xml"/>
</Relationships>
"@

# Slides
for ($i = 0; $i -lt $slides.Count; $i++) {
    $n = $i + 1
    $slideXml = Make-SlideXml $slides[$i]
    Add-Entry $archive "ppt/slides/slide$n.xml" $slideXml

    Add-Entry $archive "ppt/slides/_rels/slide$n.xml.rels" @"
<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">
  <Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/slideLayout" Target="../slideLayouts/slideLayout1.xml"/>
</Relationships>
"@
}

$archive.Dispose()

# Yaz
$bytes = $ms.ToArray()
$ms.Dispose()
[System.IO.File]::WriteAllBytes($outPath, $bytes)

Write-Host "BASARILI: $outPath"
Write-Host "Slide sayisi: $($slides.Count)"
