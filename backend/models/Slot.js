const mongoose = require('mongoose');

const SlotSchema = new mongoose.Schema({
  slotId: { type: String, required: true, unique: true }, // "A1"
  number: { type: Number },
  occupied: { type: Boolean, default: false },
  occupiedAt: { type: Date, default: null },
  lastChange: { type: Date, default: Date.now },
  distanceToEntrance: { type: Number, default: 0 },
  level: { type: Number, default: 0 },
  assignedTo: { type: mongoose.Schema.Types.ObjectId, ref: 'User', default: null },
  metadata: {
    ev_charger: { type: Boolean, default: false },
    handicapped: { type: Boolean, default: false },
    covered: { type: Boolean, default: false },
    useCount: { type: Number, default: 0 }
  }
});

module.exports = mongoose.model('Slot', SlotSchema);
