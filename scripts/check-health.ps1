$ErrorActionPreference = "Stop"

foreach ($port in 8001, 8002, 8003) {
    $response = Invoke-RestMethod "http://localhost:$port/health"
    if ($response.status -ne "healthy") {
        throw "Service on port $port is unhealthy"
    }
    Write-Host "Service on port $port is healthy"
}