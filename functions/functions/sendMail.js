const admin = require('./firebaseAdmin');
const { onCall, HttpsError } = require("firebase-functions/v2/https");
const dbFields = require('../config/dbFields');


exports.sendMail = onCall({ region: 'europe-north1' }, async (request) => {
    console.log('Function called with request:', request);

    if (!request.auth) {
        throw new HttpsError('unauthenticated', 'You must be logged in to send emails.');
    }

    const { to, message } = request.data;

    if (!to || !message || !message.subject || !message.html) {
        throw new HttpsError('invalid-argument', 'Email data is incomplete.');
    }

    const db = admin.firestore();

    try {
        await db.collection('mail').add({
            to: to,
            message: {
                subject: message.subject,
                html: message.html,
            },
        });

        console.log('Email queued successfully');
        return { success: true, message: 'Email queued successfully' };
    } catch (error) {
        console.error('Error queueing email:', error);
        throw new HttpsError('internal', 'Failed to queue email: ' + error.message);
    }
});
