create view uniones as
select id_personaje as id, nombre, (select foto from apariciones ap where ap.id_personaje = p.id_personaje order by edad desc limit 1) as foto, 'personaje' as categoria from personajes p 
union select id_actor as id, concat(nombre,' ',apellido) as nombre, foto, 'actor' as categoria from actores
union select id_planeta as id, nombre, foto, 'planeta' as categoria from planetas
union select id_pelicula as id, titulo, poster as foto, 'pelicula' as categoria from peliculas;

select * from uniones; 

drop view uniones;
drop database starwars;