const { sendMail } = require('./functions/sendMail.js');
const { sendSMS } = require('./functions/sendSMS.js');
const { sendNotification } = require('./functions/sendNotification.js');


exports.sendMail = sendMail;
exports.sendSMS = sendSMS;
exports.sendNotification = sendNotification;

