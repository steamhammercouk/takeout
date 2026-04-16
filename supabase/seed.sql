-- Seed data for Indian takeout menu

insert into product (name, description, allergens, price, stock_quantity, category) values

-- Starters
('Samosa (2 pcs)', 'Crispy pastry filled with spiced potatoes and peas', 'Gluten, Celery', 3.50, 100, 'Starters'),
('Onion Bhaji (3 pcs)', 'Golden fried onion fritters with cumin and coriander', 'Gluten', 3.50, 100, 'Starters'),
('Chicken Tikka (starter)', 'Tender chicken marinated in yoghurt and spices, grilled in a tandoor', 'Milk', 6.50, 80, 'Starters'),
('Seekh Kebab (2 pcs)', 'Minced lamb skewers with herbs and spices, cooked in a tandoor', 'Celery', 6.00, 80, 'Starters'),
('Prawn Puri', 'Spiced prawns served on puffed fried bread', 'Gluten, Crustaceans', 7.00, 60, 'Starters'),
('Aloo Tikki (2 pcs)', 'Pan-fried spiced potato cakes with mint chutney', 'Celery', 4.00, 100, 'Starters'),

-- Mains - Chicken
('Chicken Tikka Masala', 'Grilled chicken tikka in a creamy tomato and spice sauce', 'Milk', 12.95, 100, 'Mains - Chicken'),
('Chicken Korma', 'Mild chicken curry with coconut and ground almonds', 'Milk, Tree Nuts', 12.95, 100, 'Mains - Chicken'),
('Chicken Madras', 'Hot chicken curry with tangy tomato and chilli', null, 12.95, 100, 'Mains - Chicken'),
('Chicken Jalfrezi', 'Stir-fried chicken with peppers, onions and green chillies', null, 13.50, 100, 'Mains - Chicken'),
('Chicken Bhuna', 'Dry-fried chicken in a rich, reduced masala sauce', null, 12.95, 100, 'Mains - Chicken'),
('Butter Chicken', 'Tender chicken in a velvety butter and tomato sauce', 'Milk', 13.50, 100, 'Mains - Chicken'),

-- Mains - Lamb
('Lamb Rogan Josh', 'Slow-cooked lamb with Kashmiri spices and caramelised onions', null, 14.50, 80, 'Mains - Lamb'),
('Lamb Saag', 'Tender lamb cooked with fresh spinach and aromatic spices', null, 14.50, 80, 'Mains - Lamb'),
('Lamb Dopiaza', 'Lamb with double onions cooked two ways', null, 14.50, 80, 'Mains - Lamb'),
('Lamb Balti', 'Lamb cooked in a hot balti sauce with mixed peppers', null, 14.95, 80, 'Mains - Lamb'),

-- Mains - Seafood
('King Prawn Masala', 'King prawns in a fragrant tomato and onion sauce', 'Crustaceans', 15.95, 60, 'Mains - Seafood'),
('Fish Curry', 'Cod in a coconut and mustard seed sauce', 'Fish', 13.95, 60, 'Mains - Seafood'),

-- Mains - Vegetarian
('Palak Paneer', 'Cottage cheese cubes in a smooth spiced spinach sauce', 'Milk', 11.95, 100, 'Mains - Vegetarian'),
('Chana Masala', 'Chickpeas cooked in a tangy spiced tomato sauce', null, 10.95, 100, 'Mains - Vegetarian'),
('Dal Makhani', 'Black lentils slow-cooked overnight with butter and cream', 'Milk', 10.95, 100, 'Mains - Vegetarian'),
('Aloo Gobi', 'Dry-spiced potatoes and cauliflower', null, 10.95, 100, 'Mains - Vegetarian'),
('Vegetable Biryani', 'Fragrant basmati rice with mixed vegetables and whole spices', 'Milk', 12.50, 100, 'Mains - Vegetarian'),
('Paneer Tikka Masala', 'Grilled paneer in a creamy tikka masala sauce', 'Milk', 12.50, 100, 'Mains - Vegetarian'),

-- Biryani
('Chicken Biryani', 'Aromatic basmati rice layered with spiced chicken and saffron', 'Milk', 14.50, 80, 'Biryani'),
('Lamb Biryani', 'Aromatic basmati rice layered with slow-cooked spiced lamb', 'Milk', 15.50, 80, 'Biryani'),
('King Prawn Biryani', 'Fragrant basmati rice with king prawns and whole spices', 'Crustaceans, Milk', 16.50, 60, 'Biryani'),

-- Breads
('Naan', 'Soft leavened flatbread baked in a tandoor', 'Gluten, Milk', 2.50, 200, 'Breads'),
('Garlic Naan', 'Naan topped with garlic butter and coriander', 'Gluten, Milk', 3.00, 200, 'Breads'),
('Peshwari Naan', 'Sweet naan stuffed with coconut, almonds and sultanas', 'Gluten, Milk, Tree Nuts', 3.25, 200, 'Breads'),
('Chapati', 'Thin wholemeal flatbread', 'Gluten', 1.75, 200, 'Breads'),
('Paratha', 'Flaky layered wholemeal bread', 'Gluten, Milk', 2.75, 200, 'Breads'),

-- Rice
('Basmati Rice', 'Steamed long-grain basmati rice', null, 2.75, 200, 'Rice'),
('Pilau Rice', 'Basmati rice cooked with whole spices and mild saffron colour', null, 3.25, 200, 'Rice'),
('Egg Fried Rice', 'Basmati rice stir-fried with eggs and spices', 'Eggs', 3.50, 200, 'Rice'),

-- Sides
('Raita', 'Cooling yoghurt with cucumber and mint', 'Milk', 2.50, 200, 'Sides'),
('Mango Chutney', 'Sweet and tangy mango relish', null, 1.50, 200, 'Sides'),
('Mixed Pickle', 'Spiced mixed vegetable pickle', null, 1.50, 200, 'Sides'),
('Poppadoms (4 pcs)', 'Crispy lentil crackers served with chutneys', 'Gluten', 2.50, 200, 'Sides'),
('Saag Aloo', 'Spinach and potatoes cooked with garlic and spices', null, 4.50, 100, 'Sides'),
('Tarka Dal', 'Yellow lentils tempered with garlic, cumin and chilli', null, 4.50, 100, 'Sides'),

-- Desserts
('Gulab Jamun (2 pcs)', 'Soft milk dumplings soaked in rose-scented sugar syrup', 'Milk, Gluten', 4.50, 80, 'Desserts'),
('Mango Kulfi', 'Traditional Indian ice cream made with condensed milk and mango', 'Milk', 4.00, 80, 'Desserts'),
('Ras Malai (2 pcs)', 'Soft paneer discs in chilled cardamom-scented cream', 'Milk', 4.50, 80, 'Desserts'),

-- Drinks
('Mango Lassi', 'Chilled yoghurt drink blended with sweet mango', 'Milk', 3.50, 100, 'Drinks'),
('Sweet Lassi', 'Chilled sweetened yoghurt drink', 'Milk', 3.00, 100, 'Drinks'),
('Still Water (500ml)', 'Still mineral water', null, 1.50, 200, 'Drinks'),
('Sparkling Water (500ml)', 'Sparkling mineral water', null, 1.50, 200, 'Drinks'),
('Cobra Beer (330ml)', 'Indian lager brewed to pair with spiced food', 'Gluten', 3.50, 100, 'Drinks');
