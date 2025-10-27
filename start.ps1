# Quick Start Script for DocuMind
# This script helps you set up and run DocuMind quickly

Write-Host "=====================================" -ForegroundColor Cyan
Write-Host "  DocuMind Setup & Launch Script" -ForegroundColor Cyan
Write-Host "=====================================" -ForegroundColor Cyan
Write-Host ""

# Check if Python is installed
Write-Host "[1/7] Checking Python installation..." -ForegroundColor Yellow
try {
    $pythonVersion = python --version 2>&1
    Write-Host "✓ Python found: $pythonVersion" -ForegroundColor Green
} catch {
    Write-Host "✗ Python not found! Please install Python 3.10+ from https://www.python.org/downloads/" -ForegroundColor Red
    exit 1
}

# Check if in correct directory
Write-Host "[2/7] Checking project directory..." -ForegroundColor Yellow
if (!(Test-Path "app.py")) {
    Write-Host "✗ Please run this script from the DocuMind directory!" -ForegroundColor Red
    exit 1
}
Write-Host "✓ In correct directory" -ForegroundColor Green

# Create virtual environment if it doesn't exist
Write-Host "[3/7] Setting up virtual environment..." -ForegroundColor Yellow
if (!(Test-Path "venv")) {
    Write-Host "Creating virtual environment..." -ForegroundColor Cyan
    python -m venv venv
    Write-Host "✓ Virtual environment created" -ForegroundColor Green
} else {
    Write-Host "✓ Virtual environment already exists" -ForegroundColor Green
}

# Activate virtual environment
Write-Host "[4/7] Activating virtual environment..." -ForegroundColor Yellow
& ".\venv\Scripts\Activate.ps1"
Write-Host "✓ Virtual environment activated" -ForegroundColor Green

# Install dependencies
Write-Host "[5/7] Installing dependencies..." -ForegroundColor Yellow
Write-Host "This may take a few minutes..." -ForegroundColor Cyan
pip install --upgrade pip --quiet
pip install -r requirements.txt --quiet
Write-Host "✓ Dependencies installed" -ForegroundColor Green

# Check for .env file
Write-Host "[6/7] Checking environment configuration..." -ForegroundColor Yellow
if (!(Test-Path ".env")) {
    Write-Host "Creating .env file from template..." -ForegroundColor Cyan
    Copy-Item ".env.example" ".env"
    Write-Host "⚠ IMPORTANT: Please edit .env file and add your OpenAI API key!" -ForegroundColor Yellow
    Write-Host "  Run: notepad .env" -ForegroundColor Yellow
    
    $response = Read-Host "Have you added your OpenAI API key to .env? (y/n)"
    if ($response -ne "y") {
        Write-Host "Please add your OpenAI API key to the .env file and run this script again." -ForegroundColor Red
        exit 1
    }
} else {
    Write-Host "✓ .env file exists" -ForegroundColor Green
}

# Start the application
Write-Host "[7/7] Starting DocuMind..." -ForegroundColor Yellow
Write-Host ""
Write-Host "=====================================" -ForegroundColor Green
Write-Host "  DocuMind is ready!" -ForegroundColor Green
Write-Host "=====================================" -ForegroundColor Green
Write-Host ""
Write-Host "API Server will start at: http://localhost:8000" -ForegroundColor Cyan
Write-Host ""
Write-Host "To access the Web UI, open a new terminal and run:" -ForegroundColor Yellow
Write-Host "  cd $(Get-Location)" -ForegroundColor White
Write-Host "  .\venv\Scripts\Activate.ps1" -ForegroundColor White
Write-Host "  streamlit run ui/ui.py" -ForegroundColor White
Write-Host ""
Write-Host "Press Ctrl+C to stop the server" -ForegroundColor Yellow
Write-Host ""

# Start the API server
python app.py
