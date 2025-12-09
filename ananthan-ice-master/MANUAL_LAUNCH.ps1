# 1. Stop everything
Write-Host "Stopping old servers..." -ForegroundColor Yellow
taskkill /F /IM java.exe 2>&1 | Out-Null

# 2. Build
Write-Host "Building application..." -ForegroundColor Cyan
.\build_war.ps1

# 3. Deploy
Write-Host "Deploying to Tomcat..." -ForegroundColor Cyan
$tomcat = "C:\Program Files\Apache Software Foundation\Tomcat 9.0"
Remove-Item "$tomcat\webapps\ROOT" -Recurse -Force -ErrorAction SilentlyContinue
Remove-Item "$tomcat\webapps\ROOT.war" -Force -ErrorAction SilentlyContinue
Remove-Item "$tomcat\work\*" -Recurse -Force -ErrorAction SilentlyContinue

Copy-Item "build\ice_kacang_shop.war" "$tomcat\webapps\ROOT.war"

# 4. Start
Write-Host "Starting Tomcat..." -ForegroundColor Green
$env:JAVA_HOME = "$PWD\jdk-17.0.2"
$env:CATALINA_HOME = $tomcat
& "$tomcat\bin\startup.bat"

Write-Host "✅ Done! Wait 15 seconds, then open: http://localhost:9090" -ForegroundColor Green
