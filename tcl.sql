create database db_export;
use db_export;

create table if not exists departamento(
	id int primary key auto_increment,
    nome varchar(30),
    localizacao varchar(50),
    orcamento decimal(10,2)
);


    
  insert into departamento(nome,localizacao,orcamento) values
	('TI','Prédio Principal - 3º Andar',500000.00),
	('Recursos Humanos','Anexo A - 1º Andar',150000.00),
 	('Marketing','Prédio Principal - 2º Andar',25000.00),
	('Financeiro','Anexo B - Térreo',350000.75),
	('Vendas','Comercial',800000.00);
    
   
 start transaction;
	update departamento set orcamento = orcamento + 1000.00 where nome = 'TI';
	update departamento set orcamento = orcamento + 1000.00 where nome = 'Financeiro';
 commit;
 
start transaction;
	update departamento set orcamento = orcamento - 5000 where nome = 'Marketing';
	update departamento set orcamento = orcamento - 5000 where nome = 'Vendas';
rollback; 
 
select * from departamento;
 
start transaction;
	update departamento set orcamento = orcamento + 7000.00 where nome = 'Recursos Humanos';
savepoint ajuste_parcial;
	update departamento set orcamento = orcamento + 2000.00 where nome = 'Vendas';
rollback to ajuste_parcial;
commit;    
    
select * from departamento;