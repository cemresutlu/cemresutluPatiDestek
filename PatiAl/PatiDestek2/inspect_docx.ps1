Add-Type -AssemblyName System.IO.Compression.FileSystem

$src = "C:\Users\EXCALİBUR\OneDrive\Resimler\Ekler\Desktop\mesleki_cozumleme_formlar_ve_belgeler_v2_20250528101554.docx"
$tempCopy = "C:\Users\EXCALİBUR\OneDrive\Resimler\Ekler\Desktop\PatiDestek2\temp_mesleki.docx"
$dst = "C:\Users\EXCALİBUR\OneDrive\Resimler\Ekler\Desktop\PatiDestek2\docx_extracted"

# Open with FileShare.ReadWrite
$srcStream = New-Object System.IO.FileStream($src, [System.IO.FileMode]::Open, [System.IO.FileAccess]::Read, [System.IO.FileShare]::ReadWrite)
$destStream = New-Object System.IO.FileStream($tempCopy, [System.IO.FileMode]::Create, [System.IO.FileAccess]::Write)
$srcStream.CopyTo($destStream)
$srcStream.Close()
$destStream.Close()

if (Test-Path $dst) { Remove-Item -Recurse -Force $dst }
[System.IO.Compression.ZipFile]::ExtractToDirectory($tempCopy, $dst)
Write-Output "Extracted successfully to $dst"
