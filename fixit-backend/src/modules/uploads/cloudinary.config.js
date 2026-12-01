const cloudinary = require('cloudinary').v2;

cloudinary.config({
  cloud_name: process.env.CLOUDINARY_CLOUD_NAME,
  api_key: process.env.CLOUDINARY_API_KEY,
  api_secret: process.env.CLOUDINARY_API_SECRET,
});

const uploadToCloudinary = async (file, folderName) => {
  const base64 = file.buffer.toString('base64');
  const dataURI = `data:${file.mimetype};base64,${base64}`;

  const result = await cloudinary.uploader.upload(dataURI, {
    folder: `${process.env.APP_NAME}/${folderName}`,
    resource_type: 'image',
  });

  return {
    url: result.secure_url,
    storageKey: result.public_id,
  };
};

const deleteFromCloudinary = async (storageKey) => {
  await cloudinary.uploader.destroy(storageKey);
};

module.exports = {
  cloudinary,
  uploadToCloudinary,
  deleteFromCloudinary,
};
