USE AlcoSafe;
GO

INSERT INTO drink_type (name, description) VALUES
('Cerveza', 'Bebidas fermentadas a base de cebada y otros cereales.'),
('Vino', 'Bebidas fermentadas a partir de la uva.'),
('Destilados', 'Licores con alto porcentaje de alcohol como Vodka, Ron, Tequila.'),
('C�cteles', 'Mezclas de bebidas que contienen alcohol e ingredientes arom�ticos.');

INSERT INTO drink (name, alcohol_level, id_drink_type) VALUES
('Cerveza Rubia 330ml', 5.0, 1),
('Cerveza IPA 500ml', 6.5, 1),
('Vino Tinto Copa', 13.5, 2),
('Vino Blanco Copa', 12.0, 2),
('Shot de Tequila', 40.0, 3),
('Fernet con Coca', 39.0, 4),
('Mojito', 15.0, 4);

INSERT INTO user_ (email, password) VALUES
('juan.perez@email.com', 'hash_pwd_secure_1'),
('maria.gomez@email.com', 'hash_pwd_secure_2'),
('carlos.mendoza@email.com', 'hash_pwd_secure_3');

INSERT INTO profile (name, last_name, birth_date, weight, height, gender, id_user) VALUES
('Juan', 'P�rez', '1990-05-15', 80.5, 1.75, 'Masculino', 1),
('Mar�a', 'G�mez', '1995-08-22', 62.0, 1.65, 'Femenino', 2),
('Carlos', 'Mendoza', '1988-11-02', 90.0, 1.80, 'Masculino', 3);

INSERT INTO consumption_goal (description, start_date, end_date, status, id_user) VALUES
('No pasar de 2 cervezas el fin de semana', '2026-07-01', '2026-07-31', 'active', 1),
('Cero alcohol por un mes', '2026-07-01', '2026-08-01', 'active', 2),
('Reducir consumo en fiestas', '2026-06-01', '2026-06-30', 'completed', 3);

INSERT INTO recommendation (message, date, id_user) VALUES
('Recuerda beber un vaso de agua por cada bebida alcoh�lica.', '2026-07-08', 1),
('�Vas muy bien con tu meta de cero alcohol! Mantente firme.', '2026-07-09', 2),
('Alternar tus tragos con comida reduce el impacto del alcohol.', '2026-07-05', 3);

INSERT INTO consumption_log (date, observation, id_user) VALUES
('2026-07-08', 'Reuni�n informal de trabajo', 1),
('2026-07-09', 'Cena de aniversario', 3);

INSERT INTO consumption_detail (quantity, consumption_time, id_consumption_log, id_drink) VALUES
(2, '2026-07-08', 1, 1),
(1, '2026-07-09', 2, 3),
(1, '2026-07-09', 2, 6);

INSERT INTO consumption_session (start_time, end_time, id_user) VALUES
('2026-07-08', '2026-07-09', 1),
('2026-07-09', NULL, 3);

INSERT INTO emotional_state (name, description, moment, id_consumption_session) VALUES
('Alegre', 'Celebrando un logro laboral', 'Antes de empezar', 1),
('Estresado', 'D�a largo en la oficina', 'Al inicio', 2);

INSERT INTO consumption_record (quantity, date_time, estimated_bac, id_consumption_session, id_drink) VALUES
(1, '2026-07-08', 0.02, 1, 1),
(2, '2026-07-08', 0.06, 1, 1),
(2, '2026-07-09', 0.09, 2, 5);

INSERT INTO alert (message, risk_level, date_time, id_consumption_record) VALUES
('Tu nivel de alcohol en sangre est� subiendo. Considera parar.', 'Moderado', '2026-07-08', 2),
('L�mite legal excedido. No conduzcas bajo ninguna circunstancia.', 'Alto', '2026-07-09', 3);
GO
