const admin = require('../firebaseAdmin');
const dbFields = require('../../config/dbFields');
const db = admin.firestore();

/**
 * Handle the current match ID.
 * @param {string} userId - The ID of the user.
 * @param {string} currentMatchId - The current match ID.
 * @param {FirebaseFirestore.WriteBatch} batch - The Firestore batch.
 */
async function handleCurrentMatch(userId, currentMatchId, batch) {
    if (!currentMatchId) {
        console.warn(`No current match ID for user ${userId}`);
        return;
    }

    const matchDoc = await db.collection(dbFields.MATCHES_COLLECTION).doc(currentMatchId).get();
    if (!matchDoc.exists) {
        console.warn(`Match document does not exist for match ID ${currentMatchId}`);
        return;
    }

    const match = matchDoc.data();
    const otherUserId = match.users.find(id => id !== userId);

    // Set the current match ID to empty for both users
    batch.update(db.collection(dbFields.USERS_COLLECTION).doc(userId).collection(dbFields.INTERACTIONS_COLLECTION).doc(dbFields.DATA), { currentMatchId: '' });
    batch.update(db.collection(dbFields.USERS_COLLECTION).doc(otherUserId).collection(dbFields.INTERACTIONS_COLLECTION).doc(dbFields.DATA), { currentMatchId: '' });

    // Delete the match document
    batch.delete(db.collection(dbFields.MATCHES_COLLECTION).doc(currentMatchId));
}

/**
 * Add the user's personal number to the BlockedUsers collection.
 * @param {string} userId - The ID of the user.
 * @param {FirebaseFirestore.WriteBatch} batch - The Firestore batch.
 */
async function addToBlockedUsers(userId, batch) {
    const privateDataDoc = await db.collection(dbFields.USERS_COLLECTION).doc(userId).collection(dbFields.PRIVATE_COLLECTION).doc(dbFields.DATA).get();

    if (!privateDataDoc.exists) {
        console.warn(`Private data document does not exist for user ${userId}`);
        return;
    }

    const personalNumber = privateDataDoc.data().personalNumber;

    if (!personalNumber) {
        console.warn(`Personal number does not exist for user ${userId}`);
        return;
    }

    // Add the personal number to the BlockedUsers collection with a timestamp
    batch.set(db.collection(dbFields.BLOCKED_USERS_COLLECTION).doc(personalNumber), {
        blockedAt: admin.firestore.FieldValue.serverTimestamp()
    });
}

/**
 * Move the user document to the DeletedUsers collection.
 * @param {string} userId - The ID of the user.
 * @param {FirebaseFirestore.WriteBatch} batch - The Firestore batch.
 */
async function moveToDeletedUsers(userId, batch) {
    const userRef = db.collection(dbFields.USERS_COLLECTION).doc(userId);

    try {
        // Fetch public, private, and interaction data in parallel
        const [publicDoc, privateDoc, interactionDoc] = await Promise.all([
            userRef.collection(dbFields.PUBLIC_COLLECTION).doc(dbFields.DATA).get(),
            userRef.collection(dbFields.PRIVATE_COLLECTION).doc(dbFields.DATA).get(),
            userRef.collection(dbFields.INTERACTIONS_COLLECTION).doc(dbFields.DATA).get()
        ]);

        // Check if all documents exist
        if (!publicDoc.exists || !privateDoc.exists || !interactionDoc.exists) {
            console.warn(`One or more user documents do not exist for user ${userId}`);
            return;
        }

        // Create UserModel
        const userModel = {
            userId: userId,
            publicData: publicDoc.data(),
            privateData: privateDoc.data(),
            interactionData: interactionDoc.data()
        };

        // Move the user document to the DeletedUsers collection
        batch.set(db.collection(dbFields.DELETED_USERS_COLLECTION).doc(userId), userModel);
    } catch (error) {
        console.error('Error fetching user data:', { error: error.message });
    }
}

/**
 * Delete the user document from the Users collection.
 * @param {string} userId - The ID of the user.
 * @param {FirebaseFirestore.WriteBatch} batch - The Firestore batch.
 */
function deleteUserDocument(userId, batch) {
    batch.delete(db.collection(dbFields.USERS_COLLECTION).doc(userId));
}

/**
 * Remove likes from the user's interaction data.
 * @param {string} userId - The ID of the user.
 * @param {Array<string>} receivedLikes - The list of received likes.
 * @param {Array<string>} sentLikes - The list of sent likes.
 * @param {FirebaseFirestore.WriteBatch} batch - The Firestore batch.
 */
async function removeLikes(userId, receivedLikes, sentLikes, batch) {
    if (!userId) {
        console.error('Invalid userId:', userId);
        return;
    }

    console.log('removeLikes called with userId:', userId);
    console.log('Received likes:', receivedLikes);
    console.log('Sent likes:', sentLikes);

    const userInteractionRef = db.collection("Users").doc(userId).collection("interactionData").doc("data");
    console.log('userInteractionRef path:', userInteractionRef.path);

    // Remove received likes
    for (const likeId of receivedLikes) {
        if (!likeId) {
            console.error('Invalid likeId:', likeId);
            continue;
        }
        console.log('Removing like from sender:', likeId);
        await removeLikeFromSender(likeId, userId, batch);
        batch.update(userInteractionRef, {
            receivedLikes: admin.firestore.FieldValue.arrayRemove(likeId)
        });
    }

    // Remove sent likes
    for (const receiver of sentLikes) {
        if (!receiver.userId) {
            console.error('Invalid receiver:', receiver);
            continue;
        }
        console.log('Removing like from receiver:', receiver.userId);
        await removeLikeFromReceiver(receiver, userId, batch);
        batch.update(userInteractionRef, {
            sentLikes: admin.firestore.FieldValue.arrayRemove(receiver)
        });
    }
}



/**
 * Remove the like from the sender's sent likes.
 * @param {string} senderId - The ID of the sender.
 * @param {string} userId - The ID of the user.
 * @param {FirebaseFirestore.WriteBatch} batch - The Firestore batch.
 */
async function removeLikeFromSender(senderId, userId, batch) {
    if (!senderId || !userId) {
        console.error('Invalid senderId or userId:', { senderId, userId });
        return;
    }

    console.log('removeLikeFromSender called with senderId:', senderId, 'and userId:', userId);

    const senderInteractionRef = db.collection("Users").doc(senderId).collection("interactionData").doc("data");
    console.log('senderInteractionRef path:', senderInteractionRef.path);

    const senderInteractionDoc = await senderInteractionRef.get();

    if (!senderInteractionDoc.exists) {
        console.warn(`User interaction document does not exist for sender ${senderId}`);
        return;
    }

    const sentLikes = senderInteractionDoc.data().sentLikes || [];
    const updatedSentLikes = sentLikes.filter(id => id !== userId);

    // Update the sender's sent likes
    batch.update(senderInteractionRef, {
        sentLikes: updatedSentLikes
    });
}

async function removeLikeFromReceiver(receiverId, userId, batch) {
    if (!receiverId || !userId) {
        console.error('Invalid receiverId or userId:', { receiverId, userId });
        return;
    }

    console.log('removeLikeFromReceiver called with receiverId:', receiverId, 'and userId:', userId);
    console.log(String(receiverId));
    const receiverInteractionRef = db.collection("Users").doc(String(receiverId)).collection("interactionData").doc("data");
    console.log('receiverInteractionRef path:', receiverInteractionRef.path);

    const receiverInteractionDoc = await receiverInteractionRef.get();

    if (!receiverInteractionDoc.exists) {
        console.warn(`User interaction document does not exist for user ${receiverId}`);
        return;
    }

    const receivedLikes = receiverInteractionDoc.data().receivedLikes || [];
    const updatedReceivedLikes = receivedLikes.filter(id => id !== userId);

    // Update the receiver's received likes
    batch.update(receiverInteractionRef, {
        receivedLikes: updatedReceivedLikes
    });
}


/**
 * Logging helper function.
 * @param {string} level - The log level (e.g., 'info', 'warn', 'error').
 * @param {string} message - The log message.
 * @param {Object} data - Additional data to log.
 */
const log = (level, message, data = {}) => {
    console[level](message, data);
};

/**
 * Create a new Firestore batch.
 * @returns {FirebaseFirestore.WriteBatch} - The Firestore batch.
 */
const createBatch = () => {
    log('debug', 'Creating new batch');
    return admin.firestore().batch();
};

/**
 * Commit the Firestore batch with retry logic.
 * @param {FirebaseFirestore.WriteBatch} batch - The Firestore batch.
 * @param {number} maxRetries - The maximum number of retries.
 */
const commitBatchWithRetry = async (batch, maxRetries = 3) => {
    for (let attempt = 1; attempt <= maxRetries; attempt++) {
        try {
            log('debug', `Attempting to commit batch (Attempt ${attempt})`);
            await batch.commit();
            log('info', 'Batch committed successfully');
            return;
        } catch (error) {
            if (attempt === maxRetries) {
                log('error', 'Max retries reached, failing batch commit', { error: error.message });
                throw error;
            }
            log('warn', `Batch commit failed, retrying (Attempt ${attempt})`, { error: error.message });
            await new Promise(resolve => setTimeout(resolve, 1000 * attempt)); // Exponential backoff
        }
    }
};

/**
 * Send a match notification to the user.
 * @param {string} deviceToken - The device token of the user.
 */
const sendMatchNotification = async (deviceToken) => {
    if (!deviceToken) {
        log('warn', 'No device token found for matched user');
        return;
    }

    try {
        log('debug', 'Sending match notification', { deviceToken });
        const message = {
            notification: {
                title: 'New Match',
                body: 'You have a new match! Open the app to see who it is.'
            },
            token: deviceToken,
        };
        await admin.messaging().send(message);
        log('info', 'Notification sent successfully', { deviceToken });
    } catch (error) {
        log('error', 'Error sending notification', { error: error.message, deviceToken });
        throw error;
    }
};

/**
 * Update the user interaction data.
 * @param {FirebaseFirestore.WriteBatch} batch - The Firestore batch.
 * @param {FirebaseFirestore.DocumentReference} userRef - The user document reference.
 * @param {string} matchedUserId - The ID of the matched user.
 * @param {boolean} isCurrentUser - Whether the user is the current user.
 * @param {string} matchId - The match ID.
 */
const updateUserInteraction = async (batch, userRef, matchedUserId, isCurrentUser, matchId) => {
    log('debug', `Updating user interaction for ${isCurrentUser ? 'current' : 'matched'} user`, { userId: userRef.id, matchedUserId });
    const interactionRef = userRef.collection(dbFields.INTERACTIONS_COLLECTION).doc(dbFields.DATA);

    if (isCurrentUser) {
        // For the current user, remove the matched user from receivedLikes
        batch.update(interactionRef, {
            receivedLikes: admin.firestore.FieldValue.arrayRemove(matchedUserId),
            currentMatchId: matchId,
        });
    } else {
        // For the matched user, we need to remove the specific sent like
        const doc = await interactionRef.get();
        if (!doc.exists) {
            log('warn', `User interaction document does not exist for user ${userRef.id}`);
            return;
        }

        const data = doc.data();
        const sentLikes = data.sentLikes || [];

        // Remove the sent like for the current user
        const updatedSentLikes = sentLikes.filter(like => like.userId !== matchedUserId);

        // Update the document with the modified sentLikes array and other fields
        batch.update(interactionRef, {
            sentLikes: updatedSentLikes,
            currentMatchId: matchId,
        });

        log('debug', `Removed sent like for user ${matchedUserId} from ${userRef.id}'s sentLikes`);
    }
};

/**
 * Create a match document in the Firestore.
 * @param {FirebaseFirestore.WriteBatch} batch - The Firestore batch.
 * @param {FirebaseFirestore.CollectionReference} matchesRef - The matches collection reference.
 * @param {string} currentUserId - The ID of the current user.
 * @param {string} matchedUserId - The ID of the matched user.
 * @param {string} matchId - The match ID.
 */
const createMatchDocument = (batch, matchesRef, currentUserId, matchedUserId, matchId) => {
    log('debug', 'Creating match document', { matchId });

    batch.set(matchesRef.doc(matchId), {
        users: [currentUserId, matchedUserId],
        matchTime: admin.firestore.FieldValue.serverTimestamp(),
        matchStatus: 0,
        notes: 'Admin information will be displayed in this section'
    });
};

/**
 * Remove pending likes for the user, excluding the matched user.
 * @param {FirebaseFirestore.WriteBatch} batch - The Firestore batch.
 * @param {string} userId - The ID of the user.
 * @param {string} matchedUserId - The ID of the matched user.
 */
const removePendingLikes = async (batch, userId, matchedUserId) => {
    log('debug', `Removing pending likes for user ${userId}, excluding matched user ${matchedUserId}`);
    const userRef = db.collection(dbFields.USERS_COLLECTION).doc(userId);
    const userInteractionRef = userRef.collection(dbFields.INTERACTIONS_COLLECTION).doc(dbFields.DATA);

    const userInteractionDoc = await userInteractionRef.get();
    if (!userInteractionDoc.exists) {
        log('warn', `User interaction document for user ${userId} does not exist.`);
        return;
    }

    const userInteractionData = userInteractionDoc.data();
    const sentLikes = userInteractionData.sentLikes || [];

    // Update all pending likes to disabled, except for the matched user
    const updatedSentLikes = sentLikes.map(like => {
        if (like.userId === matchedUserId) {
            // Remove the like for the matched user
            return null;
        } else if (like.status === 'pending') {
            return { ...like, status: 'disabled' };
        } else {
            return like;
        }
    }).filter(like => like !== null); // Remove null entries (matched user's like)

    // Update the user's sentLikes
    batch.update(userInteractionRef, { sentLikes: updatedSentLikes });

    // Remove this user's pending likes from other users' receivedLikes, except for the matched user
    const pendingLikes = sentLikes.filter(like => like.status === 'pending' && like.userId !== matchedUserId);
    for (const like of pendingLikes) {
        const targetUserRef = db.collection(dbFields.USERS_COLLECTION).doc(like.userId);
        const targetUserInteractionRef = targetUserRef.collection(dbFields.INTERACTIONS_COLLECTION).doc(dbFields.DATA);
        batch.update(targetUserInteractionRef, {
            receivedLikes: admin.firestore.FieldValue.arrayRemove(userId)
        });
    }
};

/**
 * Convert all disabled likes to pending likes for the user's sentLikes list.
 * @param {string} userId - The ID of the user.
 * @param {FirebaseFirestore.WriteBatch} batch - The Firestore batch.
 */
async function convertDisabledLikesToPending(userId, batch) {
    const userRef = db.collection(dbFields.USERS_COLLECTION).doc(userId);
    const userInteractionRef = userRef.collection(dbFields.INTERACTIONS_COLLECTION).doc(dbFields.DATA);
    const userInteractionDoc = await userInteractionRef.get();

    if (!userInteractionDoc.exists) {
        console.warn(`User interaction document does not exist for user ${userId}`);
        return;
    }

    const userInteractionData = userInteractionDoc.data();
    const sentLikes = userInteractionData.sentLikes || [];

    const updatedSentLikes = sentLikes.map(like => {
        if (like.status === 'disabled') {
            return { ...like, status: 'pending' };
        }
        return like;
    });

    batch.update(userInteractionRef, { sentLikes: updatedSentLikes });
}

/**
 * Add the user ID to the other user's passedMatches list.
 * @param {string} userId - The ID of the user.
 * @param {string} otherUserId - The ID of the other user.
 * @param {FirebaseFirestore.WriteBatch} batch - The Firestore batch.
 */
function addToPastMatches(userId, otherUserId, batch) {
    const userRef = db.collection(dbFields.USERS_COLLECTION).doc(userId);
    const userInteractionRef = userRef.collection(dbFields.INTERACTIONS_COLLECTION).doc(dbFields.DATA);

    batch.update(userInteractionRef, {
        pastMatches: admin.firestore.FieldValue.arrayUnion(otherUserId)
    });
}

/**
 * Update the current match ID to empty for both users and set the match status to ended.
 * @param {string} userId1 - The ID of the first user.
 * @param {string} userId2 - The ID of the second user.
 * @param {string} matchId - The match ID.
 * @param {FirebaseFirestore.WriteBatch} batch - The Firestore batch.
 */
async function endMatchForUsers(userId1, userId2, matchId, batch) {
    // Set the current match ID to empty for both users
    batch.update(db.collection(dbFields.USERS_COLLECTION).doc(userId1).collection(dbFields.INTERACTIONS_COLLECTION).doc(dbFields.DATA), { currentMatchId: '' });
    batch.update(db.collection(dbFields.USERS_COLLECTION).doc(userId2).collection(dbFields.INTERACTIONS_COLLECTION).doc(dbFields.DATA), { currentMatchId: '' });

    // Update the match status to ended
    batch.update(db.collection(dbFields.MATCHES_COLLECTION).doc(matchId), { matchStatus: 3 });
}

module.exports = {
    handleCurrentMatch,
    addToBlockedUsers,
    moveToDeletedUsers,
    deleteUserDocument,
    removeLikes,
    log,
    createBatch,
    commitBatchWithRetry,
    sendMatchNotification,
    updateUserInteraction,
    createMatchDocument,
    removePendingLikes,
    convertDisabledLikesToPending,
    addToPastMatches,
    endMatchForUsers
};
