$docxPath = "C:\Users\EXCALİBUR\OneDrive\Resimler\Ekler\Desktop\PatiDestek2\mesleki_cozumleme_BP207_sinav_dolu.docx"
$pdf1 = "C:\Users\EXCALİBUR\OneDrive\Resimler\Ekler\Desktop\PatiDestek2\PatiDestek_BP207_Mesleki_Cozumleme_Sinavi.pdf"
$pdf2 = "C:\Users\EXCALİBUR\OneDrive\Resimler\Ekler\Desktop\PatiDestek_BP207_Mesleki_Cozumleme_Sinavi.pdf"

$word = New-Object -ComObject Word.Application
$word.Visible = $false
$word.DisplayAlerts = 0

try {
    $doc = $word.Documents.Open($docxPath)
    Write-Output "Pages: $($doc.ComputeStatistics(2))"
    
    $doc.ExportAsFixedFormat($pdf1, 17)
    Write-Output "Successfully exported $pdf1"

    $doc.ExportAsFixedFormat($pdf2, 17)
    Write-Output "Successfully exported $pdf2"
} catch {
    Write-Output "Error: $_"
} finally {
    if ($doc) { $doc.Close($false) }
    $word.Quit()
    [System.Runtime.Interopservices.Marshal]::ReleaseComObject($word) | Out-Null
    [System.GC]::Collect()
    [System.GC]::WaitForPendingFinalizers()
}
