create database Act1;

use Act1;

create table Empleados( -- create table caracteristica
IDempleado Int auto_increment primary key not null,
Nombre varchar(18),
Apellido varchar(20) not null ,
Sector Enum ('adm', 'ventas', 'compras', 'RRHH'),
Edad Int default 35 not null, 
Sexo char(1) not null,
Barrio_vivienda int default ('Belgrano'),
Codpostal char(4),
Ingreso INT not null,
Sueldo Decimal(10,2) not null,
Antigüedad Decimal(10,2) not null default 250.00,
Celular varchar(20) NOT null,

primary key(IDempleado),
    constraint chk_sexo check (Sexo IN ('f', 'm')),
    constraint chk_codpostal check (CodPostal regexp '^[0-9]{4}$'),
    constraint chk_ingreso check (Ingreso between 1000 and 7500)
);

insert into Empleados (Nombre, Apellido, Sector, Edad, Sexo, Barrio_vivienda, CodPostal, Ingreso, Sueldo, Antiguedad, Celular) values
('Carlos', 'González', 'Adm', 40, 'M', 'Belgrano', '1428', 2011, 450000.00, 500.00, '1122334455'),
('Ana', 'Martínez', 'RRHH', 35, 'F', 'Almagro', '1174', 2011, 480000.00, 250.00, '1133445566'),
('Luis', 'Rodríguez', 'Ventas', 28, 'M', 'Flores', '1406', 2015, 390000.00, 150.00, '1144556677'),
('Sofía', 'López', 'RRHH', 42, 'F', 'Belgrano', '1426', 2011, 520000.00, 600.00, '1155667788'),
('Mariano', 'Gómez', 'Compras', 33, 'M', 'Almagro', '1178', 2011, 410000.00, 250.00, '1166778899'),
('Lucía', 'Fernández', 'RRHH', 26, 'F', 'Flores', '1407', 2019, 460000.00, 100.00, '1177889900'),
('Diego', 'Álvarez', 'Ventas', 50, 'M', 'Belgrano', '1428', 2010, 550000.00, 800.00, '1188990011'),
('Laura', 'Díaz', 'Adm', 31, 'F', 'Almagro', '1182', 2011, 430000.00, 300.00, '1199001122'),
('Javier', 'Pérez', 'Compras', 45, 'M', 'Flores', '1406', 2008, 470000.00, 900.00, '1122334466'),
('Elena', 'Romero', 'RRHH', 29, 'F', 'Caballito', '1405', 2022, 490000.00, 250.00, '1133445577'),
('Martín', 'Sánchez', 'Ventas', 37, 'M', 'Palermo', '1425', 2012, 420000.00, 400.00, '1144556688'),
('Clara', 'Torres', 'Adm', 24, 'F', 'Flores', '1406', 2023, 380000.00, 50.00, '1155667799'),
('Facundo', 'Ruiz', 'Compras', 35, 'M', 'San Telmo', '1063', 2014, 440000.00, 250.00, '1166778800'),
('Camila', 'Blanco', 'RRHH', 38, 'F', 'Almagro', '1174', 2013, 510000.00, 450.00, '1177889911'),
('Santiago', 'Castro', 'Ventas', 22, 'M', 'Boedo', '1218', 2024, 350000.00, 250.00, '1188990022');

select * from Empleados;

select Nombre, Apellido from Empleados 
where Barrio_vivienda = 'Belgrano';

select Apellido, Edad from Empleados 
Where Ingreso between 2010 and 2012;

select COUNT(*) AS Cantidad_Mujeres_RRHH from Empleados 
where Sexo = 'F' and Sector = 'RRHH';

Select Apellido, Sector, Celular from Empleados;

select Nombre, Apellido, Sueldo from Empleados 
where Barrio_vivienda in ('Almagro', 'Flores')
order by Apellido desc;

Select count(*) as Total_Empleados from Empleados;

(Select 'Mayor' as Tipo, Nombre, Apellido, Edad from Empleados order by Edad desc limit 1)
union
(select 'Más Joven' as Tipo, Nombre, Apellido, Edad from Empleados order by Edad asc limit 1);

select avg(Edad) as Promedio_Edades_General from Empleados;

select avg(Edad) as Promedio_Edades_RRHH from Emplados 
where Sector = 'RRHH';

