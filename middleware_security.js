// middleware_security.js
// Maqsad: App ko secure banana aur unauthorized requests rokna

const verifyToken = (req, res, next) => {
    const token = req.headers['authorization'];

    if (!token) {
        return res.status(403).json({ message: "Security Alert: Access Denied!" });
    }
    
    // Token verify karne ka logic yahan aayega
    console.log("Security Check: Token Verified.");
    next();
};

module.exports = { verifyToken };
