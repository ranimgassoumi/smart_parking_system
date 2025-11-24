const Slot = require('../models/Slot');
const Statistics = require('../models/Statistics');
const { getIO } = require('../services/socketService');

exports.getAll = async (req, res) => {
  const slots = await Slot.find().lean();
  res.json(slots);
};

exports.getOne = async (req, res) => {
  const slot = await Slot.findOne({ slotId: req.params.slotId });
  if (!slot) return res.status(404).json({ msg: 'Slot not found' });
  res.json(slot);
};

exports.updateStatus = async (req, res) => {
  const { occupied } = req.body;
  const slot = await Slot.findOne({ slotId: req.params.slotId });
  if (!slot) return res.status(404).json({ msg: 'Slot not found' });

  slot.occupied = typeof occupied === 'boolean' ? occupied : slot.occupied;
  slot.occupiedAt = occupied ? new Date() : null;
  slot.lastChange = new Date();
  if (!occupied) slot.metadata.useCount = (slot.metadata.useCount || 0) + 1;
  await slot.save();

  // stats update
  const total = await Slot.countDocuments();
  const free = await Slot.countDocuments({ occupied: false });
  const occupancyRate = total ? (total - free) / total : 0;
  const stats = new Statistics({ totalSlots: total, freeSlots: free, occupancyRate });
  await stats.save();

  // socket emit
  try {
    const io = getIO();
    io.emit('slotUpdated', slot);
    io.emit('statsUpdated', { totalSlots: total, freeSlots: free, occupancyRate });
  } catch (e) { console.warn('Socket not ready'); }

  res.json(slot);
};

exports.getFree = async (req, res) => {
  const free = await Slot.find({ occupied: false }).sort({ distanceToEntrance: 1 }).lean();
  res.json(free);
};
