// wallet_engine.js
// Maqsad: User ka balance check karna aur paisa kam/zyada karne ka logic

const express = require('express');
const router = express.Router();

// ############################################################
// [CHECK BALANCE]
// User ka balance dikhane ke liye API
// ############################################################
router.get('/balance/:userId', (req, res) => {
    const { userId } = req.params;
    
    // Abhi ke liye hum dummy balance bhej rahe hain
    // Asli app mein ye database se aayega
    res.status(200).json({
        userId: userId,
        balance: 45750.00,
        currency: "INR"
    });
});

// ############################################################
// [ADD MONEY LOGIC]
// Wallet mein paise jodne ka logic
// ############################################################
router.post('/add-funds', (req, res) => {
    const { userId, amount } = req.body;
    
    console.log(`User ${userId} ke wallet mein ₹${amount} jode gaye.`);
    
    res.status(200).json({
        success: true,
        message: "Paise safaltapoorvak jode gaye!",
        newBalance: 45750.00 + amount
    });
});

module.exports = router;
