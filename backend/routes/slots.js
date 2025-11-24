const express = require('express');
const router = express.Router();
const slotController = require('../controllers/slotController');
const auth = require('../middlewares/authMiddleware');

router.get('/', auth, slotController.getAll);
router.get('/free', auth, slotController.getFree);
router.get('/:slotId', auth, slotController.getOne);
router.put('/:slotId', auth, slotController.updateStatus);

module.exports = router;
