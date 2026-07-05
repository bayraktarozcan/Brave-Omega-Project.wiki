$path = "D:\Repos\Brave Omega Project\Wiki\Contributing.md"
$text = [System.IO.File]::ReadAllText($path, [System.Text.Encoding]::UTF8)

$old = "### C[eviriler`r`n**Gereksinimler:`r`n- EN/TR [s]ablon yap[s]s[n] aynen izleyin`r`n- I[s]levsel es[de][g]erlig[i] koruyun (ayn[s] o[z]ellikler, ayn[s] s[s]ra)`r`n- Tutarl[s] terminoloji kullan[s]n`r`n- Anadil konu[s]mac[s]s[s] incelemesi tercih edilir"

$result = $text.Contains($old)
Write-Host "Contains: $result"
