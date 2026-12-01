-- Seed 001: Categorías y marcas reales de librería y papelería escolar (idempotente)

SET NAMES utf8mb4;

INSERT INTO categories (parent_id, name, slug, description, is_active)
VALUES
  (NULL, 'Cuadernos y Papel', 'cuadernos-y-papel', 'Cuadernos profesionales, escolares, libretas bullet journal, blocs marquilla y resmas bond.', 1),
  (NULL, 'Libros y Textos', 'libros-y-textos', 'Libros de estudio, textos académicos de referencia, diccionarios y guías escolares.', 1),
  (NULL, 'Escritura y Arte', 'escritura-y-arte', 'Bolígrafos de larga duración, tinta gel, lápices HB, marcatextos pastel, colores y plumones.', 1),
  (NULL, 'Geometría y Cálculo', 'geometria-y-calculo', 'Juegos de geometría flexibles, compases de precisión y calculadoras científicas Casio.', 1),
  (NULL, 'Mochilas y Estuches', 'mochilas-y-estuches', 'Mochilas ergonómicas escolares con porta-laptop, lapiceras y organizadores.', 1),
  (NULL, 'Combos Escolares', 'combos-escolares', 'Paquetes armados con base en listas oficiales por nivel educativo.', 1)
ON DUPLICATE KEY UPDATE
  name = VALUES(name),
  description = VALUES(description),
  is_active = VALUES(is_active);

INSERT INTO brands (name, slug, is_active)
VALUES
  ('Norma', 'norma', 1),
  ('Scribe', 'scribe', 1),
  ('BIC', 'bic', 1),
  ('Pilot', 'pilot', 1),
  ('Stabilo', 'stabilo', 1),
  ('Dixon', 'dixon', 1),
  ('Faber-Castell', 'faber-castell', 1),
  ('Prismacolor', 'prismacolor', 1),
  ('Crayola', 'crayola', 1),
  ('Maped', 'maped', 1),
  ('Staedtler', 'staedtler', 1),
  ('Casio', 'casio', 1),
  ('Larousse', 'larousse', 1),
  ('Grupo Editorial Patria', 'patria', 1),
  ('Totto', 'totto', 1),
  ('Librería Estudio', 'libreria-estudio', 1)
ON DUPLICATE KEY UPDATE
  name = VALUES(name),
  is_active = VALUES(is_active);
