const path = require('path');
const express = require('express');
const cors = require('cors');
const morgan = require('morgan');
const env = require('./config/env');
const citizenRoutes = require('./routes/citizenRoutes');
const adminRoutes = require('./routes/adminRoutes');
const { requireBasicAuth } = require('./middleware/basicAuth');

const app = express();

app.use(cors());
app.use(express.json());
app.use(express.urlencoded({ extended: true }));
app.use(morgan('dev'));

app.use('/uploads', express.static(path.resolve(process.cwd(), env.uploadDir)));
app.use('/public', express.static(path.join(__dirname, 'views/public')));

app.get('/', (_req, res) => {
  res.sendFile(path.join(__dirname, 'views/public/index.html'));
});

app.get('/admin', requireBasicAuth(env.basicAuthUser, env.basicAuthPassword), (_req, res) => {
  res.sendFile(path.join(__dirname, 'views/public/admin.html'));
});

app.use('/api/citizens', citizenRoutes);
app.use('/api/admin', requireBasicAuth(env.basicAuthUser, env.basicAuthPassword), adminRoutes);

app.use((err, _req, res, _next) => {
  return res.status(500).json({
    message: err.message || 'Internal server error'
  });
});

module.exports = app;
