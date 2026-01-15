// escrow_dispute.js
// Maqsad: Escrow deals mein hone wale jhagdo ko manage karna

const express = require('express');
const router = express.Router();

// ############################################################
// [RAISE DISPUTE]
// Jab user deal par objection uthaye
// ############################################################
router.post('/raise', (req, res) => {
    const { dealId, userId, reason } = req.body;

    console.log(`Dispute Alert: Deal ${dealId} par User ${userId} ne objection kiya hai. Reason: ${reason}`);

    res.status(200).json({
        success: true,
        message: "Dispute darj kar liya gaya hai. Admin 24 ghante mein faisla lega.",
        status: "UNDER_REVIEW"
    });
});

// ############################################################
// [ADMIN RESOLUTION]
// Admin tay karega paisa kise milna chahiye
// ############################################################
router.post('/resolve', (req, res) => {
    const { dealId, winnerId } = req.body;

    console.log(`Resolution: Admin ne Deal ${dealId} ka paisa User ${winnerId} ke paksh mein release kiya.`);

    res.status(200).json({
        success: true,
        message: "Jhagda sulajh gaya hai aur paisa transfer kar diya gaya hai.",
        finalWinner: winnerId
    });
});

module.exports = router;
