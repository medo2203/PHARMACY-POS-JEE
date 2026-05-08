-- V4: Real pharmacy seed data
-- Categories
INSERT INTO categories (name) VALUES
  ('Analgesics'),
  ('Antibiotics'),
  ('Antihypertensives'),
  ('Antidiabetics'),
  ('Antihistamines'),
  ('Gastrointestinal'),
  ('Vitamins & Supplements'),
  ('Respiratory'),
  ('Dermatology'),
  ('Cardiovascular')
ON CONFLICT DO NOTHING;

-- Suppliers
INSERT INTO suppliers (name, phone, email, address) VALUES
  ('Sanofi Maroc',          '0522-441100', 'contact@sanofi.ma',       'Casablanca, Zone Industrielle'),
  ('Pfizer Maroc',          '0537-771200', 'info@pfizer.ma',           'Rabat, Hay Riad'),
  ('Roche Maroc',           '0522-889900', 'maroc@roche.com',          'Casablanca, Maarif'),
  ('Novartis Maroc',        '0537-663300', 'contact@novartis.ma',      'Rabat, Agdal'),
  ('GlaxoSmithKline Maroc', '0522-554400', 'gsk@gsk.ma',              'Casablanca, Ain Sebaa'),
  ('AstraZeneca Maroc',     '0537-445500', 'az@astrazeneca.ma',        'Rabat, Centre Ville'),
  ('Bayer Maroc',           '0522-336600', 'bayer@bayer.ma',           'Casablanca, Sidi Maarouf'),
  ('Abbott Maroc',          '0537-227700', 'abbott@abbott.ma',         'Rabat, Hassan'),
  ('Merck Maroc',           '0522-118800', 'merck@merck.ma',           'Casablanca, Bourgogne'),
  ('Zentiva Maroc',         '0537-009900', 'zentiva@zentiva.ma',       'Rabat, Youssoufia')
ON CONFLICT DO NOTHING;

-- Medicines (name, description, price, quantity, min_stock, expiry_date, category_id, supplier_id)
INSERT INTO medicines (name, description, price, quantity, min_stock, expiry_date, category_id, supplier_id) VALUES

-- Analgesics (cat 1)
('Paracétamol 500mg',        'Comprimé analgésique et antipyrétique',                           12.50,  200, 30, '2027-06-30',
  (SELECT id FROM categories WHERE name='Analgesics'),
  (SELECT id FROM suppliers WHERE name='Zentiva Maroc')),

('Ibuprofène 400mg',         'Anti-inflammatoire non stéroïdien',                               18.00,  150, 25, '2027-03-31',
  (SELECT id FROM categories WHERE name='Analgesics'),
  (SELECT id FROM suppliers WHERE name='Sanofi Maroc')),

('Aspirine 100mg',           'Acide acétylsalicylique, antiagrégant plaquettaire',               8.00,  180, 20, '2027-09-30',
  (SELECT id FROM categories WHERE name='Analgesics'),
  (SELECT id FROM suppliers WHERE name='Bayer Maroc')),

('Tramadol 50mg',            'Analgésique opioïde pour douleurs modérées à sévères',            45.00,   60, 10, '2026-12-31',
  (SELECT id FROM categories WHERE name='Analgesics'),
  (SELECT id FROM suppliers WHERE name='Zentiva Maroc')),

('Diclofénac 75mg',          'Anti-inflammatoire injectable ou oral',                           22.00,   90, 15, '2027-01-31',
  (SELECT id FROM categories WHERE name='Analgesics'),
  (SELECT id FROM suppliers WHERE name='Novartis Maroc')),

-- Antibiotics (cat 2)
('Amoxicilline 500mg',       'Antibiotique de la famille des pénicillines',                     28.00,  120, 20, '2027-04-30',
  (SELECT id FROM categories WHERE name='Antibiotics'),
  (SELECT id FROM suppliers WHERE name='GlaxoSmithKline Maroc')),

('Azithromycine 500mg',      'Antibiotique macrolide à spectre large',                          55.00,   80, 15, '2026-11-30',
  (SELECT id FROM categories WHERE name='Antibiotics'),
  (SELECT id FROM suppliers WHERE name='Pfizer Maroc')),

('Ciprofloxacine 500mg',     'Fluoroquinolone à large spectre',                                 38.00,   70, 10, '2027-02-28',
  (SELECT id FROM categories WHERE name='Antibiotics'),
  (SELECT id FROM suppliers WHERE name='Bayer Maroc')),

('Doxycycline 100mg',        'Tétracycline à large spectre',                                    32.00,   50, 10, '2027-05-31',
  (SELECT id FROM categories WHERE name='Antibiotics'),
  (SELECT id FROM suppliers WHERE name='Zentiva Maroc')),

('Métronidazole 500mg',      'Antibiotique et antiparasitaire',                                 15.00,  100, 20, '2027-07-31',
  (SELECT id FROM categories WHERE name='Antibiotics'),
  (SELECT id FROM suppliers WHERE name='Sanofi Maroc')),

-- Antihypertensives (cat 3)
('Amlodipine 5mg',           'Inhibiteur calcique pour hypertension',                           35.00,   90, 15, '2027-08-31',
  (SELECT id FROM categories WHERE name='Antihypertensives'),
  (SELECT id FROM suppliers WHERE name='Pfizer Maroc')),

('Ramipril 5mg',             'Inhibiteur de l''enzyme de conversion',                           42.00,   75, 10, '2027-06-30',
  (SELECT id FROM categories WHERE name='Antihypertensives'),
  (SELECT id FROM suppliers WHERE name='Sanofi Maroc')),

('Losartan 50mg',            'Antagoniste des récepteurs de l''angiotensine II',                48.00,   60, 10, '2026-10-31',
  (SELECT id FROM categories WHERE name='Antihypertensives'),
  (SELECT id FROM suppliers WHERE name='Merck Maroc')),

('Bisoprolol 5mg',           'Bêtabloquant cardiosélectif',                                     38.00,   55, 10, '2027-03-31',
  (SELECT id FROM categories WHERE name='Antihypertensives'),
  (SELECT id FROM suppliers WHERE name='Merck Maroc')),

('Hydrochlorothiazide 25mg', 'Diurétique thiazidique',                                          12.00,  110, 20, '2027-09-30',
  (SELECT id FROM categories WHERE name='Antihypertensives'),
  (SELECT id FROM suppliers WHERE name='Novartis Maroc')),

-- Antidiabetics (cat 4)
('Metformine 850mg',         'Biguanide pour diabète de type 2',                                18.00,  130, 20, '2027-04-30',
  (SELECT id FROM categories WHERE name='Antidiabetics'),
  (SELECT id FROM suppliers WHERE name='Merck Maroc')),

('Glibenclamide 5mg',        'Sulfonylurée stimulant la sécrétion d''insuline',                 14.00,   80, 15, '2027-01-31',
  (SELECT id FROM categories WHERE name='Antidiabetics'),
  (SELECT id FROM suppliers WHERE name='Sanofi Maroc')),

('Sitagliptine 100mg',       'Inhibiteur de la DPP-4',                                        120.00,   40,  8, '2027-07-31',
  (SELECT id FROM categories WHERE name='Antidiabetics'),
  (SELECT id FROM suppliers WHERE name='Merck Maroc')),

('Insuline Glargine 100U/mL','Insuline basale longue durée d''action',                         185.00,   25,  5, '2026-09-30',
  (SELECT id FROM categories WHERE name='Antidiabetics'),
  (SELECT id FROM suppliers WHERE name='Sanofi Maroc')),

-- Antihistamines (cat 5)
('Cétirizine 10mg',          'Antihistaminique non sédatif',                                    16.00,  160, 25, '2027-10-31',
  (SELECT id FROM categories WHERE name='Antihistamines'),
  (SELECT id FROM suppliers WHERE name='GlaxoSmithKline Maroc')),

('Loratadine 10mg',          'Antihistaminique de 2ème génération',                             18.00,  140, 20, '2027-08-31',
  (SELECT id FROM categories WHERE name='Antihistamines'),
  (SELECT id FROM suppliers WHERE name='Zentiva Maroc')),

('Desloratadine 5mg',        'Métabolite actif de la loratadine',                               32.00,   90, 15, '2027-05-31',
  (SELECT id FROM categories WHERE name='Antihistamines'),
  (SELECT id FROM suppliers WHERE name='Merck Maroc')),

-- Gastrointestinal (cat 6)
('Oméprazole 20mg',          'Inhibiteur de la pompe à protons',                                22.00,  170, 25, '2027-06-30',
  (SELECT id FROM categories WHERE name='Gastrointestinal'),
  (SELECT id FROM suppliers WHERE name='AstraZeneca Maroc')),

('Pantoprazole 40mg',        'Inhibiteur de la pompe à protons',                                35.00,  120, 20, '2027-04-30',
  (SELECT id FROM categories WHERE name='Gastrointestinal'),
  (SELECT id FROM suppliers WHERE name='Zentiva Maroc')),

('Métoclopramide 10mg',      'Antiémétique et prokinétique',                                    12.00,  100, 15, '2027-02-28',
  (SELECT id FROM categories WHERE name='Gastrointestinal'),
  (SELECT id FROM suppliers WHERE name='Sanofi Maroc')),

('Smecta 3g',                'Diosmectite, antidiarrhéique adsorbant',                          28.00,   90, 15, '2027-11-30',
  (SELECT id FROM categories WHERE name='Gastrointestinal'),
  (SELECT id FROM suppliers WHERE name='Sanofi Maroc')),

('Lactulose 10g/15mL',       'Laxatif osmotique',                                               24.00,   70, 10, '2027-03-31',
  (SELECT id FROM categories WHERE name='Gastrointestinal'),
  (SELECT id FROM suppliers WHERE name='Abbott Maroc')),

-- Vitamins & Supplements (cat 7)
('Vitamine C 1000mg',        'Acide ascorbique, antioxydant',                                   15.00,  200, 30, '2028-01-31',
  (SELECT id FROM categories WHERE name='Vitamins & Supplements'),
  (SELECT id FROM suppliers WHERE name='Bayer Maroc')),

('Vitamine D3 1000UI',       'Cholécalciférol pour la santé osseuse',                           35.00,  150, 25, '2027-12-31',
  (SELECT id FROM categories WHERE name='Vitamins & Supplements'),
  (SELECT id FROM suppliers WHERE name='Abbott Maroc')),

('Magnésium 300mg',          'Complément en magnésium contre la fatigue',                       28.00,  120, 20, '2027-10-31',
  (SELECT id FROM categories WHERE name='Vitamins & Supplements'),
  (SELECT id FROM suppliers WHERE name='Novartis Maroc')),

('Oméga-3 1000mg',           'Acides gras essentiels EPA/DHA',                                  65.00,   80, 10, '2027-09-30',
  (SELECT id FROM categories WHERE name='Vitamins & Supplements'),
  (SELECT id FROM suppliers WHERE name='Roche Maroc')),

('Zinc 15mg',                'Oligoélément essentiel pour l''immunité',                         18.00,  110, 15, '2027-11-30',
  (SELECT id FROM categories WHERE name='Vitamins & Supplements'),
  (SELECT id FROM suppliers WHERE name='Zentiva Maroc')),

-- Respiratory (cat 8)
('Salbutamol 100mcg',        'Bronchodilatateur bêta-2 à courte durée',                         52.00,   55, 10, '2027-01-31',
  (SELECT id FROM categories WHERE name='Respiratory'),
  (SELECT id FROM suppliers WHERE name='GlaxoSmithKline Maroc')),

('Béclométasone 250mcg',     'Corticostéroïde inhalé',                                          85.00,   40,  8, '2026-12-31',
  (SELECT id FROM categories WHERE name='Respiratory'),
  (SELECT id FROM suppliers WHERE name='GlaxoSmithKline Maroc')),

('Montelukast 10mg',         'Antagoniste des leucotriènes pour l''asthme',                     72.00,   45, 10, '2027-05-31',
  (SELECT id FROM categories WHERE name='Respiratory'),
  (SELECT id FROM suppliers WHERE name='Merck Maroc')),

('Bromhexine 8mg',           'Mucolytique et expectorant',                                      22.00,   80, 15, '2027-07-31',
  (SELECT id FROM categories WHERE name='Respiratory'),
  (SELECT id FROM suppliers WHERE name='Novartis Maroc')),

-- Dermatology (cat 9)
('Bétaméthasone 0.05% crème','Corticostéroïde topique',                                         28.00,   60, 10, '2027-03-31',
  (SELECT id FROM categories WHERE name='Dermatology'),
  (SELECT id FROM suppliers WHERE name='GlaxoSmithKline Maroc')),

('Clotrimazole 1% crème',    'Antifongique topique',                                            22.00,   70, 10, '2027-06-30',
  (SELECT id FROM categories WHERE name='Dermatology'),
  (SELECT id FROM suppliers WHERE name='Bayer Maroc')),

('Acide fusidique 2% crème', 'Antibiotique topique',                                            38.00,   50,  8, '2026-11-30',
  (SELECT id FROM categories WHERE name='Dermatology'),
  (SELECT id FROM suppliers WHERE name='Abbott Maroc')),

-- Cardiovascular (cat 10)
('Atorvastatine 20mg',       'Statine hypocholestérolémiante',                                  55.00,   85, 10, '2027-08-31',
  (SELECT id FROM categories WHERE name='Cardiovascular'),
  (SELECT id FROM suppliers WHERE name='Pfizer Maroc')),

('Rosuvastatine 10mg',       'Statine de haute puissance',                                      68.00,   65,  8, '2027-06-30',
  (SELECT id FROM categories WHERE name='Cardiovascular'),
  (SELECT id FROM suppliers WHERE name='AstraZeneca Maroc')),

('Clopidogrel 75mg',         'Antiagrégant plaquettaire',                                       42.00,   70, 10, '2027-04-30',
  (SELECT id FROM categories WHERE name='Cardiovascular'),
  (SELECT id FROM suppliers WHERE name='Sanofi Maroc')),

('Warfarine 5mg',            'Anticoagulant oral',                                               18.00,   45,  8, '2027-02-28',
  (SELECT id FROM categories WHERE name='Cardiovascular'),
  (SELECT id FROM suppliers WHERE name='Abbott Maroc')),

('Furosémide 40mg',          'Diurétique de l''anse, insuffisance cardiaque',                   10.00,  100, 15, '2027-09-30',
  (SELECT id FROM categories WHERE name='Cardiovascular'),
  (SELECT id FROM suppliers WHERE name='Zentiva Maroc'))

ON CONFLICT DO NOTHING;
