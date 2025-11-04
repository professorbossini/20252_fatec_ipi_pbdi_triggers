

-- INSERT INTO tb_teste_trigger(texto) VALUES('e agora?');

-- CREATE OR REPLACE TRIGGER tg_depois_de_um_insert2
-- AFTER INSERT ON tb_teste_trigger
-- FOR STATEMENT
--   EXECUTE PROCEDURE fn_depois_de_um_insert();

-- CREATE OR REPLACE TRIGGER tg_antes_de_um_insert2
-- BEFORE INSERT ON tb_teste_trigger
-- FOR STATEMENT
--   EXECUTE PROCEDURE fn_antes_de_um_insert();

-- INSERT INTO tb_teste_trigger(texto)
-- VALUES('testando trigger de novo...');

-- CREATE OR REPLACE TRIGGER tg_depois_de_um_insert
-- AFTER INSERT ON tb_teste_trigger
-- FOR STATEMENT
--   EXECUTE FUNCTION fn_depois_de_um_insert();
-- CREATE OR REPLACE FUNCTION fn_depois_de_um_insert()
-- RETURNS TRIGGER
-- LANGUAGE plpgsql AS $$
-- BEGIN
--   RAISE NOTICE 'Trigger foi chamado depois do INSERT!';
--   RETURN NULL;
-- END;
-- $$


-- INSERT INTO tb_teste_trigger(texto) VALUES ('testando trigger');
-- SELECT * FROM tb_teste_trigger;
-- CREATE OR REPLACE TRIGGER  tg_antes_de_um_insert
-- BEFORE INSERT ON tb_teste_trigger
-- FOR EACH STATEMENT
--   EXECUTE FUNCTION fn_antes_de_um_insert();

-- CREATE OR REPLACE FUNCTION fn_antes_de_um_insert() RETURNS TRIGGER
-- LANGUAGE plpgsql
-- AS $$
-- BEGIN
--   RAISE NOTICE 'Trigger chamado antes do insert!';
--   -- mais sobre isso em breve
--   RETURN NULL;
-- END;
-- $$

-- CREATE TABLE tb_teste_trigger(
--   cod_teste_trigger SERIAL PRIMARY KEY,
--   texto VARCHAR(200)
-- );