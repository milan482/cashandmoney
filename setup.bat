@echo off
REM Chat & Money Transfer API - Setup Script for Windows

echo 🚀 Setting up Chat & Money Transfer API Backend...

REM Check if Python is installed
python --version >nul 2>&1
if errorlevel 1 (
    echo ❌ Python is not installed. Please install Python 3.8+ first.
    pause
    exit /b 1
)

REM Create virtual environment
echo 📦 Creating virtual environment...
python -m venv venv

REM Activate virtual environment
echo 🔧 Activating virtual environment...
call venv\Scripts\activate.bat

REM Install dependencies
echo 📥 Installing dependencies...
pip install -r requirements.txt

REM Create .env file if it doesn't exist
if not exist .env (
    echo ⚙️ Creating .env file...
    (
        echo # Database Configuration
        echo DATABASE_URL=mysql+aiomysql://root:password@localhost:3306/chat_money_app
        echo.
        echo # JWT Configuration
        echo SECRET_KEY=your-super-secret-key-change-in-production
        echo ALGORITHM=HS256
        echo ACCESS_TOKEN_EXPIRE_MINUTES=30
        echo.
        echo # CORS Configuration
        echo ALLOWED_ORIGINS=["http://localhost:3000", "http://localhost:8081"]
        echo.
        echo # Stripe Configuration
        echo STRIPE_SECRET_KEY=sk_test_your_stripe_secret_key
        echo STRIPE_PUBLISHABLE_KEY=pk_test_your_stripe_publishable_key
        echo STRIPE_WEBHOOK_SECRET=whsec_your_webhook_secret
        echo.
        echo # PIN Security
        echo PIN_HASH_ROUNDS=12
        echo.
        echo # App Settings
        echo APP_NAME=Chat & Money Transfer
        echo DEBUG=true
    ) > .env
    echo ✅ .env file created. Please update the database credentials and Stripe keys.
)

echo ✅ Setup complete!
echo.
echo 📋 Next steps:
echo 1. Update the .env file with your database credentials and Stripe keys
echo 2. Start the development server: uvicorn app.main:app --reload
echo 3. Visit http://localhost:8000/docs to see the API documentation
echo.
echo 🎉 Happy coding!
pause
