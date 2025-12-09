$sourceDir = "c:\Users\User\.gemini\antigravity\scratch\ice_kacang_shop"
$destDir = "C:\Program Files\Apache Software Foundation\Tomcat 9.0_Tomcat5\webapps\ice_kacang_shop"
$servletApi = "C:\Program Files\Apache Software Foundation\Tomcat 9.0_Tomcat5\lib\servlet-api.jar"
$classesDir = "$sourceDir\src\main\webapp\WEB-INF\classes"

# 1. Clean and Create classes directory
if (Test-Path $classesDir) {
    Write-Host "Cleaning classes directory..."
    Remove-Item -Path "$classesDir\*" -Recurse -Force
}
New-Item -ItemType Directory -Force -Path $classesDir | Out-Null
Write-Host "Created classes directory."

# 2. Compile Java files
$javaFiles = Get-ChildItem -Path "$sourceDir\src\main\java" -Recurse -Filter *.java
if ($javaFiles) {
    Write-Host "Compiling $($javaFiles.Count) Java files..."
    $fileList = $javaFiles.FullName
    $compileArgs = @("-cp", $servletApi, "-d", $classesDir) + $fileList
    javac $compileArgs
    if ($LASTEXITCODE -eq 0) {
        Write-Host "Compilation successful."
    }
    else {
        Write-Error "Compilation failed."
        exit 1
    }
}
else {
    Write-Warning "No Java files found to compile."
}

# 3. Copy Webapp content
Write-Host "Copying webapp content to $destDir..."
Copy-Item -Path "$sourceDir\src\main\webapp\*" -Destination $destDir -Recurse -Force

Write-Host "Deployment complete."
