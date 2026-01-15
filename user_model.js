// user_model.js
// Maqsad: Database mein user ka structure (Schema) tay karna

const mongoose = require('mongoose');

const userSchema = new mongoose.Schema({
    phone: { type: String, required: true, unique: true },
    name: { type: String, default: "VibePay User" },
    uid: { type: String, unique: true }, // Unique ID jaise vibepay@123
    balance: { type: Number, default: 0.0 },
    kycStatus: { type: String, enum: ['PENDING', 'APPROVED', 'REJECTED'], default: 'PENDING' },
    pin: { type: String }, // Security PIN (Hashed)
    createdAt: { type: Date, default: Date.now }
});

module.exports = mongoose.model('User', userSchema);
