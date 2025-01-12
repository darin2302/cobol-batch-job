# PowerShell script to compile and run the COBOL batch job on Windows

Write-Host "=========================================="
Write-Host "COBOL Employee Processing Batch Job"
Write-Host "=========================================="
Write-Host ""

# Check if GnuCOBOL is installed
$cobcPath = Get-Command cobc -ErrorAction SilentlyContinue
if (-not $cobcPath) {
    Write-Host "Error: GnuCOBOL (cobc) is not installed."
    Write-Host ""
    Write-Host "Installation instructions:"
    Write-Host "  Download from https://sourceforge.net/projects/gnucobol/"
    Write-Host "  Or use: choco install gnucobol"
    exit 1
}

# Clean previous build
Write-Host "Cleaning previous build..."
Remove-Item -Path "employee.exe" -ErrorAction SilentlyContinue
Remove-Item -Path "data\EMPLOYEE.OUT" -ErrorAction SilentlyContinue

# Compile
Write-Host "Compiling COBOL program..."
& cobc -x -free -Wall -o employee.exe src\EMPLOYEE.cbl

if ($LASTEXITCODE -ne 0) {
    Write-Host "Compilation failed!"
    exit 1
}

Write-Host "Compilation successful!"
Write-Host ""

# Run
Write-Host "Executing batch job..."
Write-Host "----------------------------------------"
& .\employee.exe
Write-Host "----------------------------------------"
Write-Host ""

# Display output
if (Test-Path "data\EMPLOYEE.OUT") {
    Write-Host "Output file generated: data\EMPLOYEE.OUT"
    Write-Host ""
    Write-Host "Output contents:"
    Write-Host "----------------------------------------"
    Get-Content "data\EMPLOYEE.OUT"
    Write-Host "----------------------------------------"
} else {
    Write-Host "Warning: Output file not found"
}

Write-Host ""
Write-Host "Batch job completed!"
Read-Host "Press Enter to continue"
