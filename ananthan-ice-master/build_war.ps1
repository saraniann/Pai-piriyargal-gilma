$ErrorActionPreference = "Stop"

# Configuration
$ProjectRoot = "C:\Users\User\.gemini\antigravity\scratch\ice_kacang_shop"
$BuildDir = "$ProjectRoot\build"
$ClassesDir = "$BuildDir\classes"
$WarFile = "$BuildDir\ice_kacang_shop.war"
$SrcDir = "$ProjectRoot\src\main\java"
$WebappDir = "$ProjectRoot\src\main\webapp"
$LibDir = "$WebappDir\WEB-INF\lib"

# Clean build directory
if (Test-Path $BuildDir) {
    Remove-Item -Path $BuildDir -Recurse -Force
}
New-Item -ItemType Directory -Path $ClassesDir -Force | Out-Null
New-Item -ItemType Directory -Path $LibDir -Force | Out-Null

# Download Dependencies
Write-Host "Downloading dependencies..."
$ServletApiUrl = "https://repo1.maven.org/maven2/javax/servlet/javax.servlet-api/4.0.1/javax.servlet-api-4.0.1.jar"
$MysqlDriverUrl = "https://repo1.maven.org/maven2/com/mysql/mysql-connector-j/8.2.0/mysql-connector-j-8.2.0.jar"

Invoke-WebRequest -Uri $ServletApiUrl -OutFile "$BuildDir\servlet-api.jar"
Invoke-WebRequest -Uri $MysqlDriverUrl -OutFile "$LibDir\mysql-connector-j.jar"

# Compile Java
Write-Host "Compiling Java sources..."
$Sources = Get-ChildItem -Path $SrcDir -Recurse -Filter *.java | Select-Object -ExpandProperty FullName
$Classpath = "$BuildDir\servlet-api.jar;$LibDir\mysql-connector-j.jar"

if ($Sources) {
    javac -d $ClassesDir -cp $Classpath $Sources
} else {
    Write-Warning "No Java sources found to compile."
}

# Create WAR structure
Write-Host "Packaging WAR file..."
# 1. Copy webapp content to a temp war dir
$WarTempDir = "$BuildDir\war_temp"
New-Item -ItemType Directory -Path $WarTempDir -Force | Out-Null
Copy-Item -Path "$WebappDir\*" -Destination $WarTempDir -Recurse

# 2. Copy compiled classes
$WebInfClasses = "$WarTempDir\WEB-INF\classes"
New-Item -ItemType Directory -Path $WebInfClasses -Force | Out-Null
Copy-Item -Path "$ClassesDir\*" -Destination $WebInfClasses -Recurse

# 3. Zip it up as .war
$tempZip = "$BuildDir\temp.zip"
if (Test-Path $tempZip) { Remove-Item $tempZip -Force }
Compress-Archive -Path "$WarTempDir\*" -DestinationPath $tempZip -Force
Move-Item $tempZip $WarFile -Force

Write-Host "Build Complete!"
Write-Host "WAR file created at: $WarFile"
