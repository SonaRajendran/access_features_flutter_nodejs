// backend/controllers/locationController.js
exports.saveLocation = (req, res) => {
  const { latitude, longitude } = req.body;

  if (!latitude || !longitude) {
    return res.status(400).json({ message: 'Latitude and longitude are required' });
  }

  // In real use, save to MongoDB
  res.status(200).json({
    message: 'Location received',
    coordinates: { latitude, longitude },
  });
};
