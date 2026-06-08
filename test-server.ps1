Set-Location "D:\Excel Analyzer\financial-analyzer"
$p = Start-Process -PassThru -FilePath "powershell.exe" -ArgumentList "-Command npm run dev"
Start-Sleep -Seconds 10
try {
    $r = Invoke-WebRequest -Uri "http://localhost:3000" -UseBasicParsing -TimeoutSec 5
    Write-Output "StatusCode: $($r.StatusCode)"
} catch {
    Write-Output "FAIL: $($_.Exception.Message)"
}
Stop-Process -Id $p.Id -Force -ErrorAction SilentlyContinue
