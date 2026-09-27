const mongoose = require('mongoose');
require('dotenv').config({ path: 'C:/Users/HP/Downloads/CLOTHING_final/CLOTHING/server/.env' });
const Admin = require('./CLOTHING/server/Models/admin');
const bcrypt = require('bcrypt');

(async () => {
  try {
    await mongoose.connect(process.env.URI);
    const email = 'rakshitatandel63@gmail.com';
    const plain = 'rakshita2005';
    const existing = await Admin.findOne({ email });
    if (existing) {
      console.log('Admin already exists');
    } else {
      const salt = await bcrypt.genSalt(10);
      const hash = await bcrypt.hash(plain, salt);
      await new Admin({ email, password: hash }).save();
      console.log('Admin created successfully');
    }
  } catch (err) {
    console.error('Error:', err);
  } finally {
    await mongoose.disconnect();
  }
})();
