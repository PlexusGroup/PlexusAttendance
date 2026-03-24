const mongoose = require('mongoose');

const userSchema = new mongoose.Schema(
  {
    name: { type: String, required: true, trim: true },
    nrc: { type: String, required: true, unique: true, trim: true, index: true },
    dateOfBirth: { type: Date, required: true },
    portraitImage: { type: String, required: true },
    nrcFrontImage: { type: String, required: true },
    nrcBackImage: { type: String, required: true },
    qrCode: { type: String, required: true }
  },
  {
    timestamps: { createdAt: true, updatedAt: true }
  }
);

module.exports = mongoose.model('User', userSchema);
