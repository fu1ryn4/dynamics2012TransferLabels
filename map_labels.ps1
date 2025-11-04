
# Ścieżki do plików wejściowych
$sourceFileLeftMap = "eve_labels.ald"
$destinationFileRightMap = "AxARCpl.ald"
$outputFile = "eve_to_arc_mapping.csv"

# Wczytaj dane z plików
$sourceLabelsLeftMap = Get-Content $sourceFileLeftMap | Where-Object { $_.Trim() -ne "" }
$destinationLabelsRightMap = Get-Content $destinationFileRightMap | Where-Object { $_.Trim() -ne "" }

# Przetwórz dane do hashtable
$sourceMap = @{}
foreach ($line in $sourceLabelsLeftMap) {
    $parts = $line -split "\s+", 2
    if ($parts.Count -eq 2 -and $parts[1].Trim() -ne "") {
        $sourceMap[$parts[0]] = $parts[1]
    }
}

$destinationMap = @{}
foreach ($line in $destinationLabelsRightMap) {
    $parts = $line -split "\s+", 2
    if ($parts.Count -eq 2 -and $parts[1].Trim() -ne "") {
        $destinationMap[$parts[0]] = $parts[1]
    }
}

# Dopasuj etykiety na podstawie opisu
$mapping = @()
foreach ($eveKey in $sourceMap.Keys) {
    foreach ($jpkKey in $destinationMap.Keys) {
        if ($sourceMap[$eveKey] -eq $destinationMap[$jpkKey]) {
            $mapping += "$eveKey,$jpkKey"
        }
    }
}

# Zapisz wynik do pliku
$mapping | Set-Content $outputFile -Encoding UTF8

Write-Host "Mapowanie zapisane do pliku: $outputFile"
