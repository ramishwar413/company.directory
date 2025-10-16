/*
  # Create companies table and seed with sample data

  ## Overview
  This migration creates the companies directory database structure with comprehensive sample data
  for a professional company listing application.

  ## New Tables
  
  ### `companies`
  - `id` (uuid, primary key) - Unique identifier for each company
  - `name` (text, not null) - Company name
  - `industry` (text, not null) - Industry sector (e.g., Technology, Finance, Healthcare)
  - `location` (text, not null) - Company headquarters location
  - `description` (text) - Brief company description
  - `employee_count` (integer) - Number of employees
  - `founded_year` (integer) - Year the company was founded
  - `website` (text) - Company website URL
  - `logo_url` (text) - URL to company logo image
  - `created_at` (timestamptz) - Record creation timestamp
  - `updated_at` (timestamptz) - Last update timestamp

  ## Security
  - Enable Row Level Security (RLS) on companies table
  - Add policy for public read access (SELECT) since this is a public directory
  - No write access policies as data is managed internally

  ## Indexes
  - Create indexes on commonly filtered/searched columns for performance:
    - name (for search queries)
    - industry (for filtering)
    - location (for filtering)

  ## Sample Data
  - Seeds 50 diverse companies across various industries and locations
  - Includes technology, finance, healthcare, retail, manufacturing, and more
  - Companies from major cities worldwide
*/

-- Create companies table
CREATE TABLE IF NOT EXISTS companies (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  name text NOT NULL,
  industry text NOT NULL,
  location text NOT NULL,
  description text,
  employee_count integer DEFAULT 0,
  founded_year integer,
  website text,
  logo_url text,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);

-- Create indexes for performance
CREATE INDEX IF NOT EXISTS idx_companies_name ON companies(name);
CREATE INDEX IF NOT EXISTS idx_companies_industry ON companies(industry);
CREATE INDEX IF NOT EXISTS idx_companies_location ON companies(location);

-- Enable RLS
ALTER TABLE companies ENABLE ROW LEVEL SECURITY;

-- Create policy for public read access
CREATE POLICY "Public can view all companies"
  ON companies
  FOR SELECT
  TO anon
  USING (true);

CREATE POLICY "Authenticated users can view all companies"
  ON companies
  FOR SELECT
  TO authenticated
  USING (true);

-- Insert sample data
INSERT INTO companies (name, industry, location, description, employee_count, founded_year, website) VALUES
  ('TechVision Inc', 'Technology', 'San Francisco, CA', 'Leading provider of AI-powered analytics solutions for enterprise clients', 250, 2015, 'https://techvision.example.com'),
  ('Global Finance Corp', 'Finance', 'New York, NY', 'International investment banking and wealth management services', 5000, 1998, 'https://globalfinance.example.com'),
  ('HealthCare Plus', 'Healthcare', 'Boston, MA', 'Innovative healthcare technology and telemedicine platform', 800, 2018, 'https://healthcareplus.example.com'),
  ('RetailMart', 'Retail', 'Seattle, WA', 'E-commerce platform revolutionizing online shopping experience', 1200, 2010, 'https://retailmart.example.com'),
  ('AutoMotive Solutions', 'Manufacturing', 'Detroit, MI', 'Electric vehicle manufacturing and sustainable transportation', 3500, 2012, 'https://automotive.example.com'),
  ('EduTech Learning', 'Education', 'Austin, TX', 'Online learning platform with interactive courses and certifications', 450, 2016, 'https://edutech.example.com'),
  ('GreenEnergy Co', 'Energy', 'Denver, CO', 'Renewable energy solutions and solar panel installation', 600, 2014, 'https://greenenergy.example.com'),
  ('CloudSync Systems', 'Technology', 'Seattle, WA', 'Cloud infrastructure and data synchronization services', 320, 2017, 'https://cloudsync.example.com'),
  ('MediPharm Labs', 'Healthcare', 'San Diego, CA', 'Pharmaceutical research and drug development company', 950, 2005, 'https://medipharm.example.com'),
  ('FoodDelivery Express', 'Food & Beverage', 'Los Angeles, CA', 'Fast food delivery service connecting restaurants with customers', 2000, 2019, 'https://fooddelivery.example.com'),
  ('FinTech Innovations', 'Finance', 'San Francisco, CA', 'Digital payment solutions and cryptocurrency exchange platform', 400, 2016, 'https://fintech.example.com'),
  ('DataStream Analytics', 'Technology', 'Chicago, IL', 'Big data analytics and business intelligence software', 280, 2015, 'https://datastream.example.com'),
  ('RealEstate Pro', 'Real Estate', 'Miami, FL', 'Property management and real estate investment platform', 150, 2013, 'https://realestate.example.com'),
  ('Fashion Forward', 'Retail', 'New York, NY', 'Online fashion marketplace with sustainable clothing brands', 500, 2017, 'https://fashionforward.example.com'),
  ('BioTech Research', 'Healthcare', 'Cambridge, MA', 'Biotechnology research and genetic testing services', 700, 2008, 'https://biotech.example.com'),
  ('GameStudio Interactive', 'Entertainment', 'Los Angeles, CA', 'Video game development and publishing company', 350, 2011, 'https://gamestudio.example.com'),
  ('LegalTech Services', 'Legal', 'Washington, DC', 'Legal document automation and case management software', 180, 2018, 'https://legaltech.example.com'),
  ('SocialConnect Media', 'Technology', 'Palo Alto, CA', 'Social media management and marketing automation tools', 220, 2019, 'https://socialconnect.example.com'),
  ('InsureTech Group', 'Insurance', 'Hartford, CT', 'Digital insurance platform with AI-powered risk assessment', 550, 2016, 'https://insuretech.example.com'),
  ('LogiChain Solutions', 'Logistics', 'Atlanta, GA', 'Supply chain management and logistics optimization software', 420, 2014, 'https://logichain.example.com'),
  ('CyberSecure Systems', 'Technology', 'Austin, TX', 'Cybersecurity solutions and threat detection services', 380, 2015, 'https://cybersecure.example.com'),
  ('TravelBook Agency', 'Travel', 'Orlando, FL', 'Online travel booking and vacation planning platform', 290, 2012, 'https://travelbook.example.com'),
  ('AgriTech Farms', 'Agriculture', 'Des Moines, IA', 'Smart farming technology and agricultural automation', 240, 2017, 'https://agritech.example.com'),
  ('MediaStream Productions', 'Entertainment', 'Los Angeles, CA', 'Video streaming service and content production studio', 850, 2016, 'https://mediastream.example.com'),
  ('RoboTech Industries', 'Manufacturing', 'Pittsburgh, PA', 'Industrial robotics and automation solutions', 480, 2010, 'https://robotech.example.com'),
  ('FitnessTrack Pro', 'Health & Wellness', 'San Francisco, CA', 'Fitness tracking app and personalized workout programs', 160, 2018, 'https://fitnesstrack.example.com'),
  ('ConsultPro Services', 'Consulting', 'Boston, MA', 'Management consulting and business strategy services', 720, 2006, 'https://consultpro.example.com'),
  ('SpaceVenture Labs', 'Aerospace', 'Houston, TX', 'Commercial space exploration and satellite technology', 650, 2015, 'https://spaceventure.example.com'),
  ('EcoPackaging Corp', 'Manufacturing', 'Portland, OR', 'Sustainable packaging solutions and eco-friendly materials', 310, 2016, 'https://ecopackaging.example.com'),
  ('VirtualReality Studios', 'Technology', 'San Francisco, CA', 'VR/AR development and immersive experience creation', 270, 2017, 'https://vrstudios.example.com'),
  ('SmartHome Tech', 'Technology', 'Seattle, WA', 'IoT devices and smart home automation systems', 390, 2014, 'https://smarthome.example.com'),
  ('PetCare Solutions', 'Consumer Goods', 'Denver, CO', 'Pet health products and veterinary telemedicine services', 200, 2019, 'https://petcare.example.com'),
  ('ConstructBuild Pro', 'Construction', 'Dallas, TX', 'Construction project management and building materials', 880, 2009, 'https://constructbuild.example.com'),
  ('MusicStream Plus', 'Entertainment', 'Nashville, TN', 'Music streaming service and artist collaboration platform', 340, 2015, 'https://musicstream.example.com'),
  ('EventPlanner Elite', 'Events', 'Las Vegas, NV', 'Event management software and venue booking platform', 190, 2017, 'https://eventplanner.example.com'),
  ('CleanEnergy Systems', 'Energy', 'Phoenix, AZ', 'Energy efficiency solutions and smart grid technology', 430, 2013, 'https://cleanenergy.example.com'),
  ('FashionTech Retail', 'Retail', 'New York, NY', 'AI-powered virtual fitting rooms and fashion recommendations', 260, 2018, 'https://fashiontech.example.com'),
  ('DroneDelivery Services', 'Logistics', 'San Francisco, CA', 'Autonomous drone delivery for last-mile logistics', 180, 2019, 'https://dronedelivery.example.com'),
  ('QuantumCompute Labs', 'Technology', 'Boston, MA', 'Quantum computing research and cloud computing services', 210, 2016, 'https://quantumcompute.example.com'),
  ('WaterTech Innovations', 'Utilities', 'San Diego, CA', 'Water purification technology and conservation solutions', 300, 2014, 'https://watertech.example.com'),
  ('AutonomousDrive Corp', 'Automotive', 'Detroit, MI', 'Self-driving vehicle technology and autonomous systems', 920, 2015, 'https://autonomousdrive.example.com'),
  ('BlockChain Ventures', 'Finance', 'New York, NY', 'Blockchain development and decentralized finance solutions', 250, 2017, 'https://blockchain.example.com'),
  ('NanoTech Materials', 'Manufacturing', 'San Jose, CA', 'Nanotechnology materials and advanced manufacturing', 370, 2011, 'https://nanotech.example.com'),
  ('LanguageLearn AI', 'Education', 'Seattle, WA', 'AI-powered language learning platform with native speakers', 280, 2018, 'https://languagelearn.example.com'),
  ('SecureCloud Hosting', 'Technology', 'Chicago, IL', 'Secure cloud hosting and data center services', 460, 2012, 'https://securecloud.example.com'),
  ('OrganicFoods Market', 'Food & Beverage', 'Portland, OR', 'Organic food delivery and sustainable farming marketplace', 330, 2016, 'https://organicfoods.example.com'),
  ('AIDoctor Diagnostics', 'Healthcare', 'San Francisco, CA', 'AI-powered medical diagnostics and patient monitoring', 410, 2017, 'https://aidoctor.example.com'),
  ('MarineShipping Global', 'Logistics', 'Seattle, WA', 'International shipping and freight forwarding services', 1100, 2004, 'https://marineshipping.example.com'),
  ('SolarPanel Tech', 'Energy', 'Los Angeles, CA', 'Solar panel manufacturing and renewable energy installation', 520, 2013, 'https://solarpanel.example.com'),
  ('VoiceAssist AI', 'Technology', 'Austin, TX', 'Voice recognition technology and AI assistant development', 230, 2019, 'https://voiceassist.example.com');
