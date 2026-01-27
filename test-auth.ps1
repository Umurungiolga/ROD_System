# Test Authentication Endpoints
Write-Host "Testing Authentication..." -ForegroundColor Cyan
Write-Host ""

# Test Registration
Write-Host "1. Testing Registration..." -ForegroundColor Yellow
$registerBody = @{
    email = "test@example.com"
    password = "test123"
    firstName = "Test"
    lastName = "User"
    phone = "1234567890"
    address = "123 Test St"
    city = "Test City"
} | ConvertTo-Json

try {
    $registerResponse = Invoke-RestMethod -Uri "http://localhost:8080/api/auth/register" `
        -Method POST `
        -ContentType "application/json" `
        -Body $registerBody
    
    Write-Host "Registration SUCCESS!" -ForegroundColor Green
    Write-Host "Token: $($registerResponse.token.Substring(0, 20))..." -ForegroundColor Gray
    Write-Host "User ID: $($registerResponse.userId)" -ForegroundColor Gray
    Write-Host ""
} catch {
    Write-Host "Registration FAILED!" -ForegroundColor Red
    Write-Host "Error: $($_.Exception.Message)" -ForegroundColor Red
    if ($_.ErrorDetails) {
        Write-Host "Details: $($_.ErrorDetails.Message)" -ForegroundColor Red
    }
    Write-Host ""
}

# Test Login with Admin
Write-Host "2. Testing Admin Login..." -ForegroundColor Yellow
$loginBody = @{
    email = "admin@rodstcompany.com"
    password = "admin123"
} | ConvertTo-Json

try {
    $loginResponse = Invoke-RestMethod -Uri "http://localhost:8080/api/auth/login" `
        -Method POST `
        -ContentType "application/json" `
        -Body $loginBody
    
    Write-Host "Login SUCCESS!" -ForegroundColor Green
    Write-Host "Token: $($loginResponse.token.Substring(0, 20))..." -ForegroundColor Gray
    Write-Host "Role: $($loginResponse.role)" -ForegroundColor Gray
    Write-Host ""
} catch {
    Write-Host "Login FAILED!" -ForegroundColor Red
    Write-Host "Error: $($_.Exception.Message)" -ForegroundColor Red
    if ($_.ErrorDetails) {
        Write-Host "Details: $($_.ErrorDetails.Message)" -ForegroundColor Red
    }
    Write-Host ""
}

Write-Host "Done!" -ForegroundColor Green

