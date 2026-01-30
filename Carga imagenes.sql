select * from actores;
SHOW VARIABLES LIKE 'secure_file_priv';
SHOW VARIABLES LIKE 'local_infile';
SELECT LENGTH(LOAD_FILE("C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/StarWars/Actores/mcgregor.jpg")) AS bytes; -- veo si es != null

update actores
set foto = LOAD_FILE("C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/StarWars/Actores/christensen.jpg")
where apellido = 'christensen';

alter table actores modify column foto mediumblob;

select *, year(fecha_nacimiento) from actores;
select * from peliculas;
select * from planetas;
select * from facciones;	
select * from apariciones inner join personajes using (id_personaje);
select * from naves;

select * from apariciones inner join actores using(id_actor);
use starwars;
drop database starwars;
select * from peliculas;

