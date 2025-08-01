// backend/controllers/cameraController.js

exports.uploadCameraImage = (req, res) => {
  if (!req.file) {
    return res.status(400).json({ message: 'No image received' });
  }

  res.status(200).json({
    message: 'Image from camera uploaded successfully',
    image: req.file,
    url: `http://localhost:3000/uploads/${req.file.filename}`,
  });
};
