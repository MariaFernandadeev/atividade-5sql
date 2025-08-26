--comando para criar um banco de dados
create database LocadoraDB;

--comando para verificar informações do BD
exec sp_helpdb LocadoraDB;

--comando para selecionar o BD a ser usado
use LocadoraDB;

create table Cliente (
IDCliente int primary key,
Nome varchar (100) not null,
Email varchar (100),
Telefone varchar (20),
DataNascimento date
);

select * from Cliente

create table Categoria (
IDCategoria int primary key,
NomeCategoria varchar (50) not null
);

select * from Categoria

create table Filmes (
IDFilme int primary key,
Titulo varchar (100) not null,
AnoLancamento int,
IDCategoria int,
foreign key (IDCategoria) references Categoria(IDCategoria)
);

select * from Filmes

create table Locacao (
IDLocacao int primary key,
IDCliente int,
IDFilme int,
DataLocacao date,
DataDevolucao date,
foreign key (IDCliente) references Cliente(IDCliente),
foreign key (IDFilme) references Filmes(IDFilme)
);
GO

select * from Locacao

--comando para adicionar uma nova coluna nop BD
alter table Cliente
add CPF varchar (11);

--comando para inserir dados em uma tabela
insert into Cliente values
(2, 'Maria Souza', 'maria@email.com', '(14)99999-0000', '1985-05-22', '98745612310');

insert into Categoria Values
(1, 'Ação'),
(2, 'Comédia'),
(3, 'Drama');

insert into Filmes Values
(1, 'Missão Impossível', 2018, 1),
(2, 'Minions', 2009, 2),
(3, 'Carros', 2010, 3);

insert into Locacao values
(1,1,1, '2025-01-01', '2025-06-05'),
(2,2,2, '2025-06-02', '2025-06-07');

select *from Locacao;

--comando para atualizar dados
update Cliente
set Telefone = '(14)97777-8497'
where IDCliente = 1;

--consultas com select
select * from Categoria

select AnoLancamento, Titulo
from Filmes;

select Titulo
from Filmes;

select IDFilme
from Filmes;

select IDCategoria
from Filmes;

select distinct IDCategoria
from Filmes;

select * from ClienteSenaiBrotas

--comando para criar uma tabela com dados de outra
select Nome, Email
into ClienteSenaiBrotas
from Cliente;



INSERT INTO Cliente (IDCliente, Nome, Email, Telefone, DataNascimento, CPF) VALUES
(3, 'Ana Silva', 'ana.silva@email.com', '(11) 98877-1234', '1990-05-12', '12345678901'),
(4, 'Bruno Costa', 'bruno.costa@email.com', '(21) 99765-4321', '1985-03-22', '23456789012'),
(5, 'Carla Souza', 'carla.souza@email.com', '(31) 98811-2233', '1992-11-08', '34567890123'),
(6, 'Diego Pereira', 'diego.pereira@email.com', '(41) 99988-1122', '1988-07-19', '45678901234'),
(7, 'Eduarda Lima', 'eduarda.lima@email.com', '(51) 99123-4455', '1995-09-30', '56789012345'),
(8, 'Felipe Almeida', 'felipe.almeida@email.com', '(61) 99321-5566', '1983-12-05', '67890123456'),
(9, 'Gabriela Rocha', 'gabriela.rocha@email.com', '(71) 98765-7788', '1998-01-17', '78901234567'),
(10, 'Henrique Santos', 'henrique.santos@email.com', '(81) 99654-8899', '1991-04-25', '89012345678'),
(11, 'Isabela Martins', 'isabela.martins@email.com', '(91) 99543-6677', '1986-10-02', '90123456789'),
(12, 'João Oliveira', 'joao.oliveira@email.com', '(11) 98456-3322', '1993-02-14', '11223344556'),
(13, 'Karen Ribeiro', 'karen.ribeiro@email.com', '(21) 98322-9988', '1989-06-09', '22334455667'),
(14, 'Lucas Fernandes', 'lucas.fernandes@email.com', '(31) 98111-3344', '1994-08-21', '33445566778'),
(15, 'Mariana Dias', 'mariana.dias@email.com', '(41) 98665-4455', '1997-03-11', '44556677889'),
(16, 'Nicolas Teixeira', 'nicolas.teixeira@email.com', '(51) 98234-5566', '1987-12-29', '55667788990'),
(17, 'Olivia Castro', 'olivia.castro@email.com', '(61) 98123-6677', '1999-09-07', '66778899001'),
(18, 'Paulo Mendes', 'paulo.mendes@email.com', '(71) 98987-7788', '1984-05-03', '77889900112'),
(19, 'Renata Gomes', 'renata.gomes@email.com', '(81) 98876-8899', '1996-07-15', '88990011223'),
(20, 'Thiago Araujo', 'thiago.araujo@email.com', '(91) 99754-9900', '1990-11-28', '99001122334');

select * from Filmes

insert into Categoria values
(4, 'Romance'),
(5, 'Suspence'),
(6, 'Terror'),
(7, 'Ficção Científica'),
(8, 'Fantasia'),
(9, 'Aventura'),
(10, 'Animação'),
(11, 'Musical'),
(12, 'Documentário'),
(13, 'Guerra'),
(14, 'Mistério'),
(15, 'Policial');

exec sp_rename 'Filmes.AnoLancamente', 'AnoLancamento', 'COLUMN';

INSERT INTO Filmes (IDFilme, Titulo, AnoLancamento, IDCategoria) VALUES
(5, 'O Resgate Impossível', 2020, 1),   
(6, 'Risos em Família', 2018, 2),       
(7, 'Além das Estrelas', 2021, 7),      
(8, 'A Lenda do Dragão', 2019, 8),      
(9, 'Noites de Terror', 2017, 6),       
(10, 'Corações em Chamas', 2016, 4),    
(11, 'Mistério na Floresta', 2022, 14),  
(12, 'O Último Soldado', 2015, 13),      
(13, 'Viagem Sem Volta', 2019, 9),       
(14, 'A Vida de Einstein', 2014, 12),   
(15, 'Cidade Sob Pressão', 2020, 15),   
(16, 'O Grande Espetáculo', 2018, 11),  
(17, 'Sombras do Passado', 2021, 5),    
(18, 'O Reino Perdido', 2017, 8),       
(19, 'Operação Relâmpago', 2016, 1),    
(20, 'Rindo à Toa', 2022, 2); 

INSERT INTO Locacao VALUES
(3,3,5,  '2025-06-03', '2025-06-06'),
(4,4,3,  '2025-06-04', '2025-06-10'),
(5,5,7,  '2025-06-05', '2025-06-09'),
(6,6,8,  '2025-06-06', '2025-06-12'),
(7,7,4,  '2025-06-07', '2025-06-11'),
(8,8,10, '2025-06-08', '2025-06-13'),
(9,9,6,  '2025-06-09', '2025-06-14'),
(10,10,9, '2025-06-10', '2025-06-15'),
(11,11,11,'2025-06-11', '2025-06-16'),
(12,12,12,'2025-06-12', '2025-06-17'),
(13,13,13,'2025-06-13', '2025-06-18'),
(14,14,14,'2025-06-14', '2025-06-19'),
(15,15,15,'2025-06-15', '2025-06-20'),
(16,16,16,'2025-06-16', '2025-06-21'),
(17,17,2, '2025-06-17', '2025-06-22'),
(18,18,1, '2025-06-18', '2025-06-23');

select * from Locacao

alter table Filmes
add PrecoFilmes decimal (10,2);

update Filmes
set PrecoFilmes = 60.50
where IDFilme = 1;

update Filmes
set PrecoFilmes = 2.50
where IDFilme = 3;

update Filmes
set PrecoFilmes = 18.75
where IDFilme = 4;

update Filmes
set PrecoFilmes = 20.00
where IDFilme = 5;

update Filmes
set PrecoFilmes = 22.50
where IDFilme = 6;

update Filmes
set PrecoFilmes = 25.00
where IDFilme = 7;

update Filmes
set PrecoFilmes = 27.50
where IDFilme = 8;

update Filmes
set PrecoFilmes = 30.00
where IDFilme = 9;

update Filmes
set PrecoFilmes = 32.50
where IDFilme = 10;

update Filmes
set PrecoFilmes = 35.00
where IDFilme = 11;

update Filmes
set PrecoFilmes = 37.50
where IDFilme = 12;

update Filmes
set PrecoFilmes = 40.00
where IDFilme = 13;

update Filmes
set PrecoFilmes = 42.50
where IDFilme = 14;

update Filmes
set PrecoFilmes = 45.00
where IDFilme = 15;

update Filmes
set PrecoFilmes = 47.50
where IDFilme = 16;

update Filmes
set PrecoFilmes = 50.00
where IDFilme = 17;

update Filmes
set PrecoFilmes = 52.50
where IDFilme = 18;

update Filmes
set PrecoFilmes = 55.00
where IDFilme = 19;

update Filmes
set PrecoFilmes = 60.50
where IDFilme = 20;

--consulta para retornar valores em um intervalo de tempo
select * from Filmes
where AnoLancamento between 2006 and 2015;

--comando usado para ordernar os resultados de uma consulta com base em uma ou mais colunas
select Titulo, PrecoFilmes
from Filmes
order by PrecoFilmes asc;

select Titulo, PrecoFilmes
from Filmes
order by PrecoFilmes desc;

--comando para filtrar registros que correspondem a uma lista de valores
select * from Filmes
where AnoLancamento in ('2016' , '2020');

--comando que retorna resultados somente se todas condiçoes forem verdadeiras
select * from Filmes
where AnoLancamento = '2020' and PrecoFilmes = '9,99';

--comando que retorna resultados se pelo menos uma das condições forem verdadeiras
select * from Filmes
where AnoLancamento = '2014' or AnoLancamento = '2020';

--comando que inverte o resultado de uma condição
select * from Filmes
where not AnoLancamento = '2020';

--exercícios da atividade 4
select Titulo, AnoLancamento
from Filmes
where IDCategoria = 1;

select Nome
from Cliente
order by Nome asc;

select Titulo, AnoLancamento
from Filmes
where AnoLancamento between '2028' and '2021';

select * from Filmes
where Titulo like 'O';

select * from Cliente
where DataNascimento between 1990 and 1995;

select * from Filmes
where IDCategoria in (2, 3, 5);

select * from Cliente
where Nome like 'Silva';

select * from Filmes
where not IDCategoria = 6;

select * from Filmes
where AnoLancamento > 2018 and (IDCategoria = 1 or IDCategoria = 7);

select * from Filmes
where IDCategoria = 9
order by AnoLancamento desc;

--aula dia 26/08
use LocadoraDB;

--exemplos com INT
select Titulo, AnoLancamento
from Filmes
where AnoLancamento > 2019;

select Nome, DataNascimento
from Cliente
where DataNascimento > '1990-01-01';

--exemplos com FLOAT
select IDFilme, PrecoFilmes
from Filmes
where PrecoFilmes < 15.00;

select Nome, DataNascimento
from Cliente
where DataNascimento < '1996-01-01'

--exemplo com DECIMAL
select IDFilme, PrecoFilmes
from Filmes
where PrecoFilmes > 38.77;

select IDFilme, PrecoFilmes
from Filmes
where PrecoFilmes between 15.50 and 21.50;

--Filtros com campos data
select * from Cliente
where DataNascimento <= '1996-01-01';

--comando para retornar a data e hora da maquina
select DATEADD(dd,20,getdate());

--comando para retornar o comprimento de um nome
select Nome, LEN(Nome) 'Comprimento do Nome'
from Cliente;

--atividade 5 dia 26/08
--1
select Titulo, AnoLancamento
from Filmes
where AnoLancamento > 2015;

--2
select Nome, DataNascimento
from Cliente
where DataNascimento < '1990-01-01';

--3
select Titulo, PrecoFilmes
from Filmes
where PrecoFilmes < 20.00;

--4
select Titulo, PrecoFilmes
from Filmes
where PrecoFilmes between 15.50 and 25.00;

--5
select distinct c.NomeCategoria, f.Titulo, f.AnoLancamento
from Filmes f
join Categoria c on f.IDCategoria = c.IDCategoria
where f.AnoLancamento < 2015;

--6
select l.IDLocacao, c.Nome, f.Titulo,
l.DataLocacao,
dateadd(day, 7, l.DataLocacao) as DataPrevistaDevolucao
from Locacao l
join Cliente c on l.IDCliente = c.IDCliente
join Filmes f on l.IDFilme = f.IDFilme;
