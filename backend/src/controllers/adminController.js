const User = require('../models/User');
const DuplicateAttempt = require('../models/DuplicateAttempt');

async function getAdminSummary(_req, res, next) {
  try {
    const [users, totalRegistered, duplicateAttempts, recentRegistrations] = await Promise.all([
      User.find().sort({ createdAt: -1 }).lean(),
      User.countDocuments(),
      DuplicateAttempt.find().sort({ createdAt: -1 }).lean(),
      User.countDocuments({
        createdAt: {
          $gte: new Date(Date.now() - 7 * 24 * 60 * 60 * 1000)
        }
      })
    ]);

    return res.json({
      stats: {
        totalRegistered,
        duplicateAttemptCount: duplicateAttempts.length,
        recentRegistrations
      },
      users,
      duplicateAttempts
    });
  } catch (error) {
    return next(error);
  }
}

module.exports = { getAdminSummary };
