# PowerShell run script for Anemia_Predictor
# Usage: Open PowerShell, navigate to this project folder, then run: .\run.ps1

# Stop on first error
$ErrorActionPreference = 'Stop'

# Create and activate virtual environment
$venvDir = ".venv"
if (-not (Test-Path $venvDir)) {
    Write-Host "Creating virtual environment in $venvDir..."
    python -m venv $venvDir
}

# Activate venv
$activate = Join-Path $venvDir "Scripts\Activate.ps1"
if (-not (Test-Path $activate)) {
    Write-Error "Activation script not found at $activate. Ensure Python is installed and 'python -m venv' succeeded."
    exit 1
}

Write-Host "Activating virtual environment..."
. $activate

# Upgrade pip and install requirements
Write-Host "Upgrading pip and installing dependencies from requirements.txt..."
python -m pip install --upgrade pip
if (Test-Path "requirements.txt") {
    # Install pinned dependencies (requirements.txt now pins scikit-learn==1.2.2)
    python -m pip install -r requirements.txt
} else {
    Write-Warning "requirements.txt not found. Skipping pip install."
}

# Check for model and scaler files
if (-not (Test-Path "model.pkl")) {
    Write-Warning "model.pkl not found in project root. The app will print a warning and may not work as expected."
}
if (-not (Test-Path "scaler.pkl")) {
    Write-Warning "scaler.pkl not found in project root. The app will print a warning and may not work as expected."
}

# Optional: set PORT environment variable
if (-not $env:PORT) {
    $env:PORT = 5000
}

Write-Host "Starting Flask app on port $($env:PORT) ..."
python app.py
