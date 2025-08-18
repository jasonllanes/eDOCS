$pattern = "package:eTemplatePad/"
$replacement = "package:eDOCS/"
$fileExtensions = @("*.dart")

# Get all files with specified extensions
$files = Get-ChildItem -Path ".\lib" -Include $fileExtensions -Recurse

foreach ($file in $files) {
    $content = Get-Content -Path $file.FullName -Raw
    
    # Skip file if it doesn't contain the pattern
    if (-not ($content -match $pattern)) {
        continue
    }
    
    $newContent = $content -replace $pattern, $replacement
    
    # Only write to the file if changes were made
    if ($content -ne $newContent) {
        Write-Host "Updating imports in $($file.FullName)"
        Set-Content -Path $file.FullName -Value $newContent
    }
}

Write-Host "Import updates completed."
