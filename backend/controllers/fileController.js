// backend/controllers/fileController.js

exports.uploadFile = (req, res) => {
  if (!req.file) {
    return res.status(400).json({ message: 'No file uploaded' });
  }
  res.status(200).json({
    message: 'File uploaded successfully',
    file: req.file,
    url: `http://localhost:3000/uploads/${req.file.filename}`,
  });
};
