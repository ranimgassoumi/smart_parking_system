// run: node scripts/seedSlots.js
require('dotenv').config();
const mongoose = require('mongoose');
const Slot = require('../models/Slot');
const connectDB = require('../config/db');

(async () => {
  await connectDB();
  await Slot.deleteMany({});
  const slots = [];
  let id = 1;
  // ex: create 8 slots
  for (let r = 1; r <= 2; r++) {
    for (let c = 1; c <= 4; c++) {
      slots.push({ slotId: `R${r}C${c}`, number: id++, distanceToEntrance: Math.random()*20 });
    }
  }
  await Slot.insertMany(slots);
  console.log('Seed done');
  process.exit(0);
})();
