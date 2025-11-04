
# === ZMIENNE DO KONFIGURACJI ===
$sourcePrefix = "@EVE"
$destinationPrefix = "@ARC"
$startOffset = 10000  # <-- tutaj ustawiasz początkowy numer identyfikatora dla nowych etykiet

# Ścieżki do plików
$sourceFile = "eve_labels.ald"       # plik wejściowy z etykietami 
$destinationFile = "AxARCpl.ald"       # plik docelowy z etykietami 

# Wczytaj dane z pliku EVE
$sourceLabels = Get-Content $sourceFile | Where-Object { $_.Trim() -ne "" }

# Filtrowanie tylko linii zaczynających się od prefiksu EVE
$sourceLabelsFiltered = $sourceLabels | Where-Object { $_ -like "$sourcePrefix*" }

# Przetwórz linie i nadaj nowe identyfikatory JPK
$newDestinationLabels = @()
$counter = $startOffset
foreach ($line in $sourceLabelsFiltered) {
    $parts = $line -split "\s+", 2
    if ($parts.Count -eq 2 -and $parts[1].Trim() -ne "") {
        $newLabel = "$destinationPrefix$counter " + $parts[1]
        $newDestinationLabels += $newLabel
        $counter++
    }
}

# Dodaj nowe etykiety do pliku JPK
#Add-Content -Path $destinationFile -Value "`n# --- Dodane z EVE ---`n"
Add-Content -Path $destinationFile -Value $newDestinationLabels

Write-Host "Dodano etykiety z $sourceFile do $destinationFile z identyfikatorami zaczynającymi się od $destinationPrefix$startOffset."
