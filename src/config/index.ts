// Environment configuration for the application
interface Config {
  API_BASE_URL: string;
  APP_NAME: string;
  APP_VERSION: string;
  isDevelopment: boolean;
  isProduction: boolean;
}

// Get API base URL based on environment
const getApiUrl = () => {
  // Check if we're in development or production environment
  if (typeof window !== 'undefined') {
    const hostname = window.location.hostname;
    const port = window.location.port;
    
    // Development environment: Replit or localhost with dev ports
    const isDev = hostname.includes('replit.dev') || 
                  hostname.includes('localhost') ||
                  port === '5000' ||
                  port === '5001';
    
    if (isDev) {
      // Development: Point to Express backend on port 8000
      // Vite dev server runs on 5000/5001, Express on 8000
      if (hostname.includes('replit.dev')) {
        // On Replit, use relative path (already proxied)
        return '/api';
      } else {
        // Local development: Point to Express server
        return 'http://localhost:8000/api';
      }
    }
  }
  
  // Production deployment (cPanel, etc.)
  // Use relative path - works with any domain
  // Node.js serves both frontend and API together
  return '/api';
};

const config: Config = {
  // API Configuration
  API_BASE_URL: getApiUrl(),
  
  // App Configuration
  APP_NAME: import.meta.env.VITE_APP_NAME || 'License Management System',
  APP_VERSION: import.meta.env.VITE_APP_VERSION || '1.0.0',
  
  // Environment flags
  isDevelopment: import.meta.env.DEV,
  isProduction: import.meta.env.PROD,
};

// Validate required environment variables
if (!config.API_BASE_URL) {
  throw new Error('VITE_API_BASE_URL environment variable is required');
}

// Log configuration in development mode
if (config.isDevelopment) {
  console.log('🔧 App Configuration:', {
    API_BASE_URL: config.API_BASE_URL,
    APP_NAME: config.APP_NAME,
    APP_VERSION: config.APP_VERSION,
    Environment: config.isDevelopment ? 'Development' : 'Production',
    Hostname: typeof window !== 'undefined' ? window.location.hostname : 'server'
  });
}

export default config;