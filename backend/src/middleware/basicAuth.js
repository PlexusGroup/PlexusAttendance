const basicAuth = require('basic-auth');

function requireBasicAuth(expectedUser, expectedPassword) {
  return (req, res, next) => {
    const credentials = basicAuth(req);
    if (!credentials || credentials.name !== expectedUser || credentials.pass !== expectedPassword) {
      res.set('WWW-Authenticate', 'Basic realm="zamid"');
      return res.status(401).json({ message: 'Unauthorized' });
    }
    return next();
  };
}

module.exports = { requireBasicAuth };
