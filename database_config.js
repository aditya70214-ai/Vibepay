// database_config.js
// Maqsad: Database (MongoDB/MySQL) se connection banana

const mongoose = require('mongoose'); // MongoDB ka istemal kar rahe hain

const connectDB = async () => {
    try {
        // [YAHAN AAPKI DATABASE URL AAYEGI]
        const conn = await mongoose.connect('mongodb://localhost:27017/vibepay', {
            useNewUrlParser: true,
            useUnifiedTopology: true,
        });
        console.log(`Database connected: ${conn.connection.host}`);
    } catch (error) {
        console.error(`Error: ${error.message}`);
        process.exit(1);
    }
};

module.exports = connectDB;
