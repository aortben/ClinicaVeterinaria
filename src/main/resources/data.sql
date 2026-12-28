INSERT INTO cliente (nombre, apellidos, dni, telefono, email, direccion) VALUES
('Vicente', 'Rubio Lara', '00000001R', '+34 600 00 00 01', 'vicente.rubio@example.com', 'Calle Olmo 7'),
('Esther', 'Díaz Navarro', '00000002W', '+34 600 00 00 02', 'esther.diaz@example.com', 'Avda. Libertad 45'),
('Marcos', 'Iglesias Vega', '00000003A', '+34 600 00 00 03', 'marcos.iglesias@example.com', 'Calle Naranjo 12'),
('Ricardo', 'Soto Gil', '00000004G', '+34 600 00 00 04', 'ricardo.soto@example.com', 'Plaza Mayor 1, Bajo'),
('Silvia', 'Gómez Martín', '00000005M', '+34 600 00 00 05', 'silvia.gomez@example.com', 'Paseo de Gracia 101'),
('Javier', 'Hernández Paz', '00000006Y', '+34 600 00 00 06', 'javier.hernandez@example.com', 'Calle Alameda 5, 2º');

INSERT INTO veterinario (nombre, apellidos, numero_colegiado, email, especialidad) VALUES
('Laura', 'Martínez', 'VET-001', 'laura.martinez.vet@clinica.com', 'Cirugía'),
('Carlos', 'Ruiz', 'VET-002', 'carlos.ruiz.vet@clinica.com', 'Medicina Interna'),
('Sofía', 'Alvarez', 'VET-003', 'sofia.alvarez.derm@clinica.com', 'Dermatología'),
('Pablo', 'Sánchez', 'VET-004', 'pablo.sanchez.exo@clinica.com', 'Exóticos'),
('Ana', 'Vázquez', 'VET-005', 'ana.vazquez.oftal@clinica.com', 'Oftalmología');

INSERT INTO mascota (nombre, especie, raza, fecha_nacimiento, peso, cliente_id) VALUES
('Mortadelo', 'Perro', 'Caniche Toy', '2023-01-20', 5.5, 1),
('Filemón', 'Perro', 'Caniche Toy', '2023-01-20', 6.0, 1),
('Tambor', 'Conejo', 'Belier', '2024-06-01', 1.8, 2),
('Bimba', 'Perro', 'Breton', '2020-08-15', 10.3, 3),
('Arwen', 'Perro', 'Labrador', '2017-11-05', 36.2, 3),
('Wiwi', 'Gato', 'Siamés', '2018-03-10', 4.5, 4),
('Nermal', 'Gato', 'Persa', '2020-09-12', 5.3, 5);

INSERT INTO cita_veterinaria (fecha_hora, motivo, diagnostico, estado, mascota_id, veterinario_id) VALUES
('2025-01-10 10:00:00', 'Vacunación anual', 'Paciente sano. Se aplica DHPPi.', 'Realizada', 1, 2),
('2025-01-15 11:30:00', 'Revisión por picazón', 'Dermatitis atópica leve.', 'Realizada', 4, 3),
('2025-01-25 16:00:00', 'Traumatismo ocular', 'Úlcera corneal leve.', 'Realizada', 5, 5),
('2025-02-01 09:30:00', 'Crecimiento dental', 'Recorte de incisivos.', 'Realizada', 3, 4),
('2025-12-12 17:00:00', 'Revisión post-operatoria', NULL, 'Pendiente', 2, 1),
('2025-12-15 12:00:00', 'Vacuna Leishmania', NULL, 'Pendiente', 7, 2),
('2025-12-20 16:30:00', 'Revisión piel anual', NULL, 'Pendiente', 6, 3),
('2025-01-05 18:00:00', 'Limpieza dental', NULL, 'Cancelada', 4, 1);

INSERT INTO tratamiento (descripcion, medicamento, precio, observaciones, cita_id) VALUES
('Vacuna DHPPi', 'Canigen', 35.00, 'Lote 45B. Próximo recordatorio en 1 año.', 1),
('Revisión General', NULL, 20.00, 'Constantes vitales normales. Peso estable.', 1),
('Consulta Dermatología', NULL, 50.00, 'Se tomaron muestras para citología.', 2),
('Champú terapéutico', 'Clorexiderm', 18.50, 'Uso 2 veces por semana.', 2),
('Consulta Oftalmología', NULL, 65.00, 'Se aplicó fluoresceína.', 3),
('Pomada Tópica Ocular', 'Terramicina', 14.00, 'Aplicar 3 veces al día.', 3),
('Recorte de Incisivos', NULL, 25.00, 'Se pautó revisión cada 4 meses.', 4),
('Sutura Menor', NULL, 40.00, 'Retirar puntos en 7 días.', 5);

INSERT INTO usuario (email, password, rol, cliente_id, veterinario_id) VALUES
('vet@test.com', '$2a$10$VOm5r4NbY5vFjPlWH0eQtejLk.o/vNWiWSeMm/FnKMmAB2DDUneXa', 'VETERINARIO', NULL, 1),
('cliente@test.com', '$2a$10$VOm5r4NbY5vFjPlWH0eQtejLk.o/vNWiWSeMm/FnKMmAB2DDUneXa', 'CLIENTE', 1, NULL);
