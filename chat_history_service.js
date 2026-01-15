// chat_history_service.js
const express = require('express');
const router = express.Router();

router.get('/get-messages/:roomId', (req, res) => {
    const { roomId } = req.params;
    
    // Dummy Data: Asliyat mein ye MongoDB se aayega
    const history = [
        { sender: "User1", text: "Bhai paisa bhej diya?", time: "10:00 AM" },
        { sender: "User2", text: "Haan, Escrow mein check karo.", time: "10:05 AM" }
    ];

    res.status(200).json({ success: true, history: history });
});

module.exports = router;
