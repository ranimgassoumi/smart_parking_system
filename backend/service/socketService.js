let io = null;

function init(server) {
  if (io) return io;
  const { Server } = require('socket.io');
  io = new Server(server, { cors: { origin: process.env.FRONT_URL || '*' }});
  io.on('connection', socket => {
    console.log('Socket connected:', socket.id);
    socket.on('disconnect', () => console.log('Socket disconnected:', socket.id));
  });
  return io;
}

function getIO() {
  if (!io) throw new Error('Socket.io not initialized');
  return io;
}

module.exports = { init, getIO };
