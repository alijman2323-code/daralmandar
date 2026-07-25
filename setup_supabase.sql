-- Run this in your Supabase SQL Editor (Dashboard > SQL Editor > New Query)

-- Create menu_items table
CREATE TABLE IF NOT EXISTS menu_items (
  id          UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  name        TEXT NOT NULL,
  description TEXT,
  price       NUMERIC NOT NULL,
  category    TEXT,
  image_url   TEXT,
  created_at  TIMESTAMP WITH TIME ZONE DEFAULT now()
);

-- Enable Row Level Security
ALTER TABLE menu_items ENABLE ROW LEVEL SECURITY;

-- Allow public read access (anyone can see the menu)
CREATE POLICY "Public can read menu" ON menu_items
  FOR SELECT USING (true);

-- Allow authenticated users to insert/update/delete (the owner)
CREATE POLICY "Authenticated can insert" ON menu_items
  FOR INSERT WITH CHECK (auth.role() = 'authenticated');

CREATE POLICY "Authenticated can update" ON menu_items
  FOR UPDATE USING (auth.role() = 'authenticated');

CREATE POLICY "Authenticated can delete" ON menu_items
  FOR DELETE USING (auth.role() = 'authenticated');

-- Insert sample menu items (edit these in Supabase dashboard anytime)
INSERT INTO menu_items (name, description, price, category, image_url) VALUES
('Tajine De Kebab Merdour', 'Tajine traditionnel de viande facon kebab merdour.', 90, 'tagines', 'images/img-000.jpg'),
('Tajine De Couscous Royal Marocaine', 'Tajine facon couscous royal aux viandes et legumes.', 100, 'tagines', 'images/img-001.jpg'),
('Tajine De Poulet Aux Citron', 'Tajine de poulet aux citrons confits et olives.', 90, 'tagines', 'images/img-002.jpg'),
('Pastilla Poulet', 'Feuillet marocain traditionnel sale-sucre au poulet et amandes.', 100, 'pastilla', 'images/img-006.jpg'),
('Pastilla Poisson', 'Feuillet marocain sale aux poissons et vermicelles.', 120, 'pastilla', 'images/img-007.jpg'),
('Salade Marocaine', 'Oignon, Tomate, Salade Verte, Olive noire.', 40, 'salades', 'images/img-026.jpg'),
('Salade Variee', 'Thon, Oignon, Pomme de terre, Carotte, Olive noire.', 60, 'salades', 'images/img-027.jpg'),
('Tacos Dinde', 'Tacos lyonnais garni de dinde, frites et sauce fromagere.', 60, 'tacos', 'images/img-028.jpg'),
('Tacos Viande Hachee', 'Tacos lyonnais a la viande hachee, frites et sauce fromagere.', 60, 'tacos', 'images/img-029.jpg'),
('Tacos Poulet', 'Tacos lyonnais garni de poulet, frites et sauce fromagere.', 60, 'tacos', 'images/img-031.jpg'),
('Poulet Roti 1/4', 'Quart de poulet roti au four.', 50, 'poulet', 'images/img-034.jpg'),
('Poulet Roti 1/2', 'Demi-poulet roti au four.', 100, 'poulet', 'images/img-035.jpg'),
('Poulet Roti Entier', 'Poulet roti entier au four.', 180, 'poulet', 'images/img-036.jpg'),
('Hamburger Viande Hachee', 'Burger classique a la viande hachee avec sauce, salade et tomate.', 60, 'burgers', 'images/img-037.jpg'),
('Chicken Burger', 'Burger au poulet avec sauce, salade et tomate.', 70, 'burgers', 'images/img-037.jpg'),
('Pizza Margaritta', 'Pizza classique avec sauce tomate, mozzarella et origan.', 60, 'pizzas', 'images/img-008.jpg'),
('Pizza Fruit De Mer', 'Pizza aux crevettes, moules, calamars et fromage.', 80, 'pizzas', 'images/img-009.jpg'),
('Pizza Bolognaise', 'Pizza a la sauce bolognaise et fromage.', 60, 'pizzas', 'images/img-010.jpg'),
('Pizza 4 Saisons', 'Pizza aux quatre saisons avec jambon, champignons, artichauts et olives.', 80, 'pizzas', 'images/img-011.jpg'),
('Pizza Poulet', 'Pizza au poulet roti, fromage et herbes.', 60, 'pizzas', 'images/img-012.jpg'),
('Brochette de Viande Hachee', 'Brochettes de viande hachee assaisonnee et grilee.', 80, 'brochettes', 'images/img-039.jpg'),
('Brochettes Mixtes', 'Assortiment de brochettes de viandes variees grillees.', 100, 'brochettes', 'images/img-040.jpg'),
('Brochette de Dinde', 'Brochette de dinde assaisonnee et grilee.', 80, 'brochettes', 'images/img-041.jpg'),
('Shawarma Plat', 'Shawarma served on a plate with sides.', 80, 'shawarmas', 'images/img-043.jpg'),
('Panini Dinde', 'Panini garni de dinde, fromage et salade.', 60, 'paninis', 'images/img-044.jpg'),
('Panini Viande Hachee', 'Panini a la viande hachee, fromage et sauce.', 60, 'paninis', 'images/img-045.jpg'),
('Panini Mixte', 'Panini avec melange de viandes, fromage et sauce.', 70, 'paninis', 'images/img-046.jpg');