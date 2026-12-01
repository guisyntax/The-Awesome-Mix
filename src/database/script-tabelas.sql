CREATE USER 'mix'@'%' IDENTIFIED BY '45112784ggAA!';

GRANT SELECT, INSERT, UPDATE ON mixtape.* TO 'mix'@'%';

FLUSH PRIVILEGES;

create database mixtape;
use mixtape;
			 
create table usuario(
	idUsuario int primary key auto_increment,
    nome varchar(45),
    email varchar(45) unique,
    senha varchar(45),
    dataCadastro datetime default current_timestamp
);

create table album (
    idAlbum int auto_increment primary key,
    nome varchar(50) not null,
    capa varchar(255) not null
);

create table musica (
    idMusica int auto_increment primary key,
    titulo varchar(45) not null,
    artista varchar(45) not null,
    arquivo varchar(255) not null,
    origem varchar(45) not null,
    fkAlbum int,
    constraint fkMusicaAlbum foreign key (fkAlbum) references album(idAlbum),
    constraint chkOrigem check (origem in ('Guilherme', 'Peter'))
);

create table reproducao (
    idReproducao int auto_increment primary key,
    fkUsuario int not null,
    fkMusica int not null,
    ouvidoEm datetime default current_timestamp,
    foreign key (fkUsuario) references usuario(idUsuario),
    foreign key (fkMusica) references musica(idMusica)
);

insert into album (idAlbum, nome, capa) values
(1, 'American Pie', 'assets/img/capas/american-pie.jpg'),
(2, 'Best of Blondie', 'assets/img/capas/best-of-blondie.jpg'),
(3, 'Come and Get Your Love', 'assets/img/capas/come-and-get-your-love.jpg'),
(4, 'Songs from the Big Chair', 'assets/img/capas/songs-from-the-big-chair.jpg'),
(5, 'Out of the Blue', 'assets/img/capas/out-of-the-blue.jpg'),
(6, 'Appetite for Destruction', 'assets/img/capas/appetite-for-destruction.jpg'),
(7, 'Non-Stop Erotic Cabaret', 'assets/img/capas/non-stop-erotic-cabaret.jpg'),
(8, 'Rhino Hi-Five: A-Ha', 'assets/img/capas/rhino-hi-five-a-ha.jpg'),
(9, 'An Innocent Man', 'assets/img/capas/an-innocent-man.jpg'),
(10, 'Past, Present & Future', 'assets/img/capas/past-present-and-future.jpg'),
(11, 'Bark at the Moon', 'assets/img/capas/bark-at-the-moon.jpg'),
(12, 'Marcos Valle', 'assets/img/capas/marcos-valle.jpg'),
(13, 'Road to Ruin', 'assets/img/capas/road-to-ruin.jpg'),
(14, 'Going Up', 'assets/img/capas/going-up.jpg'),
(15, 'Around the Fur', 'assets/img/capas/around-the-fur.jpg');

insert into musica (titulo, artista, arquivo, origem, fkAlbum) values
('American Pie', 'Don McLean', 'assets/audio/peter/american-pie.mp3', 'Peter', 1),
('Call Me', 'Blondie', 'assets/audio/peter/call-me.mp3', 'Peter', 2),
('Come and Get Your Love', 'Redbone', 'assets/audio/peter/come-and-get-your-love.mp3', 'Peter', 3),
('Everybody Wants to Rule the World', 'Tears for Fears', 'assets/audio/peter/everybody-wants-to-rule-the-world.mp3', 'Peter', 4),
('Mr. Blue Sky', 'Electric Light Orchestra', 'assets/audio/peter/mr-blue-sky.mp3', 'Peter', 5),
('Sweet Child O'' Mine', 'Guns N'' Roses', 'assets/audio/peter/sweet-child-o-mine.mp3', 'Peter', 6),
('Tainted Love', 'Soft Cell', 'assets/audio/peter/tainted-love.mp3', 'Peter', 7),
('Take On Me', 'a-ha', 'assets/audio/peter/take-on-me.mp3', 'Peter', 8),
('Uptown Girl', 'Billy Joel', 'assets/audio/peter/uptown-girl.mp3', 'Peter', 9),
('Are You Satisfied?', 'The Rah Band', 'assets/audio/guilherme/are-you-satisfied.mp3', 'Guilherme', 10),
('Bark at the Moon', 'Ozzy Osbourne', 'assets/audio/guilherme/bark-at-the-moon.mp3', 'Guilherme', 11),
('Estrelar', 'Marcos Valle', 'assets/audio/guilherme/estrelar.mp3', 'Guilherme', 12),
('I Wanna Be Sedated', 'Ramones', 'assets/audio/guilherme/i-wanna-be-sedated.mp3', 'Guilherme', 13),
('Messages from the Stars', 'The Rah Band', 'assets/audio/guilherme/message-from-the-stars.mp3', 'Guilherme', 14),
('My Own Summer (Shove It)', 'Deftones', 'assets/audio/guilherme/my-own-summer.mp3', 'Guilherme', 15);

insert into musica (titulo, artista, arquivo, origem, fkAlbum) values
('I Ran (So Far Away)', 'A Flock Of Seagulls', 'assets/audio/guilherme/i-ran-so-far-away.mp3', 'Guilherme', 16),
('Blitzkrieg Bop', 'Ramones', 'assets/audio/guilherme/blitzkrieg-bop.mp3', 'Guilherme', 17),
('Livin On A Prayer', 'Bon Jovi', 'assets/audio/guilherme/livin-on-a-prayer.mp3', 'Guilherme', 18),
('Bulls on Parade', 'Rage Against The Machine', 'assets/audio/guilherme/bulls-on-parade.mp3', 'Guilherme', 19),
('Immigrant Song' ,'Led Zeppelin', 'assets/audio/guilherme/immigrant-song.mp3', 'Guilherme', 20),
('Memory' ,'silver', 'assets/audio/peter/memory.mp3', 'Peter', 21),
('Heroes - 2017 Remaster', 'David Bowie', 'assets/audio/guilherme/heroes-2017-remaster.mp3', 'Guilherme',22);

insert into album (idAlbum, nome, capa) values
(16,'A Flock Of Seagulls','assets/img/capas/a-flock-of-seagulls.jpg'),
(17,'40th Anniversary Deluxe Edition', 'assets/img/capas/40-anniversary-deluxe-edition.jpg'),
(18,'Slippery When Wet', 'assets/img/capas/slippery-when-wet.jpg'),
(19,'Bulls On Parade', 'assets/img/capas/bulls-on-parade.jpg'),
(20,'Led Zeppelin III (Remaster)', 'assets/img/capas/led-zeppelin-III-(remaster).jpg'),
(21,'Silver', 'assets/img/capas/silver.jpg'),
(22,'"Heroes" - 2017 Remaster', 'assets/img/capas/heroes-2017-remaster.jpg');