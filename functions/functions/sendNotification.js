const admin = require('./firebaseAdmin');
const { onCall, HttpsError } = require("firebase-functions/v2/https");
const axios = require('axios');

const API_KEY = 'faec7eeb-6031-49a3-9267-9040c60c4767';
const DEVICE_ID = '683b74b6f5c3d1d498e3638e';

exports.sendNotification = onCall({ region: 'europe-north1' }, async (request) => {
    console.log('Function called with request:', request);

    if (!request.auth) {
        throw new HttpsError('unauthenticated', 'You must be logged in to send notifications.');
    }

    const { users, content, subject } = request.data;

    if (!users || !content || !users.length || users.length !== 2) {
        throw new HttpsError('invalid-argument', 'Notification data is incomplete. Need exactly 2 users.');
    }

    const errors = [];
    const successes = [];

    try {
        // Send emails
        const db = admin.firestore();
        for (const user of users) {
            if (user.email) {
                try {
                    await db.collection('mail').add({
                        to: user.email,
                        message: {
                            subject: subject,
                            html: content,
                        },
                    });
                    successes.push(`Email sent to ${user.email}`);
                } catch (error) {
                    errors.push(`Failed to send email to ${user.email}: ${error.message}`);
                }
            }

            // Send SMS
            if (user.phone) {
                try {
                    await axios.post(`https://api.textbee.dev/api/v1/gateway/devices/${DEVICE_ID}/send-sms`, {
                        recipients: [user.phone],
                        message: content,
                    }, {
                        headers: {
                            'x-api-key': API_KEY,
                        },
                    });
                    successes.push(`SMS sent to ${user.phone}`);
                } catch (error) {
                    errors.push(`Failed to send SMS to ${user.phone}: ${error.message}`);
                }
            }
        }

        return {
            success: errors.length === 0,
            message: {
                successes,
                errors
            }
        };
    } catch (error) {
        console.error('Error sending notifications:', error);
        throw new HttpsError('internal', 'Failed to send notifications: ' + error.message);
    }
});
