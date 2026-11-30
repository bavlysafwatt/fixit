const { connectDB, closeDB } = require('../src/shared/db');
const logger = require('../src/shared/logger');
const mongoose = require('mongoose');
const City = require('../src/modules/catalog/city.model');
const District = require('../src/modules/catalog/district.model');
const Category = require('../src/modules/catalog/category.model');

const CITIES = ['Cairo', 'Giza'];
const CAIRO_DISTRICTS = ['Nasr City', 'Maadi', 'Heliopolis', 'Zamalek', 'Shubra', 'Sharabeya'];
const GIZA_DISTRICTS = ['Dokki', 'Mohandessin', '6th of October'];
const CATEGORIES = ['Plumbing', 'Electrical', 'AC Repair'];

const seed = async () => {
  await connectDB();

  // Seed cities
  const cityDocs = {};
  for (const name of CITIES) {
    let city = await City.findOne({ name });
    if (!city) {
      city = await City.create({ name, isActive: true });
      logger.info('Created city: %s', name);
    } else {
      logger.info('City already exists: %s', name);
    }
    cityDocs[name] = city;
  }

  // Seed districts
  const cityDistrictMap = {
    Cairo: CAIRO_DISTRICTS,
    Giza: GIZA_DISTRICTS,
  };

  for (const [cityName, districts] of Object.entries(cityDistrictMap)) {
    for (const districtName of districts) {
      let district = await District.findOne({
        cityId: cityDocs[cityName]._id,
        name: districtName,
      });
      if (!district) {
        district = await District.create({
          cityId: cityDocs[cityName]._id,
          name: districtName,
          isActive: true,
        });
        logger.info('Created district: %s in %s', districtName, cityName);
      } else {
        logger.info('District already exists: %s in %s', districtName, cityName);
      }
    }
  }

  // Seed categories
  for (const name of CATEGORIES) {
    let category = await Category.findOne({ name });
    if (!category) {
      category = await Category.create({ name, isActive: true });
      logger.info('Created category: %s', name);
    } else {
      logger.info('Category already exists: %s', name);
    }
  }

  logger.info('Seed complete');
  await closeDB();
  process.exit(0);
};

seed().catch((err) => {
  logger.error('Seed failed: %s', err.message);
  process.exit(1);
});
