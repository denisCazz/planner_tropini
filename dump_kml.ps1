param([Parameter(Mandatory = $true)][string]$kmzPath)
Add-Type -AssemblyName System.IO.Compression.FileSystem
$zip = [System.IO.Compression.ZipFile]::OpenRead($kmzPath)
foreach ($entry in $zip.Entries) {
    if ($entry.Name -like "*.kml") {
        $stream = $entry.Open()
        $reader = New-Object System.IO.StreamReader($stream)
        $content = $reader.ReadToEnd()
        $reader.Close(); $stream.Close()
        Write-Host "--- KML CONTENT START ---"
        Write-Host $content
        Write-Host "--- KML CONTENT END ---"
    }
}
$zip.Dispose()
