// referral_logic.js
const express = require('express');
const router = express.Router();

// Referral Code Check karne ka logic
router.post('/apply-code', (req, res) => {
    const { userId, referralCode } = req.body;
    
    console.log(`User ${userId} is applying code: ${referralCode}`);
    
    // Dummy Logic: Agar code 'VIBEPAY500' hai toh ₹50 bonus
    if (referralCode === "VIBEPAY500") {
        res.status(200).json({
            success: true,
            bonusAmount: 50.00,
            message: "Mubarak ho! Referral bonus add kar diya gaya hai."
        });
    } else {
        res.status(400).json({ success: false, message: "Invalid Referral Code" });
    }
});

module.exports = router;
