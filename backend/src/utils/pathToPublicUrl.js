const path = require('path');
const env = require('../config/env');

function pathToPublicUrl(absoluteFilePath) {
  const fileName = path.basename(absoluteFilePath);
  return `${env.baseUrl}/uploads/${fileName}`;
}

module.exports = { pathToPublicUrl };
