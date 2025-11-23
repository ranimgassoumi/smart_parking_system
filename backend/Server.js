require('dotenv').config();
const express = require('express');
const http = require('http');
const cors = require('cors');
const connectDB = require('./config/Db');
const socketService = require('./services/socketService');

const app = express();
const server = http.createServer(app);

// middlewares
app.use(cors({ origin: process.env.FRONT_URL || '*' }));
app.use(express.json());

// connect db
connectDB();

// routes
app.use('/api/users', require('./routes/Users'));
app.use('/api/slots', require('./routes/slots'));
app.use('/api/statistics', require('./routes/statistics'));

app.get('/', (req, res) => res.send('Smart Parking Backend running'));

// init socket
socketService.init(server);

const PORT = process.env.PORT || 5000;
server.listen(PORT, () => console.log(`Server running on port ${PORT}`));
