const admin = require('./firebaseAdmin');
const { onCall, HttpsError } = require("firebase-functions/v2/https");
const axios = require('axios');

const API_KEY = 'faec7eeb-6031-49a3-9267-9040c60c4767';
const DEVICE_ID = '683b74b6f5c3d1d498e3638e';

exports.sendSMS = onCall({ region: 'europe-north1' }, async (request) => {
    console.log('Function called with request:', request);

    if (!request.auth) {
        throw new HttpsError('unauthenticated', 'You must be logged in to send SMS.');
    }

    const { to, message } = request.data;

    if (!to || !message) {
        throw new HttpsError('invalid-argument', 'SMS data is incomplete.');
    }

    try {
        await axios.post(`https://api.textbee.dev/api/v1/gateway/devices/${DEVICE_ID}/send-sms`, {
            recipients: [to],
            message: message,
        }, {
            headers: {
                'x-api-key': API_KEY,
            },
        });

        console.log('SMS sent successfully');
        return { success: true, message: 'SMS sent successfully' };
    } catch (error) {
        console.error('Error sending SMS:', error);
        throw new HttpsError('internal', 'Failed to send SMS: ' + error.message);
    }
});
