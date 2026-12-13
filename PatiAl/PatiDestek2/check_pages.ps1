$src = "C:\Users\EXCALİBUR\OneDrive\Resimler\Ekler\Desktop\PatiDestek2\mesleki_cozumleme_BP207_sinav_dolu.docx"
$word = New-Object -ComObject Word.Application
$word.Visible = $false
try {
    $doc = $word.Documents.Open($src)
    $pages = $doc.ComputeStatistics(2)
    Write-Output "Page count: $pages"
    for ($r = 1; $r -le 5; $r++) {
        $cell = $doc.Tables.Item(2).Cell($r, 1)
        $startPage = $cell.Range.Information(3) # 3 = wdActiveEndPageNumber
        Write-Output "Row $r page: $startPage"
    }
} finally {
    if ($doc) { $doc.Close($false) }
    $word.Quit()
}
