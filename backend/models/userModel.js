const mongoose = require('mongoose');

const userSchema = new mongoose.Schema({
  name: { type: String },
  email: { type: String, unique: true },
  phone: { type: String },
  files: [{ type: String }], // filenames or URLs
  createdAt: { type: Date, default: Date.now },
});

module.exports = mongoose.model('User', userSchema);
