# Chat & Money Transfer API Backend

A comprehensive FastAPI backend for a chat and money transfer application with real-time messaging, wallet management, and Stripe integration.

## 🚀 Features

- **User Authentication**: JWT-based authentication with phone number registration
- **Real-time Chat**: Messaging system with contacts and group chats
- **Money Transfer**: Peer-to-peer transfers with PIN verification
- **Wallet Management**: Balance tracking and transaction history
- **Stripe Integration**: Secure payment processing for deposits
- **Security**: PIN verification, password hashing, and secure API endpoints
- **Database**: MySQL with automatic migrations using Alembic

## 📋 Prerequisites

- Python 3.8+
- MySQL 8.0+
- Stripe account (for payment processing)

## 🛠️ Installation

### 1. Clone the repository
```bash
git clone <your-repo-url>
cd chat-money-transfer-backend
```

### 2. Create a virtual environment
```bash
python -m venv venv
source venv/bin/activate  # On Windows: venv\Scripts\activate
```

### 3. Install dependencies
```bash
pip install -r requirements.txt
```

### 4. Set up environment variables
Create a `.env` file in the root directory:

```env
# Database Configuration
DATABASE_URL=mysql+aiomysql://root:password@localhost:3306/chat_money_app

# JWT Configuration
SECRET_KEY=your-super-secret-key-change-in-production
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
```

### 5. Set up MySQL Database
```sql
CREATE DATABASE chat_money_app;
CREATE USER 'app_user'@'localhost' IDENTIFIED BY 'your_password';
GRANT ALL PRIVILEGES ON chat_money_app.* TO 'app_user'@'localhost';
FLUSH PRIVILEGES;
```

### 6. Run database migrations
```bash
alembic upgrade head
```

### 7. Start the development server
```bash
uvicorn app.main:app --reload --host 0.0.0.0 --port 8000
```

The API will be available at `http://localhost:8000`

## 📚 API Documentation

Once the server is running, you can access:
- **Interactive API docs**: `http://localhost:8000/docs`
- **ReDoc documentation**: `http://localhost:8000/redoc`

## 🔗 API Endpoints

### Authentication
- `POST /auth/register` - Register new user
- `POST /auth/login` - User login
- `POST /auth/verify-phone` - Verify phone number

### Users & Contacts
- `GET /users/me` - Get current user profile
- `PUT /users/me` - Update user profile
- `GET /users/find?phone=xxxx` - Find user by phone
- `POST /contacts/add` - Add contact
- `GET /contacts` - Get user contacts

### Chats
- `GET /chats` - Get user chats
- `POST /chats` - Create new chat
- `GET /chats/{chat_id}` - Get chat details
- `POST /chats/{chat_id}/message` - Send message
- `PUT /chats/{chat_id}/messages/{message_id}/read` - Mark message as read

### Wallet & Transactions
- `GET /wallet` - Get wallet balance and recent transactions
- `POST /wallet/add-funds` - Start deposit process
- `POST /wallet/transfer` - Transfer money to another user
- `GET /transactions` - Get all transactions
- `GET /transactions/{id}` - Get transaction details

### Stripe Integration
- `POST /stripe/create-payment-intent` - Create payment intent
- `POST /stripe/webhook` - Stripe webhook handler
- `GET /stripe/payment-methods` - Get saved payment methods

## 🔒 Security Features

- **JWT Authentication**: Secure token-based authentication
- **Password Hashing**: Bcrypt password hashing
- **PIN Verification**: 4-digit PIN for sensitive operations
- **Input Validation**: Pydantic schemas for request validation
- **CORS Protection**: Configurable CORS settings
- **SQL Injection Prevention**: Parameterized queries

## 🗄️ Database Schema

### Users Table
- User profiles with authentication data
- Balance tracking
- Phone number verification status

### Chats & Messages
- Chat rooms (individual and group)
- Message history with read status
- Chat participants management

### Transactions
- Money transfers between users
- Stripe payment integration
- Transaction history and status tracking

### Contacts
- User contact management
- Phone number-based contact addition

## 🧪 Testing

Run tests with:
```bash
pytest
```

## 🚀 Production Deployment

### 1. Environment Setup
- Set `DEBUG=false` in production
- Use strong `SECRET_KEY`
- Configure production database URL
- Set up proper CORS origins

### 2. Database Migration
```bash
alembic upgrade head
```

### 3. Run with Production Server
```bash
uvicorn app.main:app --host 0.0.0.0 --port 8000 --workers 4
```

## 📱 Frontend Integration

This backend is designed to work with React Native frontend. Key integration points:

- **Authentication**: JWT tokens for API access
- **Real-time**: WebSocket support for chat (can be added)
- **Payments**: Stripe SDK integration for mobile payments
- **Offline Support**: Transaction queuing for offline scenarios

## 🔧 Configuration

### Database Configuration
The application uses MySQL with async SQLAlchemy. Configure the `DATABASE_URL` in your `.env` file.

### Stripe Configuration
1. Create a Stripe account
2. Get your API keys from the Stripe dashboard
3. Set up webhooks pointing to `/stripe/webhook`
4. Configure webhook events: `payment_intent.succeeded`, `payment_intent.payment_failed`

### CORS Configuration
Update `ALLOWED_ORIGINS` in your `.env` file to include your frontend URLs.

## 🐛 Troubleshooting

### Common Issues

1. **Database Connection Error**
   - Check MySQL service is running
   - Verify database credentials
   - Ensure database exists

2. **Stripe Webhook Issues**
   - Verify webhook secret
   - Check webhook endpoint URL
   - Ensure proper event types are configured

3. **Migration Errors**
   - Check database permissions
   - Verify Alembic configuration
   - Run `alembic current` to check migration status

## 📄 License

This project is licensed under the MIT License.

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests
5. Submit a pull request

## 📞 Support

For support and questions, please open an issue in the repository.
