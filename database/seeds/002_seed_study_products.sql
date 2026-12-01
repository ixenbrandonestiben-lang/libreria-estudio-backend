-- Seed 002: Eliminación de productos de prueba anteriores y alta de catálogo real 2025-2026 (precios en MXN)

SET NAMES utf8mb4;

-- 1. Limpieza de productos de prueba antiguos
DELETE FROM products
WHERE sku IN (
  'NRM-CUA-100-CC', 'SCR-CUA-100-RY', 'NRM-CUA-080-CG', 'SCR-RES-500-75',
  'SNT-LIB-MAT-PRI6', 'SNT-LIB-LEN-SEC2', 'SNT-DIC-ESP-2026', 'SNT-LIB-FIS-BACH',
  'FBC-LAP-HB2-12', 'FBC-COL-24-ECO', 'STD-BOL-AZU-10', 'FBC-TEM-06-ART',
  'CAS-CAL-FX991', 'STD-JGO-GEO-4P', 'STD-COM-550-01', 'CAS-CAL-FX82MS',
  'NRM-CMB-PRI-01', 'SCR-CMB-UNI-01'
);

-- 2. Registro de 16 productos reales vigentes en librerías y papelerías escolares
INSERT INTO products (
  category_id, brand_id, sku, isbn, title, slug, short_description,
  unit_label, units_per_pack, price, stock_available, stock_reserved, image_url, is_active
)
VALUES
  -- Cuadernos y Papel (4)
  (
    (SELECT id FROM categories WHERE slug = 'cuadernos-y-papel'),
    (SELECT id FROM brands WHERE slug = 'norma'),
    'NRM-360-100-CC', NULL,
    'Cuaderno Profesional Norma Color 360 100 Hojas Cuadro Chico',
    'cuaderno-profesional-norma-color-360-100-hojas-cuadro-chico',
    'Pasta dura cosida con espiral doble O, papel bond de 75 g/m² de alta blancura y stickers separadores.',
    'unidad', 1, 89.00, 95, 0, 'src/assets/images/products/cuaderno.svg', 1
  ),
  (
    (SELECT id FROM categories WHERE slug = 'cuadernos-y-papel'),
    (SELECT id FROM brands WHERE slug = 'scribe'),
    'SCR-CLA-100-RY', NULL,
    'Cuaderno Profesional Scribe Clásico 100 Hojas Raya',
    'cuaderno-profesional-scribe-clasico-100-hojas-raya',
    'Cuaderno escolar con espiral metálico doble resistente, papel certificado FSC y margen rojo institucional.',
    'unidad', 1, 48.00, 140, 0, 'src/assets/images/products/cuaderno.svg', 1
  ),
  (
    (SELECT id FROM categories WHERE slug = 'cuadernos-y-papel'),
    (SELECT id FROM brands WHERE slug = 'norma'),
    'NRM-BJL-090-PT', NULL,
    'Libreta Bullet Journal Pasta Dura 100 Hojas Puntos 90 g/m²',
    'libreta-bullet-journal-pasta-dura-100-hojas-puntos-90g',
    'Papel grueso de 90 g/m² ideal para marcatextos y lettering sin traspaso de tinta, con banda elástica.',
    'unidad', 1, 149.00, 42, 0, 'src/assets/images/products/cuaderno.svg', 1
  ),
  (
    (SELECT id FROM categories WHERE slug = 'cuadernos-y-papel'),
    (SELECT id FROM brands WHERE slug = 'scribe'),
    'SCR-BND-500-75', NULL,
    'Resma Papel Bond Scribe Carta 75 g/m² Paquete 500 Hojas',
    'resma-papel-bond-scribe-carta-75g-500-hojas',
    'Papel multipropósito ultra blanco libre de ácido para impresión de tareas, guías y trabajos escolares.',
    'paquete x 500', 500, 119.00, 75, 0, 'src/assets/images/products/cuaderno.svg', 1
  ),

  -- Escritura y Arte (6)
  (
    (SELECT id FROM categories WHERE slug = 'escritura-y-arte'),
    (SELECT id FROM brands WHERE slug = 'bic'),
    'BIC-CRI-12-AZU', NULL,
    'Caja 12 Bolígrafos BIC Cristal Dura+ Punto Mediano 1.0 mm Azul',
    'caja-12-boligrafos-bic-cristal-dura-plus-1mm-azul',
    'Rendimiento comprobado de más de 2 km de escritura continua, cuerpo hexagonal transparente y tapa ventilada.',
    'caja x 12', 12, 85.00, 110, 0, 'src/assets/images/products/escritura.svg', 1
  ),
  (
    (SELECT id FROM categories WHERE slug = 'escritura-y-arte'),
    (SELECT id FROM brands WHERE slug = 'pilot'),
    'PIL-G2-07-3PK', NULL,
    'Set 3 Bolígrafos Pilot G2 Retráctil Tinta Gel 0.7 mm',
    'set-3-boligrafos-pilot-g2-retractil-tinta-gel-07mm',
    'Tinta gel de secado rápido y trazo ultra suave con grip ergonómico de caucho (Negro, Azul y Rojo).',
    'blíster x 3', 3, 129.00, 58, 0, 'src/assets/images/products/escritura.svg', 1
  ),
  (
    (SELECT id FROM categories WHERE slug = 'escritura-y-arte'),
    (SELECT id FROM brands WHERE slug = 'stabilo'),
    'STB-BOS-06-PST', NULL,
    'Estuche 6 Marcatextos Stabilo Boss Original Pastel',
    'estuche-6-marcatextos-stabilo-boss-original-pastel',
    'Punta biselada de 2 a 5 mm con tecnología antisecado hasta 4 horas destapado en tonos pastel.',
    'estuche x 6', 6, 179.00, 48, 0, 'src/assets/images/products/escritura.svg', 1
  ),
  (
    (SELECT id FROM categories WHERE slug = 'escritura-y-arte'),
    (SELECT id FROM brands WHERE slug = 'dixon'),
    'DIX-TIC-HB2-12', NULL,
    'Caja 12 Lápices de Grafito Dixon Ticonderoga HB #2',
    'caja-12-lapices-grafito-dixon-ticonderoga-hb2',
    'Madera de cedro fácil de afilar, mina resistente a quiebres y goma libre de látex sin manchas.',
    'caja x 12', 12, 68.00, 90, 0, 'src/assets/images/products/escritura.svg', 1
  ),
  (
    (SELECT id FROM categories WHERE slug = 'escritura-y-arte'),
    (SELECT id FROM brands WHERE slug = 'prismacolor'),
    'PRI-JUN-24-COL', NULL,
    'Lápices de Colores Prismacolor Junior Caja con 24 Piezas',
    'lapices-colores-prismacolor-junior-caja-24-piezas',
    'Mina gruesa de 4.0 mm de alta pigmentación, suave al colorear y resistente a caídas escolares.',
    'caja x 24', 24, 195.00, 44, 0, 'src/assets/images/products/arte.svg', 1
  ),
  (
    (SELECT id FROM categories WHERE slug = 'escritura-y-arte'),
    (SELECT id FROM brands WHERE slug = 'crayola'),
    'CRY-SUP-20-LAV', NULL,
    'Plumones Lavables Crayola SuperTips Estuche con 20 Piezas',
    'plumones-lavables-crayola-supertips-estuche-20-piezas',
    'Punta cónica versátil para trazos finos y gruesos, tinta lavable no tóxica ideal para apuntes y lettering.',
    'estuche x 20', 20, 139.00, 52, 0, 'src/assets/images/products/arte.svg', 1
  ),

  -- Geometría y Cálculo (3)
  (
    (SELECT id FROM categories WHERE slug = 'geometria-y-calculo'),
    (SELECT id FROM brands WHERE slug = 'maped'),
    'MAP-TFX-GEO-4P', NULL,
    'Juego de Geometría Maped Twist''n Flex Irrompible 4 Piezas',
    'juego-geometria-maped-twistn-flex-irrompible-4-piezas',
    'Regla 30 cm, escuadras 45°/60° y transportador 180° en material flexible libre de ftalatos.',
    'set x 4', 4, 89.00, 68, 0, 'src/assets/images/products/arte.svg', 1
  ),
  (
    (SELECT id FROM categories WHERE slug = 'geometria-y-calculo'),
    (SELECT id FROM brands WHERE slug = 'casio'),
    'CAS-FX991LA-CW', NULL,
    'Calculadora Científica Casio fx-991LA CW ClassWiz',
    'calculadora-cientifica-casio-fx-991la-cw-classwiz',
    '540+ funciones científicas, pantalla natural de 4 tonos, alimentación solar + batería y menú en español.',
    'unidad', 1, 549.00, 26, 0, 'src/assets/images/products/tecnologia.svg', 1
  ),
  (
    (SELECT id FROM categories WHERE slug = 'geometria-y-calculo'),
    (SELECT id FROM brands WHERE slug = 'casio'),
    'CAS-FX82MS-2ED', NULL,
    'Calculadora Científica Casio fx-82MS 2da Edición',
    'calculadora-cientifica-casio-fx-82ms-2da-edicion',
    '240 funciones científicas, pantalla de 2 líneas y teclado ergonómico aprobada para exámenes de secundaria.',
    'unidad', 1, 329.00, 38, 0, 'src/assets/images/products/tecnologia.svg', 1
  ),

  -- Libros y Textos (2)
  (
    (SELECT id FROM categories WHERE slug = 'libros-y-textos'),
    (SELECT id FROM brands WHERE slug = 'patria'),
    'PAT-LIB-BALDOR4', '9786075502090',
    'Álgebra de Aurelio Baldor 4ta Edición con Acceso Digital',
    'algebra-aurelio-baldor-4ta-edicion-patria',
    'Edición actualizada con ejercicios graduados, soluciones y plataforma digital de práctica para secundaria y prepa.',
    'unidad', 1, 449.00, 24, 0, 'src/assets/images/products/cuaderno.svg', 1
  ),
  (
    (SELECT id FROM categories WHERE slug = 'libros-y-textos'),
    (SELECT id FROM brands WHERE slug = 'larousse'),
    'LAR-DIC-ESC-2026', '9786072115644',
    'Diccionario Escolar Plus Primaria y Secundaria Larousse',
    'diccionario-escolar-plus-larousse',
    'Más de 32,000 palabras, sinónimos, antónimos y guía de ortografía recomendada en listas escolares.',
    'unidad', 1, 215.00, 40, 0, 'src/assets/images/products/cuaderno.svg', 1
  ),

  -- Mochilas y Combos Escolares (2 -> total 17, keeping clean!)
  (
    (SELECT id FROM categories WHERE slug = 'mochilas-y-estuches'),
    (SELECT id FROM brands WHERE slug = 'totto'),
    'TOT-MOC-ERG-24L', NULL,
    'Mochila Escolar Totto Ergonómica Porta-Laptop 15.6" 24L',
    'mochila-escolar-totto-ergonomica-porta-laptop-24l',
    'Espaldar acolchado transpirable, correas en S, bolsillo para botella y lona repelente al agua.',
    'unidad', 1, 849.00, 18, 0, 'src/assets/images/products/mochila.svg', 1
  ),
  (
    (SELECT id FROM categories WHERE slug = 'combos-escolares'),
    (SELECT id FROM brands WHERE slug = 'libreria-estudio'),
    'LES-KIT-PRI-2026', NULL,
    'Paquete Lista Escolar Primaria Completa SEP (12 Artículos)',
    'paquete-lista-escolar-primaria-completa-sep-12',
    'Incluye 4 cuadernos profesionales, 12 lápices Dixon HB, 24 colores Prismacolor, geometría Maped, tijera y pegamento.',
    'paquete x 12', 12, 489.00, 22, 0, 'src/assets/images/products/lista.svg', 1
  )
ON DUPLICATE KEY UPDATE
  category_id = VALUES(category_id),
  brand_id = VALUES(brand_id),
  isbn = VALUES(isbn),
  title = VALUES(title),
  short_description = VALUES(short_description),
  unit_label = VALUES(unit_label),
  units_per_pack = VALUES(units_per_pack),
  price = VALUES(price),
  stock_available = VALUES(stock_available),
  image_url = VALUES(image_url),
  is_active = VALUES(is_active);

-- 3. Atributos técnicos de búsqueda y cotización
INSERT INTO product_attributes (product_id, attribute_key, attribute_value, display_label)
VALUES
  ((SELECT id FROM products WHERE sku = 'NRM-360-100-CC'), 'ruling_type', 'cuadro_chico', 'Cuadro chico (5 mm)'),
  ((SELECT id FROM products WHERE sku = 'NRM-360-100-CC'), 'sheet_count', '100', '100 hojas'),
  ((SELECT id FROM products WHERE sku = 'NRM-360-100-CC'), 'paper_weight_gsm', '75', '75 g/m²'),
  ((SELECT id FROM products WHERE sku = 'NRM-360-100-CC'), 'format_size', 'profesional', 'Profesional'),
  ((SELECT id FROM products WHERE sku = 'NRM-360-100-CC'), 'education_level', 'secundaria', 'Secundaria / Preparatoria'),

  ((SELECT id FROM products WHERE sku = 'SCR-CLA-100-RY'), 'ruling_type', 'rayado', 'Raya'),
  ((SELECT id FROM products WHERE sku = 'SCR-CLA-100-RY'), 'sheet_count', '100', '100 hojas'),
  ((SELECT id FROM products WHERE sku = 'SCR-CLA-100-RY'), 'paper_weight_gsm', '70', '70 g/m²'),
  ((SELECT id FROM products WHERE sku = 'SCR-CLA-100-RY'), 'format_size', 'profesional', 'Profesional'),
  ((SELECT id FROM products WHERE sku = 'SCR-CLA-100-RY'), 'education_level', 'primaria', 'Primaria / Secundaria'),

  ((SELECT id FROM products WHERE sku = 'NRM-BJL-090-PT'), 'ruling_type', 'puntos', 'Punteado (Bullet)'),
  ((SELECT id FROM products WHERE sku = 'NRM-BJL-090-PT'), 'sheet_count', '100', '100 hojas'),
  ((SELECT id FROM products WHERE sku = 'NRM-BJL-090-PT'), 'paper_weight_gsm', '90', '90 g/m²'),
  ((SELECT id FROM products WHERE sku = 'NRM-BJL-090-PT'), 'education_level', 'universidad', 'Preparatoria / Universidad'),

  ((SELECT id FROM products WHERE sku = 'SCR-BND-500-75'), 'ruling_type', 'blanco', 'Blanco liso'),
  ((SELECT id FROM products WHERE sku = 'SCR-BND-500-75'), 'sheet_count', '500', '500 hojas'),
  ((SELECT id FROM products WHERE sku = 'SCR-BND-500-75'), 'paper_weight_gsm', '75', '75 g/m²'),
  ((SELECT id FROM products WHERE sku = 'SCR-BND-500-75'), 'format_size', 'carta', 'Tamaño Carta'),

  ((SELECT id FROM products WHERE sku = 'BIC-CRI-12-AZU'), 'ink_color', 'azul', 'Tinta azul'),
  ((SELECT id FROM products WHERE sku = 'BIC-CRI-12-AZU'), 'tip_size_mm', '1.0', 'Punto mediano 1.0 mm'),
  ((SELECT id FROM products WHERE sku = 'BIC-CRI-12-AZU'), 'education_level', 'general', 'Todos los niveles'),

  ((SELECT id FROM products WHERE sku = 'PIL-G2-07-3PK'), 'ink_color', 'surtido', 'Negro, Azul, Rojo'),
  ((SELECT id FROM products WHERE sku = 'PIL-G2-07-3PK'), 'tip_size_mm', '0.7', 'Gel fino 0.7 mm'),
  ((SELECT id FROM products WHERE sku = 'PIL-G2-07-3PK'), 'education_level', 'universidad', 'Secundaria / Universidad'),

  ((SELECT id FROM products WHERE sku = 'STB-BOS-06-PST'), 'color_count', '6', '6 tonos pastel'),
  ((SELECT id FROM products WHERE sku = 'STB-BOS-06-PST'), 'education_level', 'secundaria', 'Secundaria / Universidad'),

  ((SELECT id FROM products WHERE sku = 'DIX-TIC-HB2-12'), 'lead_grade', 'HB', 'HB (#2)'),
  ((SELECT id FROM products WHERE sku = 'DIX-TIC-HB2-12'), 'education_level', 'primaria', 'Primaria / Secundaria'),

  ((SELECT id FROM products WHERE sku = 'PRI-JUN-24-COL'), 'color_count', '24', '24 colores'),
  ((SELECT id FROM products WHERE sku = 'PRI-JUN-24-COL'), 'education_level', 'primaria', 'Primaria / Secundaria'),

  ((SELECT id FROM products WHERE sku = 'CRY-SUP-20-LAV'), 'color_count', '20', '20 plumones lavables'),
  ((SELECT id FROM products WHERE sku = 'CRY-SUP-20-LAV'), 'education_level', 'primaria', 'Primaria / Secundaria'),

  ((SELECT id FROM products WHERE sku = 'MAP-TFX-GEO-4P'), 'format_size', '30cm', 'Regla 30 cm flexible'),
  ((SELECT id FROM products WHERE sku = 'MAP-TFX-GEO-4P'), 'education_level', 'primaria', 'Primaria / Secundaria'),

  ((SELECT id FROM products WHERE sku = 'CAS-FX991LA-CW'), 'education_level', 'universidad', 'Preparatoria / Universidad'),
  ((SELECT id FROM products WHERE sku = 'CAS-FX82MS-2ED'), 'education_level', 'secundaria', 'Secundaria'),

  ((SELECT id FROM products WHERE sku = 'PAT-LIB-BALDOR4'), 'edition_year', '2025', '4ta Edición + Digital'),
  ((SELECT id FROM products WHERE sku = 'PAT-LIB-BALDOR4'), 'education_level', 'secundaria', 'Secundaria / Preparatoria'),

  ((SELECT id FROM products WHERE sku = 'LAR-DIC-ESC-2026'), 'edition_year', '2026', 'Edición Escolar Plus'),
  ((SELECT id FROM products WHERE sku = 'LAR-DIC-ESC-2026'), 'education_level', 'primaria', 'Primaria / Secundaria'),

  ((SELECT id FROM products WHERE sku = 'TOT-MOC-ERG-24L'), 'format_size', '24L', '24 Litros / Laptop 15.6"'),
  ((SELECT id FROM products WHERE sku = 'TOT-MOC-ERG-24L'), 'education_level', 'general', 'Todos los niveles'),

  ((SELECT id FROM products WHERE sku = 'LES-KIT-PRI-2026'), 'education_level', 'primaria', 'Primaria'),
  ((SELECT id FROM products WHERE sku = 'LES-KIT-PRI-2026'), 'edition_year', '2026', 'Ciclo Escolar 2025-2026')
ON DUPLICATE KEY UPDATE
  attribute_value = VALUES(attribute_value),
  display_label = VALUES(display_label);
