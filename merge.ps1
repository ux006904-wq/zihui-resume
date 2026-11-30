$orig = [System.IO.File]::ReadAllText('C:\Users\J501\AppData\Local\Programs\antigravity\original_index.html', [System.Text.Encoding]::UTF8)
$snip = [System.IO.File]::ReadAllText('C:\Users\J501\.gemini\antigravity\scratch\zihui-resume\chatbot_snippet.html', [System.Text.Encoding]::UTF8)
$merged = $orig.Replace('</body>', "`n" + $snip + "`n</body>")
[System.IO.File]::WriteAllText('C:\Users\J501\.gemini\antigravity\scratch\zihui-resume\index.html', $merged, [System.Text.Encoding]::UTF8)
Write-Output "Merged successfully: $($merged.Length) characters."
