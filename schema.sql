CREATE TABLE appointment_communication_logs (
    id SERIAL PRIMARY KEY,
    appointment_id VARCHAR(50) NOT NULL,
    patient_id VARCHAR(50) NOT NULL,
    action VARCHAR(50) NOT NULL,
    channel VARCHAR(20) NOT NULL,
    language VARCHAR(10),
    status VARCHAR(20),
    message_content TEXT,
    timestamp TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    metadata JSONB,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE waitlist_patients (
    id SERIAL PRIMARY KEY,
    waitlist_id UUID DEFAULT gen_random_uuid(),
    patient_id VARCHAR(50) NOT NULL,
    preferred_date DATE,
    preferred_time TIME,
    preferred_specialty VARCHAR(100),
    flexibility_days INTEGER DEFAULT 7,
    urgency_level INTEGER CHECK (urgency_level BETWEEN 1 AND 5),
    conditions TEXT[],
    special_requirements TEXT,
    waitlist_since TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    contact_attempts INTEGER DEFAULT 0,
    last_contact TIMESTAMP,
    status VARCHAR(20) DEFAULT 'active',
    priority_score DECIMAL(5,2) DEFAULT 0,
    match_score DECIMAL(5,2),
    previous_attendance_rate DECIMAL(5,2),
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE payment_reminders (
    id SERIAL PRIMARY KEY,
    appointment_id VARCHAR(50) NOT NULL,
    patient_id VARCHAR(50) NOT NULL,
    reminder_level VARCHAR(20),
    amount DECIMAL(10,2),
    payment_url TEXT,
    reminder_date DATE NOT NULL,
    channel VARCHAR(20),
    status VARCHAR(20),
    response_received BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE analytics_daily (
    id SERIAL PRIMARY KEY,
    report_date DATE NOT NULL UNIQUE,
    total_appointments INTEGER,
    attended INTEGER,
    no_shows INTEGER,
    cancelled INTEGER,
    confirmed INTEGER,
    attendance_rate DECIMAL(5,2),
    no_show_rate DECIMAL(5,2),
    confirmation_rate DECIMAL(5,2),
    avg_wait_time_minutes DECIMAL(5,2),
    sms_sent INTEGER,
    sms_delivered INTEGER,
    whatsapp_sent INTEGER,
    whatsapp_delivered INTEGER,
    revenue DECIMAL(10,2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Indexes for performance
CREATE INDEX idx_appointment_logs ON appointment_communication_logs (appointment_id, timestamp);
CREATE INDEX idx_waitlist_status ON waitlist_patients (status, priority_score DESC);
CREATE INDEX idx_payment_reminders ON payment_reminders (reminder_date, status);
CREATE INDEX idx_analytics_date ON analytics_daily (report_date DESC);