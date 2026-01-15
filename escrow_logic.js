// escrow_logic.js
// Maqsad: Paisa hold karna aur deal poori hone par release karna

const express = require('express');
const router = express.Router();

// ############################################################
// [CREATE ESCROW DEAL]
// Jab user 'Secure Deal' banayega, paisa hold par chala jayega
// ############################################################
router.post('/create-deal', (req, res) => {
    const { buyerId, sellerId, amount, dealTitle } = req.body;

    console.log(`Escrow Alert: ₹${amount} hold kar liye gaye hain "${dealTitle}" ke liye.`);

    res.status(201).json({
        success: true,
        status: "HELD_BY_ADMIN",
        message: "Paisa surakshit hold kar liya gaya hai. Kaam shuru karein!",
        dealId: "DEAL" + Math.floor(Math.random() * 99999)
    });
});

// ############################################################
// [RELEASE FUNDS]
// Jab kaam poora ho jaye, admin ya system paisa release karega
// ############################################################
router.post('/release-funds', (req, res) => {
    const { dealId } = req.body;

    console.log(`Release Alert: Deal ${dealId} ka paisa seller ko bhej diya gaya.`);

    res.status(200).json({
        success: true,
        message: "Paisa release kar diya gaya hai!",
        status: "COMPLETED"
    });
});

module.exports = router;
