// transaction_handler.js
// Maqsad: Do users ke beech paise ka len-den handle karna

const express = require('express');
const router = express.Router();

// ############################################################
// [TRANSFER MONEY API]
// Jab user 'Send Money' button dabayega, tab ye call hoga
// ############################################################
router.post('/transfer', (req, res) => {
    const { senderId, receiverId, amount } = req.body;

    // 1. Check karna ki amount 0 se bada hai ya nahi
    if (amount <= 0) {
        return res.status(400).json({ message: "Amount sahi likhein!" });
    }

    // 2. Dummy Check: Kya sender ke paas balance hai?
    // (Asliyat mein ye Database se check hoga)
    const senderBalance = 5000; // Maan lo abhi ₹5000 hain

    if (senderBalance < amount) {
        return res.status(400).json({ 
            success: false, 
            message: "Aapke wallet mein paryapt balance nahi hai!" 
        });
    }

    // 3. Transaction Process karna
    console.log(`Transaction: ${senderId} ne ${receiverId} ko ₹${amount} bheje.`);

    // 4. Success Response
    res.status(200).json({
        success: true,
        transactionId: "TXN" + Math.floor(Math.random() * 1000000),
        message: "Paisa safaltapoorvak bhej diya gaya!",
        updatedBalance: senderBalance - amount
    });
});

module.exports = router;
