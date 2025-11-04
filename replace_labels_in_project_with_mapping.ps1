
# === ZMIENNE DO KONFIGURACJI ===
$inputFile = "LabelTryhardChanged.xpo"           # plik wejściowy z etykietami
$mappingFile = "eve_to_arc_mapping10.csv" # plik z mapowaniem
$outputFile = "LabelTryhardChangedProcessed.xpo" # plik wynikowy

# Wczytaj mapowanie do hashtable
$map = @{}
Get-Content $mappingFile | ForEach-Object {
    $parts = $_ -split ","
    if ($parts.Count -eq 2) {
        $map[$parts[0]] = $parts[1]
    }
}

# Wczytaj duży plik i zamień etykiety
Get-Content $inputFile | ForEach-Object {
    $line = $_
    foreach ($eve in $map.Keys) {
        if ($line -match [regex]::Escape($eve)) {
            $line = $line -replace [regex]::Escape($eve), $map[$eve]
        }
    }
    $line
} | Set-Content $outputFile -Encoding UTF8

Write-Host "Zamieniono etykiety zgodnie z mapowaniem. Wynik zapisano w: $outputFile"
