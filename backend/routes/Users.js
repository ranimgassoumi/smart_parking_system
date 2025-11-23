const express = require('express');
const { body } = require('express-validator');
const router = express.Router();
const userController = require('../controllers/UserController');
const auth = require('../middlewares/authMiddleware');

router.post('/register', [body('name').notEmpty(), body('email').isEmail(), body('password').isLength({ min: 6 })], userController.register);
router.post('/login', userController.login);
router.get('/me', auth, userController.profile);

module.exports = router;
