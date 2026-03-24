const express = require('express');
const { handleValidation } = require('../middleware/validate');
const { upload } = require('../middleware/upload');
const {
  registerValidation,
  verifyValidation,
  registerCitizen,
  verifyIdentity
} = require('../controllers/citizenController');

const router = express.Router();

router.post(
  '/register',
  upload.fields([
    { name: 'portrait', maxCount: 1 },
    { name: 'nrcFront', maxCount: 1 },
    { name: 'nrcBack', maxCount: 1 }
  ]),
  registerValidation,
  handleValidation,
  registerCitizen
);

router.get('/verify/:nrc', verifyValidation, handleValidation, verifyIdentity);

module.exports = router;
