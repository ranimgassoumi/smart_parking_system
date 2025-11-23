const jwt = require('jsonwebtoken');
const User = require('../models/User');

module.exports = async (req, res, next) => {
  const header = req.header('Authorization');
  if (!header) return res.status(401).json({ msg: 'No token' });
  const token = header.split(' ')[1];
  try {
    const decoded = jwt.verify(token, process.env.JWT_SECRET);
    req.user = decoded.user;
    req.currentUser = await User.findById(req.user.id).select('-password');
    next();
  } catch (err) {
    res.status(401).json({ msg: 'Token not valid' });
  }
};
