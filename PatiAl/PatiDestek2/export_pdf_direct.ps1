$desktopDir = "C:\Users\EXCALİBUR\OneDrive\Resimler\Ekler\Desktop"
$baseDir = "C:\Users\EXCALİBUR\OneDrive\Resimler\Ekler\Desktop\PatiDestek2"

$docxPath = Join-Path $desktopDir "mesleki_cozumleme_formlar_ve_belgeler_v2_20250528101554.docx"
$pdf1 = Join-Path $desktopDir "254309038_Cemre_Sutlu_Mesleki_Cozumleme_Sinav.pdf"
$pdf2 = Join-Path $desktopDir "PatiDestek_Sinav_Dokumani.pdf"
$pdf3 = Join-Path $baseDir "PatiDestek_Sinav_Dokumani.pdf"

$word = New-Object -ComObject Word.Application
$word.Visible = $false
$word.DisplayAlerts = 0

try {
    $doc = $word.Documents.Open($docxPath, $false, $true) # Open read-only to avoid any lock issue
    Write-Output "Document opened. Page count: $($doc.ComputeStatistics(2))"

    # Remove existing pdfs if any to avoid overwrite issues
    if (Test-Path $pdf1) { Remove-Item -Force $pdf1 }
    
    $doc.ExportAsFixedFormat($pdf1, 17) # 17 = wdExportFormatPDF
    Write-Output "Exported to $pdf1"

    try {
        $doc.ExportAsFixedFormat($pdf2, 17)
        Write-Output "Exported to $pdf2"
    } catch {
        Write-Output "Note on pdf2: $_"
    }

    try {
        $doc.ExportAsFixedFormat($pdf3, 17)
        Write-Output "Exported to $pdf3"
    } catch {
        Write-Output "Note on pdf3: $_"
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
