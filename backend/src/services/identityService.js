const QRCode = require('qrcode');

async function generateQrCodeDataUri(nrc) {
  return QRCode.toDataURL(nrc, {
    errorCorrectionLevel: 'M',
    margin: 1,
    width: 300
  });
}

function toDigitalIdentity(userDoc) {
  return {
    name: userDoc.name,
    nrc: userDoc.nrc,
    portrait: userDoc.portraitImage,
    qrCode: userDoc.qrCode
  };
}

module.exports = { generateQrCodeDataUri, toDigitalIdentity };
