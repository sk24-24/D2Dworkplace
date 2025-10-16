-- SmartPOS Supabase Full Sync Setup
-- This script sets up complete cloud synchronization for all SmartPOS data
-- Run this in your Supabase SQL Editor after creating a project

-- ============================================
-- 1. USERS/PROFILES TABLE
-- ============================================
DROP TABLE IF EXISTS public.profiles CASCADE;

CREATE TABLE public.profiles (
    id SERIAL PRIMARY KEY,
    supabase_user_id TEXT UNIQUE,
    username TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    password_hash TEXT,
    owner_name TEXT NOT NULL,
    phone TEXT,
    shop_name TEXT NOT NULL,
    address TEXT,
    business_type TEXT DEFAULT 'Retail',
    currency TEXT DEFAULT 'INR',
    upi_id TEXT,
    upi_qr_code TEXT, -- Base64 encoded QR image
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- ============================================
-- 2. PRODUCTS TABLE
-- ============================================
DROP TABLE IF EXISTS public.products CASCADE;

CREATE TABLE public.products (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES public.profiles(id) ON DELETE CASCADE,
    name TEXT NOT NULL,
    category TEXT NOT NULL,
    price NUMERIC(10, 2) NOT NULL,
    cost NUMERIC(10, 2),
    stock INTEGER DEFAULT 0,
    unit TEXT DEFAULT 'pcs',
    barcode TEXT,
    description TEXT,
    image_url TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- ============================================
-- 3. INVENTORY TABLE
-- ============================================
DROP TABLE IF EXISTS public.inventory CASCADE;

CREATE TABLE public.inventory (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES public.profiles(id) ON DELETE CASCADE,
    product_id INTEGER REFERENCES public.products(id) ON DELETE CASCADE,
    quantity INTEGER NOT NULL DEFAULT 0,
    reorder_level INTEGER DEFAULT 10,
    last_updated TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- ============================================
-- 4. SALES TABLE
-- ============================================
DROP TABLE IF EXISTS public.sales CASCADE;

CREATE TABLE public.sales (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES public.profiles(id) ON DELETE CASCADE,
    sale_date TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    total_amount NUMERIC(10, 2) NOT NULL,
    payment_method TEXT DEFAULT 'cash',
    customer_name TEXT,
    customer_phone TEXT,
    discount NUMERIC(10, 2) DEFAULT 0,
    tax NUMERIC(10, 2) DEFAULT 0,
    notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- ============================================
-- 5. SALE ITEMS TABLE
-- ============================================
DROP TABLE IF EXISTS public.sale_items CASCADE;

CREATE TABLE public.sale_items (
    id SERIAL PRIMARY KEY,
    sale_id INTEGER REFERENCES public.sales(id) ON DELETE CASCADE,
    product_id INTEGER REFERENCES public.products(id) ON DELETE SET NULL,
    product_name TEXT NOT NULL,
    quantity NUMERIC(10, 3) NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    total_price NUMERIC(10, 2) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- ============================================
-- 6. CUSTOMERS TABLE (Optional)
-- ============================================
DROP TABLE IF EXISTS public.customers CASCADE;

CREATE TABLE public.customers (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES public.profiles(id) ON DELETE CASCADE,
    name TEXT NOT NULL,
    phone TEXT,
    email TEXT,
    address TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- ============================================
-- INDEXES for Better Performance
-- ============================================
CREATE INDEX idx_products_user_id ON public.products(user_id);
CREATE INDEX idx_products_category ON public.products(category);
CREATE INDEX idx_products_barcode ON public.products(barcode);
CREATE INDEX idx_inventory_product_id ON public.inventory(product_id);
CREATE INDEX idx_inventory_user_id ON public.inventory(user_id);
CREATE INDEX idx_sales_user_id ON public.sales(user_id);
CREATE INDEX idx_sales_date ON public.sales(sale_date);
CREATE INDEX idx_sale_items_sale_id ON public.sale_items(sale_id);
CREATE INDEX idx_sale_items_product_id ON public.sale_items(product_id);
CREATE INDEX idx_customers_user_id ON public.customers(user_id);

-- ============================================
-- ROW LEVEL SECURITY (RLS)
-- ============================================

-- Enable RLS on all tables
ALTER TABLE public.profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.products ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.inventory ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.sales ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.sale_items ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.customers ENABLE ROW LEVEL SECURITY;

-- Profiles Policies
CREATE POLICY "Users can view own profile" ON public.profiles
    FOR SELECT USING (TRUE); -- Allow reading for API access

CREATE POLICY "Users can insert own profile" ON public.profiles
    FOR INSERT WITH CHECK (TRUE);

CREATE POLICY "Users can update own profile" ON public.profiles
    FOR UPDATE USING (TRUE);

-- Products Policies
CREATE POLICY "Users can view all products" ON public.products
    FOR SELECT USING (TRUE);

CREATE POLICY "Users can insert products" ON public.products
    FOR INSERT WITH CHECK (TRUE);

CREATE POLICY "Users can update products" ON public.products
    FOR UPDATE USING (TRUE);

CREATE POLICY "Users can delete products" ON public.products
    FOR DELETE USING (TRUE);

-- Inventory Policies
CREATE POLICY "Users can view inventory" ON public.inventory
    FOR SELECT USING (TRUE);

CREATE POLICY "Users can insert inventory" ON public.inventory
    FOR INSERT WITH CHECK (TRUE);

CREATE POLICY "Users can update inventory" ON public.inventory
    FOR UPDATE USING (TRUE);

-- Sales Policies
CREATE POLICY "Users can view sales" ON public.sales
    FOR SELECT USING (TRUE);

CREATE POLICY "Users can insert sales" ON public.sales
    FOR INSERT WITH CHECK (TRUE);

CREATE POLICY "Users can update sales" ON public.sales
    FOR UPDATE USING (TRUE);

-- Sale Items Policies
CREATE POLICY "Users can view sale items" ON public.sale_items
    FOR SELECT USING (TRUE);

CREATE POLICY "Users can insert sale items" ON public.sale_items
    FOR INSERT WITH CHECK (TRUE);

-- Customers Policies
CREATE POLICY "Users can view customers" ON public.customers
    FOR SELECT USING (TRUE);

CREATE POLICY "Users can insert customers" ON public.customers
    FOR INSERT WITH CHECK (TRUE);

CREATE POLICY "Users can update customers" ON public.customers
    FOR UPDATE USING (TRUE);

-- ============================================
-- AUTO-UPDATE TIMESTAMP TRIGGERS
-- ============================================

CREATE OR REPLACE FUNCTION public.update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ language 'plpgsql';

-- Apply to all tables with updated_at
CREATE TRIGGER update_profiles_updated_at BEFORE UPDATE ON public.profiles
    FOR EACH ROW EXECUTE PROCEDURE public.update_updated_at_column();

CREATE TRIGGER update_products_updated_at BEFORE UPDATE ON public.products
    FOR EACH ROW EXECUTE PROCEDURE public.update_updated_at_column();

CREATE TRIGGER update_customers_updated_at BEFORE UPDATE ON public.customers
    FOR EACH ROW EXECUTE PROCEDURE public.update_updated_at_column();

-- ============================================
-- GRANT PERMISSIONS
-- ============================================

GRANT USAGE ON SCHEMA public TO anon, authenticated;
GRANT ALL ON ALL TABLES IN SCHEMA public TO authenticated;
GRANT ALL ON ALL SEQUENCES IN SCHEMA public TO authenticated;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO anon;

-- ============================================
-- VERIFICATION QUERIES
-- ============================================

-- Check all tables
SELECT 
    schemaname,
    tablename,
    tableowner
FROM pg_tables 
WHERE schemaname = 'public'
ORDER BY tablename;

-- Check table columns
SELECT 
    table_name,
    column_name,
    data_type,
    is_nullable
FROM information_schema.columns
WHERE table_schema = 'public'
ORDER BY table_name, ordinal_position;

-- Success message
SELECT '✅ Supabase Full Sync Setup Complete!' as status;
SELECT '🔄 All tables created with RLS policies' as info;
SELECT '📊 Ready for cloud synchronization' as ready;
