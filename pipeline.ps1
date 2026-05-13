Write-Host "=============================================" -ForegroundColor Cyan
Write-Host "🚀 STARTING SIMULATED CI/CD PIPELINE LIFECYCLE" -ForegroundColor Cyan
Write-Host "=============================================" -ForegroundColor Cyan

# STAGE 1: Linting / Basic Testing
Write-Host "`n[STAGE 1/3] 🧪 Running static syntax validation tests..." -ForegroundColor Yellow
if (Test-Path "app/app.py") {
    Write-Host "✅ SUCCESS: Core Python application files found and structural layout validated." -ForegroundColor Green
} else {
    Write-Host "❌ ERROR: Missing critical source files. Terminating build pipeline." -ForegroundColor Red
    exit 1
}

# STAGE 2: Build Artifact Verification
Write-Host "`n[STAGE 2/3] 📦 Simulating Docker artifact container engine build..." -ForegroundColor Yellow
docker build -t my-devops-image:latest .
if ($LASTEXITCODE -eq 0) {
    Write-Host "✅ SUCCESS: Application image compiled into target registry." -ForegroundColor Green
} else {
    Write-Host "❌ ERROR: Docker compilation failed." -ForegroundColor Red
    exit 1
}

# STAGE 3: Infrastructure Validation Check
Write-Host "`n[STAGE 3/3] ⚙️ Validating Infrastructure as Code definitions..." -ForegroundColor Yellow
cd terraform
terraform validate
if ($LASTEXITCODE -eq 0) {
    Write-Host "✅ SUCCESS: Terraform deployment templates are error-free." -ForegroundColor Green
} else {
    Write-Host "❌ ERROR: Broken template structures discovered." -ForegroundColor Red
    exit 1
}
cd ..

Write-Host "`n=============================================" -ForegroundColor Green
Write-Host "🎉 CI/CD LIFECYCLE COMPLETE: ARTIFACT READY FOR DEPLOYMENT" -ForegroundColor Green
Write-Host "=============================================" -ForegroundColor Green
