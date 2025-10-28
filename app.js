#!/usr/bin/env node

/**
 * cPanel Entry Point for License Management System
 * 
 * This file runs the TypeScript server using tsx and is compatible with
 * cPanel's Phusion Passenger Node.js hosting.
 * 
 * How it works:
 * 1. For development: Run with `npm run start:dev` (uses tsx directly)
 * 2. For cPanel: Passenger runs this file, which spawns tsx to execute the TypeScript server
 * 
 * IMPORTANT: Make sure tsx is installed in node_modules when deploying to cPanel
 */

import { spawn } from 'child_process';
import { fileURLToPath } from 'url';
import { dirname, join } from 'path';

const __filename = fileURLToPath(import.meta.url);
const __dirname = dirname(__filename);

// Set production environment if not already set
if (!process.env.NODE_ENV) {
  process.env.NODE_ENV = 'production';
}

// Path to the TypeScript server
const serverPath = join(__dirname, 'server', 'index.ts');

// Find tsx binary
const tsxPath = join(__dirname, 'node_modules', '.bin', 'tsx');

console.log('🚀 Starting License Management System...');
console.log(`📍 Environment: ${process.env.NODE_ENV}`);
console.log(`📦 Server: ${serverPath}`);

// Start the TypeScript server using tsx
// Passenger will set the PORT environment variable automatically
const server = spawn(tsxPath, [serverPath], {
  stdio: 'inherit',
  env: {
    ...process.env,
    NODE_ENV: process.env.NODE_ENV || 'production'
  }
});

server.on('error', (err) => {
  console.error('❌ Failed to start server:', err);
  console.error('💡 Make sure tsx is installed: npm install tsx');
  process.exit(1);
});

server.on('exit', (code) => {
  if (code !== 0 && code !== null) {
    console.log(`⚠️  Server exited with code ${code}`);
  }
  process.exit(code || 0);
});

// Handle termination signals
process.on('SIGTERM', () => {
  console.log('📴 Received SIGTERM, shutting down gracefully...');
  server.kill('SIGTERM');
});

process.on('SIGINT', () => {
  console.log('📴 Received SIGINT, shutting down gracefully...');
  server.kill('SIGINT');
});
