-- Migration: Create users and audio_tracks tables

CREATE TABLE IF NOT EXISTS users (
    id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    password TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS audio_tracks (
    id SERIAL PRIMARY KEY,
    original_filename TEXT NOT NULL,
    original_path TEXT NOT NULL,
    extended_paths JSONB DEFAULT '[]',
    duration INTEGER,
    extended_durations JSONB DEFAULT '[]',
    bpm INTEGER,
    key TEXT,
    format TEXT,
    bitrate INTEGER,
    status TEXT NOT NULL DEFAULT 'uploaded',
    settings JSONB,
    version_count INTEGER NOT NULL DEFAULT 1,
    user_id INTEGER REFERENCES users(id)
);
