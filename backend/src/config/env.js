const path = require('path');
const dotenv = require('dotenv');

dotenv.config();

const env = {
  port: Number(process.env.PORT || 4000),
  mongoUri: process.env.MONGO_URI || 'mongodb://127.0.0.1:27017/zamid',
  basicAuthUser: process.env.BASIC_AUTH_USER || 'admin',
  basicAuthPassword: process.env.BASIC_AUTH_PASSWORD || 'supersecret',
  uploadDir: process.env.UPLOAD_DIR || path.join('src', 'uploads'),
  baseUrl: process.env.BASE_URL || 'http://localhost:4000'
};

module.exports = env;
