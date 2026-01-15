// activity_logs.js
const express = require('express');
const router = express.Router();

// Log save karne ka function
router.post('/save-log', (req, res) => {
    const { userId, action } = req.body;
    const timestamp = new Date().toISOString();
    
    console.log(`[LOG] ${timestamp} - User: ${userId} - Action: ${action}`);
    
    res.status(200).json({ success: true });
});

module.exports = router;
