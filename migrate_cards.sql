-- Migration: Insert all menu items into Supabase menu_items
-- Run this in Supabase SQL Editor
-- IMPORTANT: Only run once! Running twice creates duplicates.
-- To check current count: SELECT count(*) FROM menu_items;

INSERT INTO menu_items (name, description, price, category, image_url, created_at) VALUES
-- Tagines (0-6)
('Tajine De Kebab Merdour', 'Tajine traditionnel de viande façon kebab merdour.', 90, 'tagines', 'images/img-000.jpg', NOW() + INTERVAL '0 seconds'),
('Tajine De Couscous Royal Marocaine', 'Tajine façon couscous royal aux viandes et légumes.', 100, 'tagines', 'images/img-001.jpg', NOW() + INTERVAL '1 seconds'),
('Tajine De Poulet Aux Citron', 'Tajine de poulet aux citrons confits et olives.', 90, 'tagines', 'images/img-002.jpg', NOW() + INTERVAL '2 seconds'),
('Tajine De Viande Hachée', 'Tajine traditionnel à la viande hachée mijotée.', 90, 'tagines', 'images/img-003.jpg', NOW() + INTERVAL '3 seconds'),
('Tajine De Viande Aux Légumes', 'Tajine de viande tendre aux légumes de saison.', 100, 'tagines', 'images/img-004.jpg', NOW() + INTERVAL '4 seconds'),
('Tajine De Poulet Au Légumes', 'Tajine de poulet accompagné de légumes de saison.', 90, 'tagines', 'images/img-005.jpg', NOW() + INTERVAL '5 seconds'),
('Tajine De Tfaya', 'Tajine sucré-salé aux oignons caramélisés, abricots secs et sésame, un classique marocain.', 100, 'tagines', NULL, NOW() + INTERVAL '6 seconds'),

-- Salades (7-10)
('Salade Almandar', 'Oignon vert, pâtes, fromage, maïs, carotte, olive verte, oeufs et betteraves.', 50, 'salades', NULL, NOW() + INTERVAL '7 seconds'),
('Salade Riche', 'Avocat, pomme, banane, fromage, riz, légumes variés, crevettes et surimi.', 80, 'salades', NULL, NOW() + INTERVAL '8 seconds'),
('Salade Marocaine', 'Oignon, Tomate, Salade Verte, Olive noire.', 40, 'salades', 'images/img-026.jpg', NOW() + INTERVAL '9 seconds'),
('Salade Variée', 'Thon, Oignon, Pomme de terre, Carotte, Olive noire, Pate, Tomate, Salade verte, Fromage.', 60, 'salades', 'images/img-027.jpg', NOW() + INTERVAL '10 seconds'),

-- Soupes (11)
('Soupe Marocaine (Harira)', 'Soupe traditionnelle marocaine aux lentilles, pois chiches et vermicelles, relevée d''épices.', 20, 'soupes', NULL, NOW() + INTERVAL '11 seconds'),

-- Pastilla (12-13)
('Pastilla Poulet', 'Feuilleté marocain traditionnel sucré-salée au poulet et amandes.', 100, 'pastilla', 'images/img-006.jpg', NOW() + INTERVAL '12 seconds'),
('Pastilla Poisson', 'Feuilleté marocain salé aux poissons, fruits de mer et vermicelles.', 120, 'pastilla', 'images/img-007.jpg', NOW() + INTERVAL '13 seconds'),

-- Omelettes (14-17)
('Omelette Nature', 'Omelette classique légèrement dorée, simple et savoureuse.', 40, 'omelettes', NULL, NOW() + INTERVAL '14 seconds'),
('Omelette Fromage', 'Omelette garnie de fromage fondu, fondante et réconfortante.', 40, 'omelettes', NULL, NOW() + INTERVAL '15 seconds'),
('Omelette Au Riz', 'Omelette garnie de riz sauté aux légumes, copieuse et goûteuse.', 50, 'omelettes', NULL, NOW() + INTERVAL '16 seconds'),
('Omelette Viande Hachée', 'Omelette garnie de viande hachée épicée, un plat complet et savoureux.', 60, 'omelettes', NULL, NOW() + INTERVAL '17 seconds'),

-- Tacos (18-23)
('Tacos Dinde', 'Tacos lyonnais garni de dinde, frites et sauce fromagère.', 60, 'tacos', 'images/img-028.jpg', NOW() + INTERVAL '18 seconds'),
('Tacos Viande Hachée', 'Tacos lyonnais à la viande hachée, frites et sauce fromagère.', 60, 'tacos', 'images/img-029.jpg', NOW() + INTERVAL '19 seconds'),
('Tacos Cordon Bleu', 'Tacos lyonnais au cordon bleu, frites et sauce fromagère.', 70, 'tacos', 'images/img-030.jpg', NOW() + INTERVAL '20 seconds'),
('Tacos Poulet', 'Tacos lyonnais garni de poulet, frites et sauce fromagère.', 60, 'tacos', 'images/img-031.jpg', NOW() + INTERVAL '21 seconds'),
('Tacos Nugget', 'Tacos lyonnais aux nuggets croustillants, frites et sauce fromagère.', 60, 'tacos', 'images/img-032.jpg', NOW() + INTERVAL '22 seconds'),
('Tacos Mixte', 'Tacos lyonnais avec un mélange de viandes, frites et sauce.', 70, 'tacos', 'images/img-033.jpg', NOW() + INTERVAL '23 seconds'),

-- Poulet (24-29)
('Poulet Roti 1/4', 'Quart de poulet rôti au four.', 50, 'poulet', 'images/img-034.jpg', NOW() + INTERVAL '24 seconds'),
('Poulet Roti 1/2', 'Demi-poulet rôti au four.', 100, 'poulet', 'images/img-035.jpg', NOW() + INTERVAL '25 seconds'),
('Poulet Roti Entier', 'Poulet rôti entier au four.', 180, 'poulet', 'images/img-036.jpg', NOW() + INTERVAL '26 seconds'),
('Poulet Au Charbon 1/4', 'Quart de poulet grillé au charbon de bois, croustillant et savoureux.', 50, 'poulet', NULL, NOW() + INTERVAL '27 seconds'),
('Poulet Au Charbon 1/2', 'Demi-poulet grillé au charbon, tendre et croustillant.', 100, 'poulet', NULL, NOW() + INTERVAL '28 seconds'),
('Poulet Au Charbon Entier', 'Poulet entier grillé au charbon, parfait pour partager en famille.', 180, 'poulet', NULL, NOW() + INTERVAL '29 seconds'),

-- Burritos (30-31)
('Burritos Mix', 'Tortilla garnie de viandes grillées, riz, haricots, fromage et salsa maison.', 60, 'burritos', NULL, NOW() + INTERVAL '30 seconds'),
('Burritos Fruit De Mer', 'Tortilla garnie de crevettes, surimi, riz, légumes frais et sauce épicée.', 80, 'burritos', NULL, NOW() + INTERVAL '31 seconds'),

-- Burgers (32-34)
('Hamburger Viande Hachée', 'Burger classique à la viande hachée avec sauce, salade et tomate.', 60, 'burgers', 'images/img-037.jpg', NOW() + INTERVAL '32 seconds'),
('Chicken Burger', 'Burger au poulet avec sauce, salade et tomate.', 70, 'burgers', 'images/img-037.jpg', NOW() + INTERVAL '33 seconds'),
('Camel Burger', 'Steak généreux de viande de chameau grillé, légumes frais et sauce épicée maison.', 90, 'burgers', NULL, NOW() + INTERVAL '34 seconds'),

-- Lasagnes (35)
('Lasagne Bolognaise + Soupe', 'Lasagne en couches de pâtes, sauce bolognaise maison gratinée au four, servie avec soupe.', 100, 'lasagnes', NULL, NOW() + INTERVAL '35 seconds'),

-- Poissons (36-37)
('Friture Calamar', 'Calamars frits croustillants servis avec sauce citronnée.', 100, 'poissons', NULL, NOW() + INTERVAL '36 seconds'),
('Tajine Pil Pil', 'Tajine de poissons aux crevettes, ail et huile d''olive, préparation traditionnelle.', 120, 'poissons', NULL, NOW() + INTERVAL '37 seconds'),

-- Brochettes (38-41)
('Brochette de Viande Hachée', 'Brochettes de viande hachée assaisonnée et grillée.', 80, 'brochettes', 'images/img-039.jpg', NOW() + INTERVAL '38 seconds'),
('Brochettes Mixtes', 'Assortiment de brochettes de viandes variées grillées.', 100, 'brochettes', 'images/img-040.jpg', NOW() + INTERVAL '39 seconds'),
('Brochette de Dinde', 'Brochettes de morceaux de dinde marinées et grillées.', 80, 'brochettes', 'images/img-041.jpg', NOW() + INTERVAL '40 seconds'),
('Brochette de Viande', 'Brochettes de viande de boeuf tendre grillée.', 100, 'brochettes', 'images/img-042.jpg', NOW() + INTERVAL '41 seconds'),

-- Shawarmas (42-44)
('Shawarma Dinde', 'Sandwich shawarma au pain libanais garni de dinde marinée.', 60, 'shawarmas', NULL, NOW() + INTERVAL '42 seconds'),
('Shawarma Mixte', 'Sandwich shawarma garni d''un mélange de viandes marinées.', 70, 'shawarmas', 'images/img-043.jpg', NOW() + INTERVAL '43 seconds'),
('Shawarma Plat', 'Assiette complète de shawarma de viandes servie avec garnitures.', 80, 'shawarmas', 'images/img-043.jpg', NOW() + INTERVAL '44 seconds'),

-- Paninis (45-48)
('Panini Dinde', 'Sandwich panini chaud à la dinde et fromage fondu.', 60, 'paninis', 'images/img-044.jpg', NOW() + INTERVAL '45 seconds'),
('Panini Viande Hachée', 'Sandwich panini chaud à la viande hachée et fromage.', 60, 'paninis', 'images/img-045.jpg', NOW() + INTERVAL '46 seconds'),
('Panini Mixte', 'Sandwich panini chaud aux viandes mixtes et fromage.', 70, 'paninis', 'images/img-046.jpg', NOW() + INTERVAL '47 seconds'),
('Panini Fruit De Mer', 'Pain grillé garni de crevettes, crabe, fromage fondu et sauce cocktail.', 80, 'paninis', NULL, NOW() + INTERVAL '48 seconds'),

-- Pizzas (49-54)
('Pizza Margherita', 'Pizza classique avec sauce tomate, mozzarella et origan.', 60, 'pizzas', 'images/img-008.jpg', NOW() + INTERVAL '49 seconds'),
('Pizza Thon', 'Pizza au thon, sauce tomate, olives et fromage.', 60, 'pizzas', 'images/img-013.jpg', NOW() + INTERVAL '50 seconds'),
('Pizza Fruit De Mer', 'Pizza riche en fruits de mer, sauce tomate et fromage.', 80, 'pizzas', 'images/img-009.jpg', NOW() + INTERVAL '51 seconds'),
('Pizza Bolognaise', 'Pizza savoureuse à la viande hachée bolognaise et fromage.', 60, 'pizzas', 'images/img-010.jpg', NOW() + INTERVAL '52 seconds'),
('Pizza 4 Saisons', 'Pizza aux quatre saisons avec un assortiment de garnitures.', 80, 'pizzas', 'images/img-011.jpg', NOW() + INTERVAL '53 seconds'),
('Pizza Poulet', 'Pizza garnie de morceaux de poulet, sauce tomate et fromage.', 60, 'pizzas', 'images/img-012.jpg', NOW() + INTERVAL '54 seconds'),

-- Végétarien (55-62)
('Tacos Végétarien', 'Tacos garni de légumes grillés, fromage et sauce maison.', 50, 'vegetarien', NULL, NOW() + INTERVAL '55 seconds'),
('Panini Végétarien', 'Pain grillé garni de légumes frais, fromage fondu et herbes.', 50, 'vegetarien', NULL, NOW() + INTERVAL '56 seconds'),
('Burritos Végétarien', 'Tortilla garnie de légumes, riz, haricots et fromage.', 50, 'vegetarien', NULL, NOW() + INTERVAL '57 seconds'),
('Omelette Végétarienne', 'Omelette garnie de légumes frais et fromage.', 60, 'vegetarien', NULL, NOW() + INTERVAL '58 seconds'),
('Tajine Marocain Végétarien', 'Tajine traditionnel aux légumes, olives et citron confit.', 70, 'vegetarien', NULL, NOW() + INTERVAL '59 seconds'),
('Tajine Couscous Végétarien', 'Couscous aux légumes de saison et pois chiches.', 80, 'vegetarien', NULL, NOW() + INTERVAL '60 seconds'),
('Pizza Végétarienne', 'Pizza aux légumes grillés, fromage mozzarella et herbes fraîches.', 70, 'vegetarien', NULL, NOW() + INTERVAL '61 seconds'),
('Pastilla Végétarienne', 'Feuilleté marocain aux légumes, amandes et épices douces.', 80, 'vegetarien', NULL, NOW() + INTERVAL '62 seconds'),

-- Boissons Fraiches (63-73)
('Jus de Pomme', 'Jus frais', 25, 'fraiches', 'images/img-052.jpg', NOW() + INTERVAL '63 seconds'),
('Jus d''Orange', 'Jus frais', 25, 'fraiches', 'images/img-053.jpg', NOW() + INTERVAL '64 seconds'),
('Jus de Banane', 'Jus frais', 25, 'fraiches', 'images/img-054.jpg', NOW() + INTERVAL '65 seconds'),
('Jus De Fruit De Saison', 'Jus frais', 30, 'fraiches', 'images/img-055.jpg', NOW() + INTERVAL '66 seconds'),
('Jus d''avocat', 'Jus frais', 30, 'fraiches', 'images/img-056.jpg', NOW() + INTERVAL '67 seconds'),
('Fanta - Orange (33Cl) Canette', 'Boisson gazeuse', 15, 'fraiches', 'images/img-057.jpg', NOW() + INTERVAL '68 seconds'),
('Fanta - Citron (33Cl) Canette', 'Boisson gazeuse', 15, 'fraiches', 'images/img-058.jpg', NOW() + INTERVAL '69 seconds'),
('Pom''s - Pomme (33Cl) Canette', 'Boisson gazeuse', 15, 'fraiches', 'images/img-059.jpg', NOW() + INTERVAL '70 seconds'),
('Sprite - Classique (33Cl) Canette', 'Boisson gazeuse', 15, 'fraiches', 'images/img-060.jpg', NOW() + INTERVAL '71 seconds'),
('Coca Cola - Classique (33Cl) Canette', 'Boisson gazeuse', 15, 'fraiches', 'images/img-061.jpg', NOW() + INTERVAL '72 seconds'),
('Hawaï - Tropical (33Cl) Canette', 'Boisson gazeuse', 15, 'fraiches', 'images/img-062.jpg', NOW() + INTERVAL '73 seconds'),

-- Boissons Chaudes (74-83)
('Café Espresso', 'Expresso serré, intense et aromatique.', 15, 'chaudes', NULL, NOW() + INTERVAL '74 seconds'),
('Café Américaine', 'Café allongé léger, doux et réconfortant.', 15, 'chaudes', NULL, NOW() + INTERVAL '75 seconds'),
('Café au Lait', 'Café crémeux mélangé au lait chaud fouetté.', 15, 'chaudes', NULL, NOW() + INTERVAL '76 seconds'),
('Thé à la Menthe', 'Thé marocain à la menthe fraîche, sucré à la perfection.', 15, 'chaudes', NULL, NOW() + INTERVAL '77 seconds'),
('Thé aux Herbes', 'Infusion de plantes aromatiques, idéale pour la digestion.', 15, 'chaudes', NULL, NOW() + INTERVAL '78 seconds'),
('Thé Noir Lipton', 'Thé noir corsé Lipton, robuste et tonifiant.', 15, 'chaudes', NULL, NOW() + INTERVAL '79 seconds'),
('Verveine', 'Infusion légère aux feuilles de verveine, apaisante.', 15, 'chaudes', NULL, NOW() + INTERVAL '80 seconds'),
('Cappuccino', 'Cappuccino à la mousse de lait onctueuse et cacao.', 20, 'chaudes', NULL, NOW() + INTERVAL '81 seconds'),
('Chocolat Chaud', 'Chocolat chaud crémeux, idéal pour les soirées fraîches.', 20, 'chaudes', NULL, NOW() + INTERVAL '82 seconds');
