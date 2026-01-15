// user_auth.js
// Maqsad: Login, Signup aur OTP verification ka pura logic

const express = require('express');
const router = express.Router();

// ############################################################
// [SEND OTP ROUTE]
// Jab user phone number dalega, tab ye logic chalega
// ############################################################
router.post('/send-otp', (req, res) => {
    const { phone } = req.body;

    if (!phone) {
        return res.status(400).json({ message: "Phone number zaroori hai!" });
    }

    // Abhi ke liye hum ek dummy OTP (1234) bhej rahe hain
    console.log(`OTP bhej diya gaya hai is number par: ${phone}`);
    
    res.status(200).json({ 
        success: true, 
        message: "OTP bhej diya gaya hai (Dummy: 1234)" 
    });
});

// ############################################################
// [VERIFY OTP ROUTE]
// Jab user OTP dalega, tab account verify hoga
// ############################################################
router.post('/verify-otp', (req, res) => {
    const { phone, otp } = req.body;

    if (otp === "1234") {
        // Agar OTP match ho gaya
        res.status(200).json({ 
            success: true, 
            message: "Login Safal Raha!",
            token: "JWT_SECRET_TOKEN_XYZ" // User ki security ke liye
        });
    } else {
        res.status(400).json({ 
            success: false, 
            message: "Galat OTP! Phir se koshish karein." 
        });
    }
});

module.exports = router;
