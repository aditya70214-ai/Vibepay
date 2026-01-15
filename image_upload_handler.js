// image_upload_handler.js
const express = require('express');
const router = express.Router();
const multer = require('multer'); // Files handle karne ke liye library

// Photo kahan save hogi uska rasta
const storage = multer.diskStorage({
    destination: (req, file, cb) => cb(null, './uploads/kyc_docs/'),
    filename: (req, file, cb) => cb(null, Date.now() + '-' + file.originalname)
});

const upload = multer({ storage: storage });

// KYC Photo upload karne ka rasta
router.post('/kyc-doc', upload.single('document'), (req, res) => {
    if (!req.file) {
        return res.status(400).json({ success: false, message: "File nahi mili!" });
    }
    console.log(`KYC Doc Saved: ${req.file.path}`);
    res.status(200).json({
        success: true,
        message: "Document upload ho gaya!",
        filePath: req.file.path
    });
});

module.exports = router;
