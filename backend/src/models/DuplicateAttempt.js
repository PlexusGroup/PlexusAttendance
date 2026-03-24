const mongoose = require('mongoose');

const duplicateAttemptSchema = new mongoose.Schema(
  {
    nrc: { type: String, required: true, trim: true, index: true },
    attemptedName: { type: String, trim: true },
    sourceIp: { type: String, trim: true }
  },
  {
    timestamps: { createdAt: true, updatedAt: false }
  }
);

module.exports = mongoose.model('DuplicateAttempt', duplicateAttemptSchema);
