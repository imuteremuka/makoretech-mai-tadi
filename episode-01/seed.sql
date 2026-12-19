-- Sample data from the episode. All names and numbers are made up.
-- Two suppliers share the name Baba Chipo: the primary key keeps them apart.

INSERT INTO suppliers (supplier_id, name, phone, arrival_time, quality_rating, can_deliver) VALUES
  (1, 'Amai Rudo',    '0771 000 001', '06:10', 3, 1),
  (2, 'Baba Chipo',   '0771 000 002', '06:40', 5, 1),
  (3, 'Sekuru Farai', '0771 000 003', '05:50', 4, 0),
  (4, 'Mai Nyasha',   '0771 000 004', '06:20', 4, 1),
  (5, 'Baba Chipo',   '0771 000 005', '07:30', 2, 1);
