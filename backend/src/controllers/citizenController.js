const { body, param } = require('express-validator');
const User = require('../models/User');
const DuplicateAttempt = require('../models/DuplicateAttempt');
const { generateQrCodeDataUri, toDigitalIdentity } = require('../services/identityService');
const { pathToPublicUrl } = require('../utils/pathToPublicUrl');

const registerValidation = [
  body('name').trim().notEmpty().withMessage('Full name is required'),
  body('nrc').trim().notEmpty().withMessage('NRC number is required'),
  body('dateOfBirth').isISO8601().withMessage('Date of birth must be a valid ISO date')
];

const verifyValidation = [
  param('nrc').trim().notEmpty().withMessage('NRC is required')
];

async function registerCitizen(req, res, next) {
  try {
    const { name, nrc, dateOfBirth } = req.body;
    const requiredFiles = ['portrait', 'nrcFront', 'nrcBack'];

    for (const field of requiredFiles) {
      if (!req.files?.[field]?.[0]) {
        return res.status(400).json({ message: `Missing required image upload: ${field}` });
      }
    }

    const existing = await User.findOne({ nrc });
    if (existing) {
      await DuplicateAttempt.create({
        nrc,
        attemptedName: name,
        sourceIp: req.ip
      });
      return res.status(409).json({ message: 'NRC number already registered' });
    }

    const portraitImage = pathToPublicUrl(req.files.portrait[0].path);
    const nrcFrontImage = pathToPublicUrl(req.files.nrcFront[0].path);
    const nrcBackImage = pathToPublicUrl(req.files.nrcBack[0].path);
    const qrCode = await generateQrCodeDataUri(nrc);

    const user = await User.create({
      name,
      nrc,
      dateOfBirth,
      portraitImage,
      nrcFrontImage,
      nrcBackImage,
      qrCode
    });

    return res.status(201).json({
      message: 'Citizen registered successfully',
      digitalId: toDigitalIdentity(user)
    });
  } catch (error) {
    if (error.code === 11000) {
      return res.status(409).json({ message: 'NRC number already registered' });
    }
    return next(error);
  }
}

async function verifyIdentity(req, res, next) {
  try {
    const { nrc } = req.params;
    const user = await User.findOne({ nrc }).lean();

    if (!user) {
      return res.status(404).json({
        verificationStatus: 'NOT_FOUND',
        nrc
      });
    }

    return res.json({
      verificationStatus: 'VERIFIED',
      identity: {
        name: user.name,
        nrc: user.nrc,
        portrait: user.portraitImage,
        dateOfBirth: user.dateOfBirth,
        qrCode: user.qrCode
      }
    });
  } catch (error) {
    return next(error);
  }
}

module.exports = {
  registerValidation,
  verifyValidation,
  registerCitizen,
  verifyIdentity
};
