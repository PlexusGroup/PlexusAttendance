const app = require('./app');
const env = require('./config/env');
const { connectDb } = require('./config/db');

async function start() {
  try {
    await connectDb(env.mongoUri);
    app.listen(env.port, () => {
      console.log(`ZamID backend running on port ${env.port}`);
    });
  } catch (error) {
    console.error('Failed to start server:', error);
    process.exit(1);
  }
}

start();
