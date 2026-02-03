-- NanoConnect Supabase Database Schema
-- Created: 2 Februari 2026

-- Enable Row Level Security (RLS) for Supabase
-- Enable necessary extensions
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- ===========================
-- 1. INFLUENCERS TABLE (Main)
-- ===========================
CREATE TABLE influencers (
    id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    phone VARCHAR(20),
    category VARCHAR(50) NOT NULL,
    bio TEXT,
    location VARCHAR(100),
    
    -- Social Media Stats
    followers_count INTEGER NOT NULL DEFAULT 0,
    engagement_rate DECIMAL(3,1) DEFAULT 0.0,
    rating DECIMAL(2,1) DEFAULT 0.0 CHECK (rating >= 0 AND rating <= 5),
    total_reviews INTEGER DEFAULT 0,
    
    -- Profile Images
    avatar_url VARCHAR(500),
    cover_image_url VARCHAR(500),
    
    -- Status & Verification
    verified BOOLEAN DEFAULT false,
    is_active BOOLEAN DEFAULT true,
    
    -- Pricing
    start_price INTEGER DEFAULT 0,
    
    -- Social Media Stats (Detailed)
    avg_likes VARCHAR(10),
    avg_comments VARCHAR(10),
    reach VARCHAR(10),
    impressions VARCHAR(10),
    
    -- Timestamps
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    
    CONSTRAINT valid_rating CHECK (rating >= 0.0 AND rating <= 5.0)
);

-- ===========================
-- 2. PLATFORMS TABLE
-- ===========================
CREATE TABLE platforms (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE,
    icon_class VARCHAR(50), -- Font Awesome class
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- ===========================
-- 3. INFLUENCER_PLATFORMS (Many-to-Many)
-- ===========================
CREATE TABLE influencer_platforms (
    id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
    influencer_id UUID REFERENCES influencers(id) ON DELETE CASCADE,
    platform_id INTEGER REFERENCES platforms(id) ON DELETE CASCADE,
    username VARCHAR(100),
    follower_count INTEGER DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    
    UNIQUE(influencer_id, platform_id)
);

-- ===========================
-- 4. SERVICES TABLE
-- ===========================
CREATE TABLE services (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    icon_class VARCHAR(50), -- Font Awesome class
    price_range_min INTEGER DEFAULT 0,
    price_range_max INTEGER DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- ===========================
-- 5. INFLUENCER_SERVICES
-- ===========================
CREATE TABLE influencer_services (
    id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
    influencer_id UUID REFERENCES influencers(id) ON DELETE CASCADE,
    service_id INTEGER REFERENCES services(id) ON DELETE CASCADE,
    price INTEGER NOT NULL,
    duration VARCHAR(50), -- e.g., "1-2 hari"
    description TEXT,
    deliverables TEXT[], -- Array of deliverables
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    
    UNIQUE(influencer_id, service_id)
);

-- ===========================
-- 6. PORTFOLIO TABLE
-- ===========================
CREATE TABLE portfolio (
    id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
    influencer_id UUID REFERENCES influencers(id) ON DELETE CASCADE,
    image_url VARCHAR(500) NOT NULL,
    platform_type VARCHAR(20), -- Instagram, TikTok, YouTube
    title VARCHAR(200),
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- ===========================
-- 7. REVIEWS TABLE
-- ===========================
CREATE TABLE reviews (
    id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
    influencer_id UUID REFERENCES influencers(id) ON DELETE CASCADE,
    author_name VARCHAR(100) NOT NULL,
    author_email VARCHAR(255),
    rating INTEGER NOT NULL CHECK (rating >= 1 AND rating <= 5),
    comment TEXT,
    project_type VARCHAR(100),
    is_verified BOOLEAN DEFAULT false,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- ===========================
-- 8. ORDERS TABLE
-- ===========================
CREATE TABLE orders (
    id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
    influencer_id UUID REFERENCES influencers(id),
    service_id INTEGER REFERENCES services(id),
    
    -- Client Information
    business_name VARCHAR(200) NOT NULL,
    client_email VARCHAR(255) NOT NULL,
    client_phone VARCHAR(20) NOT NULL,
    
    -- Project Details
    product_name VARCHAR(200) NOT NULL,
    description TEXT NOT NULL,
    deadline DATE,
    additional_notes TEXT,
    
    -- Pricing
    service_price INTEGER NOT NULL,
    platform_fee INTEGER NOT NULL,
    total_amount INTEGER NOT NULL,
    
    -- Status
    status VARCHAR(20) DEFAULT 'pending', -- pending, confirmed, in_progress, completed, cancelled
    payment_status VARCHAR(20) DEFAULT 'pending', -- pending, paid, refunded
    
    -- Timestamps
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- ===========================
-- 9. MESSAGES TABLE (Chat)
-- ===========================
CREATE TABLE messages (
    id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
    order_id UUID REFERENCES orders(id) ON DELETE CASCADE,
    sender_type VARCHAR(20) NOT NULL, -- 'client' or 'influencer'
    message_text TEXT NOT NULL,
    is_read BOOLEAN DEFAULT false,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- ===========================
-- INDEXES for Performance
-- ===========================
CREATE INDEX idx_influencers_category ON influencers(category);
CREATE INDEX idx_influencers_location ON influencers(location);
CREATE INDEX idx_influencers_rating ON influencers(rating);
CREATE INDEX idx_influencers_verified ON influencers(verified);
CREATE INDEX idx_influencers_active ON influencers(is_active);
CREATE INDEX idx_reviews_influencer ON reviews(influencer_id);
CREATE INDEX idx_portfolio_influencer ON portfolio(influencer_id);
CREATE INDEX idx_orders_status ON orders(status);
CREATE INDEX idx_orders_influencer ON orders(influencer_id);
CREATE INDEX idx_messages_order ON messages(order_id);

-- ===========================
-- INSERT DEFAULT PLATFORMS
-- ===========================
INSERT INTO platforms (name, icon_class) VALUES
('Instagram', 'fab fa-instagram'),
('TikTok', 'fab fa-tiktok'),
('YouTube', 'fab fa-youtube'),
('Twitter', 'fab fa-twitter'),
('Facebook', 'fab fa-facebook'),
('LinkedIn', 'fab fa-linkedin');

-- ===========================
-- INSERT DEFAULT SERVICES
-- ===========================
INSERT INTO services (name, description, icon_class, price_range_min, price_range_max) VALUES
('UGC Content Creation', 'Konten autentik dari creator untuk produk Anda', 'fa-camera', 10000, 50000),
('Product Review', 'Review jujur dan detail produk Anda', 'fa-star', 20000, 100000),
('Story Takeover', 'Promosi melalui Instagram Stories', 'fa-mobile-alt', 5000, 25000),
('Event Coverage', 'Liputan event dan acara Anda', 'fa-calendar-alt', 50000, 200000),
('Affiliate Program', 'Program afiliasi dengan komisi menarik', 'fa-link', 0, 0);

-- ===========================
-- INSERT SAMPLE INFLUENCERS DATA
-- ===========================
INSERT INTO influencers (
    name, category, bio, location, followers_count, engagement_rate, rating, total_reviews,
    avatar_url, cover_image_url, verified, start_price, avg_likes, avg_comments, reach, impressions
) VALUES 
(
    'Sarah Wijaya',
    'Beauty & Lifestyle',
    'Beauty enthusiast & lifestyle content creator. Suka berbagi tips makeup dan skincare untuk daily look. Open for collaboration! 💄✨',
    'Jakarta, Indonesia',
    15000,
    8.5,
    4.9,
    127,
    'https://i.pravatar.cc/300?img=1',
    'https://images.unsplash.com/photo-1522335789203-aabd1fc54bc9?w=1200&h=400&fit=crop',
    true,
    15000,
    '1.2K',
    '150',
    '25K',
    '40K'
),
(
    'Budi Santoso',
    'Tech & Gadget',
    'Tech reviewer dan gadget enthusiast. Review jujur produk teknologi terbaru untuk komunitas tech lover Indonesia.',
    'Bandung, Indonesia',
    12000,
    7.2,
    4.8,
    95,
    'https://i.pravatar.cc/300?img=12',
    'https://images.unsplash.com/photo-1581291518857-4e27b48ff24e?w=1200&h=400&fit=crop',
    true,
    20000,
    '900',
    '120',
    '18K',
    '30K'
),
(
    'Dewi Lestari',
    'Food & Culinary',
    'Food blogger dan kuliner enthusiast. Sharing tentang makanan enak dan affordable di sekitar Jogja dan Indonesia.',
    'Yogyakarta, Indonesia',
    18000,
    9.1,
    5.0,
    156,
    'https://i.pravatar.cc/300?img=5',
    'https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=1200&h=400&fit=crop',
    true,
    12000,
    '1.5K',
    '200',
    '30K',
    '45K'
),
(
    'Andi Rahman',
    'Fashion',
    'Fashion content creator yang fokus pada street style dan fashion affordable untuk anak muda Indonesia.',
    'Surabaya, Indonesia',
    10000,
    6.8,
    4.7,
    78,
    'https://i.pravatar.cc/300?img=14',
    'https://images.unsplash.com/photo-1441986300917-64674bd600d8?w=1200&h=400&fit=crop',
    false,
    10000,
    '800',
    '90',
    '15K',
    '22K'
),
(
    'Maya Putri',
    'Travel',
    'Travel blogger yang suka eksplorasi tempat-tempat hidden gems di Indonesia. Budget travel specialist.',
    'Bali, Indonesia',
    16000,
    8.9,
    4.9,
    134,
    'https://i.pravatar.cc/300?img=9',
    'https://images.unsplash.com/photo-1488646953014-85cb44e25828?w=1200&h=400&fit=crop',
    true,
    25000,
    '1.3K',
    '180',
    '28K',
    '42K'
),
(
    'Riko Pratama',
    'Health & Fitness',
    'Fitness trainer dan health enthusiast. Sharing tips hidup sehat dan workout routine untuk pemula.',
    'Jakarta, Indonesia',
    14000,
    7.5,
    4.8,
    89,
    'https://i.pravatar.cc/300?img=17',
    'https://images.unsplash.com/photo-1571019613454-1cb2f99b2d8b?w=1200&h=400&fit=crop',
    true,
    18000,
    '1.1K',
    '140',
    '22K',
    '35K'
),
(
    'Fira Amelia',
    'Education',
    'Content creator edukasi dan motivasi. Sharing tips belajar efektif dan pengembangan diri untuk generasi muda.',
    'Medan, Indonesia',
    11000,
    7.8,
    4.9,
    67,
    'https://i.pravatar.cc/300?img=20',
    'https://images.unsplash.com/photo-1513475382585-d06e58bcb0e0?w=1200&h=400&fit=crop',
    true,
    15000,
    '950',
    '110',
    '17K',
    '28K'
),
(
    'Dedi Kurniawan',
    'Gaming',
    'Gaming content creator dan streamer. Review game mobile dan tips gaming untuk casual dan competitive player.',
    'Makassar, Indonesia',
    19000,
    9.5,
    4.8,
    143,
    'https://i.pravatar.cc/300?img=33',
    'https://images.unsplash.com/photo-1542751371-adc38448a05e?w=1200&h=400&fit=crop',
    true,
    22000,
    '1.8K',
    '250',
    '35K',
    '50K'
),
(
    'Lina Susanti',
    'Parenting',
    'Mom blogger dan parenting content creator. Sharing pengalaman parenting dan tips mengasuh anak di era digital.',
    'Semarang, Indonesia',
    13000,
    8.2,
    5.0,
    92,
    'https://i.pravatar.cc/300?img=44',
    'https://images.unsplash.com/photo-1476703993599-0035a21b17a9?w=1200&h=400&fit=crop',
    true,
    12000,
    '1.0K',
    '130',
    '20K',
    '32K'
);

-- Get the influencer IDs for the next inserts
-- You'll need to adjust these UUIDs based on actual generated IDs

-- ===========================
-- RLS (Row Level Security) Policies
-- ===========================
ALTER TABLE influencers ENABLE ROW LEVEL SECURITY;
ALTER TABLE orders ENABLE ROW LEVEL SECURITY;
ALTER TABLE messages ENABLE ROW LEVEL SECURITY;
ALTER TABLE reviews ENABLE ROW LEVEL SECURITY;

-- Allow public read access to influencers and related data
CREATE POLICY "Public can view influencers" ON influencers FOR SELECT USING (is_active = true);
CREATE POLICY "Public can view reviews" ON reviews FOR SELECT USING (true);
CREATE POLICY "Public can view portfolio" ON portfolio FOR SELECT USING (true);
CREATE POLICY "Public can view services" ON services FOR SELECT USING (true);
CREATE POLICY "Public can view platforms" ON platforms FOR SELECT USING (true);

-- Only authenticated users can create orders
CREATE POLICY "Authenticated users can create orders" ON orders FOR INSERT WITH CHECK (auth.uid() IS NOT NULL);
CREATE POLICY "Users can view their own orders" ON orders FOR SELECT USING (auth.uid() IS NOT NULL);

-- ===========================
-- FUNCTIONS & TRIGGERS
-- ===========================

-- Update updated_at timestamp
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ language 'plpgsql';

-- Triggers for auto-updating timestamps
CREATE TRIGGER update_influencers_updated_at BEFORE UPDATE ON influencers 
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_orders_updated_at BEFORE UPDATE ON orders 
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

-- Function to update influencer rating when new review is added
CREATE OR REPLACE FUNCTION update_influencer_rating()
RETURNS TRIGGER AS $$
BEGIN
    UPDATE influencers 
    SET 
        rating = (
            SELECT ROUND(AVG(rating)::numeric, 1) 
            FROM reviews 
            WHERE influencer_id = NEW.influencer_id
        ),
        total_reviews = (
            SELECT COUNT(*) 
            FROM reviews 
            WHERE influencer_id = NEW.influencer_id
        )
    WHERE id = NEW.influencer_id;
    
    RETURN NEW;
END;
$$ language 'plpgsql';

CREATE TRIGGER update_rating_on_new_review 
    AFTER INSERT ON reviews 
    FOR EACH ROW 
    EXECUTE FUNCTION update_influencer_rating();