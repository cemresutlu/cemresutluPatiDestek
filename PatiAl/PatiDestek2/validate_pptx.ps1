Add-Type -AssemblyName System.IO.Compression.FileSystem
$pptxPath = 'C:\Users\EXCALİBUR\OneDrive\Resimler\Ekler\Desktop\PatiDestek2\PatiDestek_Sunum.pptx'
$zip = [System.IO.Compression.ZipFile]::OpenRead($pptxPath)
$errors = 0
$checked = 0
foreach ($entry in $zip.Entries) {
    if ($entry.Name -like '*.xml') {
        $reader = New-Object System.IO.StreamReader($entry.Open())
        $content = $reader.ReadToEnd()
        $reader.Close()
        try {
            [xml]$content | Out-Null
            $checked++
        } catch {
            Write-Host "HATA: $($entry.FullName) - $($_.Exception.Message)"
            $errors++
        }
    }
}
$zip.Dispose()
Write-Host "Kontrol edilen XML: $checked"
if ($errors -eq 0) {
    Write-Host "TUM XML DOSYALARI GECERLI - PPTX hazir!"
} else {
    Write-Host "$errors adet XML hatasi var!"
}
