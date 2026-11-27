
$ErrorActionPreference = "Continue"

$environments = @(
    @{
        Name = "DEV"
        Url  = "http://localhost:8080"
    },
    @{
        Name = "TEST"
        Url  = "http://localhost:8081"
    },
    @{
        Name = "PROD"
        Url  = "http://localhost:8082"
    }
)

$failed = 0

Write-Host "`nOpenHAB Smoke Tests" -ForegroundColor Cyan

foreach ($environment in $environments) {
    Write-Host "`nTesting $($environment.Name)..." -ForegroundColor Yellow

    try {
        $response = Invoke-WebRequest `
            -Uri $environment.Url `
            -Method GET `
            -UseBasicParsing `
            -TimeoutSec 15

        if ($response.StatusCode -eq 200) {
            Write-Host "PASS: $($environment.Name) - HTTP $($response.StatusCode)" -ForegroundColor Green
        }
        else {
            Write-Host "FAIL: $($environment.Name) - HTTP $($response.StatusCode)" -ForegroundColor Red
            $failed++
        }
    }
    catch {
        Write-Host "FAIL: $($environment.Name) - $($_.Exception.Message)" -ForegroundColor Red
        $failed++
    }
}

Write-Host "`nTest Summary " -ForegroundColor Cyan

if ($failed -eq 0) {
    Write-Host "All environments are available." -ForegroundColor Green
    exit 0
}
else {
    Write-Host "$failed environment(s) failed." -ForegroundColor Red
    exit 1
}
