
--     Crear Tabla
create table Ventas11 (
ID int,
Vendedor varchar (50),
Producto varchar (100),
Categoria varchar (50),
Sucursal varchar (50),
FechaVenta date,
Cantidad int,
PrecioUnitario int
);
select*from Ventas11

-- Insertar Datos

bulk insert Ventas11
from 'C:\Import\Ventas11.csv'
with (
firstrow = 2,
fieldterminator = ';',
rowterminator = '\n',
tablock,
codepage = '65001'
);

-- filtrar por sucursal
select*from Ventas11
where Sucursal = 'Buenos Aires'

-- Producto Con Mas Venta

select Producto,
      sum(Cantidad*PrecioUnitario) as PrecioTotal
      from Ventas11
      group by Producto
      order by PrecioTotal desc
      
-- Vendedor Con Mas Ventas
select Vendedor,
      sum(Cantidad*PrecioUnitario) as PrecioTotal
      from Ventas11
      group by Vendedor
      order by PrecioTotal desc
 select*from Ventas11



-- agregar columna para poner el precio total
alter table Ventas11
add PrecioTotal as (Cantidad*PrecioUnitario)



-- filtrar por tipo tabla dinamica 
 select Vendedor, Producto, PrecioTotal from Ventas11 order by PrecioTotal desc

 -- filtrar por vendedor
 select*from Ventas11 where Vendedor = 'Carlos' 

 -- Fecha que mas se vendio 
 Select FechaVenta, PrecioTotal from Ventas11 order by PrecioTotal desc

-- Juntar las ventas totales por sucursal
Select Sucursal, SUM (PrecioTotal) as PrecioSucursal
from Ventas11
Group by Sucursal
Order by PrecioSucursal desc

-- Ventas totales Mayor a 1000
select*from Ventas11 where PrecioTotal > 1000

-- vendedor con mas ventas totales
select Vendedor, sum (PrecioTotal) as PrecioVendedor
From Ventas11
group by Vendedor
Order by PrecioVendedor DESC

-- Categoria con mas ventas 
select Categoria, sum (PrecioTotal) as TotalCategoria
from Ventas11
group by Categoria
order by TotalCategoria Desc

select * from Ventas11


-- vendedor con mas cantidad vendida
select Vendedor, sum (cantidad) as CantidadTotal
from Ventas11
group by Vendedor
Order by CantidadTotal desc

-- ventas por vendedor y producto

select Vendedor, Producto,
sum(PrecioUnitario *Cantidad) as VentaPorVendedorYProducto
from ventas11
Group by Vendedor, Producto
Order by VentaPorVendedorYProducto desc 

select*from Ventas11

-- calcular comisiones

select Vendedor, Categoria,PrecioTotal,
case 
when PrecioTotal > 1500 then PrecioTotal * 0.10
when PrecioTotal > 1000 then PrecioTotal * 0.05
else PrecioTotal * 0
end as Comision
from Ventas11
order by Comision desc


-- promedio de ventas por vendedor 
select Vendedor, avg (PrecioTotal) as VentaPromedio
From Ventas11
Group by Vendedor
Order by VentaPromedio desc


-- Ventas Promedio Por Categoria
select Categoria, avg(PrecioTotal) as PromCategoria
From Ventas11
group by Categoria
Order by PromCategoria DESC

-- Cantidad Total y Promedio Por Categoria
Select Categoria,
sum(Cantidad) as CantidadUnidades,
avg(Cantidad) as PromedioUnidades
from Ventas11
Group by Categoria

-- Venta Promedio Por Sucursal
Select Sucursal,
avg (PrecioTotal) as PromSucursal
from Ventas11
Group by Sucursal 


-- Contar cuantas ventas hizo cada Sucursal 
select Sucursal, count (*) as CantidadVendida
From Ventas11 
Group by Sucursal
order by CantidadVendida DESC

select*from Ventas11

-- Top 5 Producto Mas Vendido

Select top 5 Producto, sum (PrecioTotal) as MasVendidos
From Ventas11
Group By Producto
Order by MasVendidos desc

-- top 10 Sucursales Con Mas Ventas
Select top 10 Sucursal, sum (PrecioTotal) as MasVentas
from Ventas11
group by Sucursal
Order by MasVentas desc

-- Top 10 Vendedor Con Mas STOCK
select top 10 Vendedor, sum (Cantidad) as STOCK
from Ventas11
group by Vendedor
Order by STOCK DESC

-- Que Producto hizo la venta mas cara?
select top 1 Producto, Cantidad, PrecioUnitario, SUM(PrecioTotal) as Monto
from Ventas11
group by Producto, Cantidad, PrecioUnitario
Order by Monto desc

-- Que Vendedor tiene mas STOCK
select top 1 Vendedor, sum (cantidad) as STOCK
from Ventas11
group by Vendedor
Order by STOCK DESC

-- top 5 de fechas con mas ventas
select top 5 FechaVenta, Vendedor, sum(PrecioTotal) as FechaConMasVentas
from Ventas11
group by FechaVenta, Vendedor
Order BY FechaConMasVentas desc

-- Cual fue el vendedor con mayor ventas?
select top 1 Vendedor, sum (PrecioTotal) as VendedorConMasVentas
from Ventas11
group by Vendedor
Order by VendedorConMasVentas desc

-- Cantidad Total Del Producto mas vendido 
SELECT SUM(Cantidad) AS Total_Productos_Vendidos
from Ventas11
select*from Ventas11
