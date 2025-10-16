# D2D Marketplace - AI-Powered Dealer-to-Dealer Wholesale Platform

A comprehensive B2B wholesale marketplace connecting verified dealers across India for bulk trading of vegetables, fruits, dairy, FMCG, and agricultural products. Built with modern web technologies including FastAPI backend and responsive web frontend, featuring AI-powered recommendations and location-based dealer discovery.

🌱 **Empowering Wholesale Dealers** - Transforming the way dealers connect, trade, and grow their businesses.

## D2D Marketplace Features

### 🏪 Dealer Management & KYC
- **Verified Dealers Only**: Complete KYC verification with GST, PAN, and business registration
- **Dealer Types**: Support for Manufacturers, Distributors, Wholesalers, and Retailers
- **Location-Based Discovery**: Find nearby dealers using GPS coordinates and city/state filters
- **Rating & Review System**: Build trust through transparent dealer ratings and feedback
- **Business Profiles**: Comprehensive dealer profiles with establishment year, website, and credentials

### 🛒 Wholesale Product Management
- **Bulk Pricing Tiers**: Automatic bulk pricing when minimum order quantities are met
- **Product Categorization**: Vegetables, Fruits, Dairy, FMCG, Grains, Spices, and more
- **Quality Grading**: A, B, C grade classification for fresh produce
- **Seasonal Products**: Track harvest seasons and origin states for agricultural products
- **Packaging Options**: Box, crate, sack, carton packaging with quantity specifications
- **Brand & Manufacturer Info**: Complete product lineage and brand information

### 🤖 AI-Powered Features
- **Smart Dealer Matching**: AI algorithms match buyers with relevant sellers
- **Price Optimization**: Market analysis and pricing recommendations
- **Demand Forecasting**: Predict product demand based on historical data
- **Product Recommendations**: Suggest trending products and new opportunities
- **Market Insights**: Real-time market trends and competitive analysis

### 📦 D2D Order Management
- **Dealer-to-Dealer Orders**: Complete B2B transaction workflow
- **Order Tracking**: Real-time status updates from placement to delivery
- **Bulk Order Processing**: Handle large quantity orders with special pricing
- **Payment Integration**: Multiple B2B payment options including credit terms
- **Delivery Coordination**: Address management and delivery scheduling

### 📊 Analytics & Insights
- **Trade Volume Analytics**: Track monthly/yearly trading volumes
- **Top Performing Products**: Identify best-selling items and categories
- **Dealer Performance**: Monitor successful transactions and ratings
- **Market Opportunities**: Discover untapped markets and product gaps
- **Revenue Tracking**: Comprehensive financial analytics and reporting

### 🌐 Modern Web Platform
- **Responsive Design**: Mobile-first design that works on all devices
- **Progressive Web App**: App-like experience with offline capabilities
- **Green/Orange Theme**: Modern, professional color scheme for B2B users
- **Intuitive Navigation**: Easy-to-use interface designed for busy dealers

## Technical Architecture

### Backend (FastAPI + SQLAlchemy)
- **FastAPI Framework**: High-performance, modern Python web framework optimized for B2B APIs
- **SQLite Database**: Lightweight database with user-based data isolation
- **Enhanced Models**: Extended user profiles with dealer-specific fields and KYC data
- **D2D Transaction System**: Custom B2B order processing with bulk pricing logic
- **Location Services**: GPS-based dealer discovery and distance calculations
- **Pydantic Schemas**: Type-safe validation for complex B2B data structures
- **JWT Authentication**: Secure dealer authentication with role-based access

### Modern Web Frontend (HTML/CSS/JavaScript)
- **Responsive Web Design**: Mobile-first approach using CSS Grid and Flexbox
- **Modern JavaScript**: ES6+ features with module system for maintainable code
- **Custom Theme System**: CSS variables for consistent green/orange branding
- **Progressive Enhancement**: Core functionality works without JavaScript
- **API Integration**: RESTful communication with FastAPI backend
- **Local Storage**: Client-side data caching for improved performance

## Database Schema

### Enhanced Users Table (Dealers)
- **Basic Info**: Owner name, email, phone, shop name
- **Business Details**: Dealer type, business address, GST/PAN numbers
- **Location Data**: City, state, pincode, GPS coordinates for discovery
- **KYC Information**: Verification status, business registration details
- **Performance Metrics**: Rating, total orders, established year

### Enhanced Products Table
- **Basic Product Info**: Name, description, barcode, SKU
- **Wholesale Pricing**: Regular price, bulk price, minimum order quantity
- **Product Categorization**: Category, brand, manufacturer, origin state
- **Quality Specifications**: Grade, packaging type, shelf life, harvest season
- **Inventory Integration**: Stock levels, availability status

### Dealer Transactions (B2B Orders)
- **Order Information**: Buyer, seller, order number, status
- **Pricing Details**: Subtotal, tax, shipping, bulk discounts applied
- **Delivery Management**: Address, expected/actual delivery dates
- **Communication**: Buyer/seller notes, tracking information
- **Transaction Items**: Product details, quantities, pricing tiers

### Categories & Inventory
- **Product Categories**: Vegetables, Fruits, Dairy, FMCG, Grains, Spices
- **Inventory Management**: Real-time stock tracking, low stock alerts
- **Stock Adjustments**: Audit trail for inventory changes

## Getting Started

### 🚀 Quick Start (Windows)

**Launch D2D Marketplace:**

**Option 1: Enhanced Batch Launcher**
- Double-click `SmartPOS_Web_Launcher.bat` in the root directory

**Option 2: Enhanced PowerShell Launcher**
- Right-click `SmartPOS_Web_Launcher.ps1` and select "Run with PowerShell"

**Features of Enhanced Launchers:**
- ✅ Beautiful console UI with progress indicators
- ✅ Comprehensive prerequisite checking (Python, directories)
- ✅ Automatic dependency installation (pip install)
- ✅ Smart error handling with helpful messages
- ✅ Start D2D Marketplace API on http://127.0.0.1:8000
- ✅ Launch web frontend on local server
- ✅ Auto-open browser to D2D Marketplace landing page
- ✅ Graceful shutdown when you close the launcher
- ✅ Process cleanup (kills Python processes)

**What happens when you run the launcher:**
1. 🔍 Checks if Python 3.8+ is installed
2. 📁 Verifies project directories exist
3. 📦 Installs Python dependencies (requirements.txt)
4. 🚀 Starts D2D Marketplace API server
5. 🌐 Serves web frontend files
6. 🌐 Opens browser to D2D Marketplace landing page
7. ✨ Ready to use D2D Marketplace!

### Prerequisites
- Python 3.8+ with pip
- Web browser (Chrome, Firefox, Safari, Edge)
- Git for version control (optional)

### Backend Setup

1. **Navigate to backend directory:**
```bash
cd smartpos/backend
```

2. **Create virtual environment:**
```bash
python -m venv venv
# Windows
venv\Scripts\activate
# Linux/Mac
source venv/bin/activate
```

3. **Install dependencies:**
```bash
pip install -r requirements.txt
```

4. **Start the development server:**
```bash
# D2D Marketplace API (port 8000)
python main.py
```

5. **Access the application:**
- D2D Marketplace: http://127.0.0.1:8000/ (redirects to landing page)
- API Documentation: http://127.0.0.1:8000/docs
- Health Check: http://127.0.0.1:8000/health

### Frontend Setup

The frontend is now a modern web application that runs directly from the FastAPI server.

**Web Frontend Files:**
- Landing page: `web-frontend/d2d-landing.html`
- Dealer registration: `web-frontend/d2d-register.html`
- Dashboard: `web-frontend/d2d-dashboard.html`
- Styles: `web-frontend/css/d2d-theme.css`

**No additional setup required** - the web frontend is served automatically when you start the backend server.

## API Endpoints

### Authentication & User Management
- `POST /auth/login` - Dealer login with email/password
- `POST /auth/json-login` - JSON-based login for frontend
- `POST /users` - Create new dealer account with KYC data
- `GET /users/me` - Get current dealer profile
- `PUT /users/me` - Update dealer profile and business details

### Product Management
- `GET /products` - List products with wholesale pricing
- `POST /products` - Create new product with bulk pricing tiers
- `PUT /products/{id}` - Update product and pricing information
- `DELETE /products/{id}` - Delete product (soft delete)
- `GET /products/recommendations` - Get AI-powered product recommendations

### Dealer Discovery & Search
- `GET /dealers/search` - Search for nearby dealers by location/type
- `GET /dealers/{dealer_id}/products` - Get products from a specific dealer

### D2D Order Management
- `POST /orders/dealer-transaction` - Create new B2B order
- `GET /orders/my-orders` - Get dealer's buying/selling orders
- `PUT /orders/{transaction_id}/status` - Update order status

### Inventory Management
- `GET /inventory` - Get inventory levels with low stock alerts
- `PUT /inventory/{product_id}` - Update inventory levels
- `GET /inventory/low-stock` - Get products with low stock

### Categories & Analytics
- `GET /categories` - List product categories
- `POST /categories` - Create new category
- `GET /health` - API health check

## Dealer Guide

### Getting Started as a Dealer
1. **Visit Landing Page**: Navigate to the D2D Marketplace landing page
2. **Register as Dealer**: Complete 3-step registration with KYC verification
   - Basic information (name, email, phone, business name)
   - Business location and details
   - KYC verification (GST, PAN, business registration)
3. **Await Verification**: KYC verification typically takes 24-48 hours
4. **Access Dashboard**: Login to your personalized dealer dashboard
5. **Set Up Profile**: Complete business profile with photos and descriptions

### Managing Your Products
1. **Add Products**: Create product listings with wholesale pricing
2. **Set Bulk Pricing**: Configure minimum order quantities and bulk rates
3. **Manage Categories**: Organize products by Vegetables, Fruits, Dairy, etc.
4. **Update Inventory**: Keep stock levels current for accurate availability
5. **Monitor Performance**: Track which products are selling well

### Finding Trading Partners
1. **Search Dealers**: Use location-based search to find nearby dealers
2. **Filter by Type**: Find Manufacturers, Distributors, Wholesalers, or Retailers
3. **Check Ratings**: Review dealer ratings and verification status
4. **Browse Products**: Explore products from different dealers
5. **AI Recommendations**: Get smart suggestions for potential trading partners

### Processing B2B Orders
1. **Browse Products**: Search products from verified dealers
2. **Check Bulk Pricing**: See automatic discounts for larger quantities
3. **Place Orders**: Create dealer-to-dealer transactions
4. **Track Progress**: Monitor order status from placement to delivery
5. **Manage Payments**: Handle B2B payment terms and methods
6. **Rate Experience**: Provide feedback to build trust in the marketplace

## Development Notes

### Architecture Decisions
- **Dealer-Centric Design**: Each dealer has isolated data while enabling B2B connections
- **Wholesale Focus**: Optimized for bulk trading and B2B transactions
- **Location-Based Services**: GPS integration for dealer discovery
- **Modern Web Stack**: Responsive web design without mobile app complexity
- **KYC Integration**: Built-in business verification system

### Current Status
- **Phase 1 Complete**: Core D2D marketplace functionality implemented
- **Frontend**: Modern responsive web interface with green/orange theme
- **Backend**: Enhanced FastAPI with B2B-specific endpoints
- **Database**: Extended models for dealer profiles and B2B transactions
- **Ready for Testing**: All major features functional for pilot testing

## Roadmap

### Phase 2 - Enhanced Features (Q1 2025)
- **Advanced AI Recommendations**: Machine learning for better dealer matching
- **Real-time Chat**: Built-in communication between dealers
- **Payment Gateway Integration**: Secure B2B payment processing
- **Mobile App**: Native iOS/Android apps for dealers on-the-go
- **Advanced Analytics**: Market trends, demand forecasting, profit analysis
- **Photo Upload**: Product images and dealer verification photos

### Phase 3 - Scale & Integration (Q2 2025)
- **Logistics Integration**: Partnership with shipping and logistics providers
- **Banking Integration**: Working capital loans and trade finance
- **Government Integration**: APMC market data, mandi prices
- **Quality Certification**: Third-party quality verification services
- **Multi-language Support**: Hindi, Tamil, Telugu, and other regional languages
- **Seasonal Planning**: Crop planning and harvest forecasting tools

### Technical Roadmap
- **Performance Optimization**: Redis caching, database optimization
- **Security Enhancements**: Advanced fraud detection, secure payments
- **Scalability**: Multi-region deployment, load balancing
- **API Expansion**: Webhooks, third-party integrations
- **Mobile-First PWA**: Offline capability, push notifications
- **Cloud Migration**: AWS/Azure deployment with auto-scaling

## Contact & Support

For questions, support, or business inquiries:
- 📧 Email: support@d2dmarketplace.com
- 📞 Phone: +91-XXXX-XXXXX
- 🌐 Website: [Coming Soon]

### For Developers
- API Documentation: Available at `/docs` endpoint when running locally
- GitHub Issues: Use for bug reports and feature requests
- Development Setup: Follow the Getting Started guide above

## License

D2D Marketplace - All rights reserved.
Built with ❤️ for Indian wholesale dealers.
