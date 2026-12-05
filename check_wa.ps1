$c = [System.IO.File]::ReadAllText('C:\Users\X4-M2\Marketing_CreativaDigitalAQP\index.html')
$marks = @('.whatsapp-float {', '.whatsapp-float img', '.whatsapp-float svg', '.whatsapp-float:hover')
foreach ($m in $marks) {
    $pos = 0
    $cnt = 0
    while (($pos = $c.IndexOf($m, $pos)) -ge 0) {
        $line = ($c.Substring(0, $pos) -split "`n").Count
        Write-Output ("[$m] line ~" + $line + ": " + ($c.Substring($pos, 90) -replace "`n"," "))
        $pos += $m.Length
        $cnt++
    }
    Write-Output ("  total "$m + ": " + $cnt)
}