#!/bin/bash

# Chat & Money Transfer API - Setup Script

echo "🚀 Setting up Chat & Money Transfer API Backend..."

# Check if Python is installed
if ! command -v python3 &> /dev/null; then
    echo "❌ Python 3 is not installed. Please install Python 3.8+ first."
    exit 1
fi

# Check if MySQL is installed
if ! command -v mysql &> /dev/null; then
    echo "❌ MySQL is not installed. Please install MySQL 8.0+ first."
    exit 1
fi

# Create virtual environment
echo "📦 Creating virtual environment..."
python3 -m venv venv

# Activate virtual environment
echo "🔧 Activating virtual environment..."
source venv/bin/activate

# Install dependencies
echo "📥 Installing dependencies..."
pip install -r requirements.txt

# Create .env file if it doesn't exist
if [ ! -f .env ]; then
    echo "⚙️ Creating .env file..."
    cat > .env << EOF
# Database Configuration
DATABASE_URL=mysql+aiomysql://root:password@localhost:3306/chat_money_app

# JWT Configuration
SECRET_KEY=your-super-secret-key-change-in-production-$(openssl rand -hex 32)
ALGORITHM=HS256
ACCESS_TOKEN_EXPIRE_MINUTES=30

# CORS Configuration
ALLOWED_ORIGINS=["http://localhost:3000", "http://localhost:8081"]

# Stripe Configuration
STRIPE_SECRET_KEY=sk_test_your_stripe_secret_key
STRIPE_PUBLISHABLE_KEY=pk_test_your_stripe_publishable_key
STRIPE_WEBHOOK_SECRET=whsec_your_webhook_secret

# PIN Security
PIN_HASH_ROUNDS=12

# App Settings
APP_NAME=Chat & Money Transfer
DEBUG=true
EOF
    echo "✅ .env file created. Please update the database credentials and Stripe keys."
fi

# Create database
echo "🗄️ Creating database..."
mysql -u root -p -e "CREATE DATABASE IF NOT EXISTS chat_money_app;"

# Run migrations
echo "🔄 Running database migrations..."
alembic upgrade head

echo "✅ Setup complete!"
echo ""
echo "📋 Next steps:"
echo "1. Update the .env file with your database credentials and Stripe keys"
echo "2. Start the development server: uvicorn app.main:app --reload"
echo "3. Visit http://localhost:8000/docs to see the API documentation"
echo ""
echo "🎉 Happy coding!"
