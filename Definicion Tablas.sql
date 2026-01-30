create database starwars;
use starwars;

create table actores (
	id_actor int auto_increment,
    nombre varchar(25) not null,
    apellido varchar(25) not null,
    fecha_nacimiento date not null,
    nacionalidad varchar(25) not null,
    genero enum('Masculino','Femenino','No binario','No especificado') not null,
    foto varchar(100),
    primary key (id_actor)    
);

create table peliculas (
	id_pelicula int auto_increment,
    episodio int not null unique,
    titulo varchar(50) not null,
    anio_estreno int not null,
    anio varchar(10),
    duracion int not null,
    presupuesto double,
    recaudado double,
    sinopsis text not null,
    poster varchar(100),
    primary key (id_pelicula)
);

create table planetas (
	id_planeta int auto_increment,
    nombre varchar(25) unique not null,
    sistema_estelar varchar(50) not null,
    region enum('Nucleo','Borde Medio','Borde Exterior','Region Desconocida') not null, -- agregar si hace falta
    tipo enum('Desertico','Helado','Ciudad','Acuatico','Volcánico','Selvático','Pantanoso','Capital','Desconocido') not null,
    clima varchar(50),
    gravedad double,
    poblacion_aproximada bigint,
    gobierno varchar(20),
    capital varchar(50),
    foto varchar(100),
	primary key (id_planeta)
);

create table especies (
	id_especie int auto_increment,
    nombre varchar(50) not null unique,
    esperanza_de_vida int,
    altura_promedio int,
    habilidades varchar(100),
    idioma varchar(20),
    id_planeta_origen int,
    primary key (id_especie),
    foreign key (id_planeta_origen) references planetas (id_planeta)
);

create table personajes (
	id_personaje int auto_increment,
    nombre varchar(50) not null,
    genero varchar(20),
    sensible_a_la_fuerza bool not null,
    biografia varchar(150) not null,
    id_especie int not null,
    id_planeta_origen int not null,
    primary key (id_personaje),
    foreign key (id_especie) references especies (id_especie),
    foreign key (id_planeta_origen) references planetas (id_planeta)
);

create table naves ( 
	id_nave int auto_increment,
    nombre varchar(25) not null,
    modelo varchar(25) not null,
    fabricante varchar(20),
    tipo enum ('Caza estelar','Bombardero','Carguero','Transporte','Nave capital','Transbordador','Fragata','Corbeta') not null,
    velocidad_maxima int,
    foto varchar(100),
    id_duenio int,
    id_primer_pelicula int,
    primary key (id_nave),
    foreign key (id_duenio) references personajes (id_personaje),
    foreign key (id_primer_pelicula) references peliculas (id_pelicula)
);

create table facciones (
	id_faccion int auto_increment,
    nombre varchar(25) not null,
    tipo enum ('Religiosa', 'Politica', 'Militar') not null,
    periodo_existencia varchar(20),
    logo varchar(100),
    id_lider int,
    primary key (id_faccion),
    foreign key (id_lider) references personajes (id_personaje)
);

create table apariciones (
	id_aparicion int auto_increment,
    rol enum ('Protagonista','Secundario','Cameo'),
    alias varchar(25),
    edad int not null,
    rango enum('Padawan','Jedi','Sith','Senador','Gobernador','General','Comandante','Soldado','Sargento'),
    foto varchar(100),
    altura int,
    peso double,
    estado enum ('Vivo','Muerto','Desconocido') not null,
    descripcion varchar(150) not null,
    id_actor int not null,
    id_faccion int,
    id_personaje int not null,
    id_pelicula int not null,
    primary key (id_aparicion),
    foreign key (id_actor) references actores(id_actor),
    foreign key (id_faccion) references facciones(id_faccion),
    foreign key (id_personaje) references personajes(id_personaje),
    foreign key (id_pelicula) references peliculas(id_pelicula),
    
    constraint unique(id_personaje, id_pelicula)
);

create table eventos (
	id_evento int auto_increment,
    titulo varchar(20) not null,
    fecha varchar(10),
    descripcion text not null,
    resultado varchar(50),
    imagen varchar(100),
    id_planeta int,	
    id_pelicula int not null,
    primary key (id_evento),
    foreign key (id_planeta) references planetas (id_planeta),
    foreign key (id_pelicula) references peliculas (id_pelicula)
);
