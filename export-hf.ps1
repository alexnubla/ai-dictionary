# Save this as export-hf.ps1
$terms = @()
$files = Get-ChildItem -Path "./terms/*.md" | Sort-Object Name

foreach ($file in $files) {
    $content = Get-Content $file.FullName -Raw
    
    if ($content.StartsWith("---")) {
        $endIndex = $content.IndexOf("---", 3)
        $yamlBlock = $content.Substring(3, $endIndex - 3)
        
        # Simple YAML parsing for required fields
        $title = [regex]::Match($yamlBlock, 'title:\s*"(.+?)"').Groups[1].Value
        $category = [regex]::Match($yamlBlock, 'category:\s*"(.+?)"').Groups[1].Value
        $date = [regex]::Match($yamlBlock, 'date_added:\s*(.+?)\r?\n').Groups[1].Value.Trim()
        
        # Extract Simple Version
        $body = $content.Substring($endIndex + 3).Trim()
        $simpleStart = $body.IndexOf("## The Simple Version")
        $simpleText = ""
        if ($simpleStart -ge 0) {
            $nextHeader = $body.IndexOf("## ", $simpleStart + 20)
            $simpleText = if ($nextHeader -gt 0) { 
                $body.Substring($simpleStart + 21, $nextHeader - $simpleStart - 21).Trim() 
            } else { 
                $body.Substring($simpleStart + 21).Trim() 
            }
        }
        
        $obj = @{
            id = $file.BaseName
            title = $title
            category = $category
            date_added = $date
            simple_definition = $simpleText
            url = "https://alexnubla.github.io/ai-dictionary/terms/$($file.BaseName)/"
        }
        $terms += $obj
    }
}

$jsonLines = $terms | ForEach-Object { $_ | ConvertTo-Json -Compress }
Set-Content -Path "ai-dictionary-dataset.jsonl" -Value $jsonLines
Write-Host "Exported $($terms.Count) terms to ai-dictionary-dataset.jsonl"