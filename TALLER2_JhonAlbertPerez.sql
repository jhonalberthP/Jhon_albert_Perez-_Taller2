# TALLER 2; El presente taller tiene como objetivo realizar una practica donde aplique los comandos, algunas funciones de SQL y afiance conceptos que me permitan llevar a cabo analisis sacar conclusiones a partir de un conjuntomde datos especifas.

# SELECT Y WHERE

#Nombre y apellido de todos los clientes
USE sakila; #iniciar con el comando
SELECT * FROM customer; #iniciamos consultando la base de actores suministrada en sakila
SELECT first_name, last_name FROM customer; # untilizamos el comando SELECT para obtener esta informacion de la base de datos, recordemos "SELECT campos FROM tablas"

# Peliculas con duracion mayor a 120 minutos

SELECT * FROM film # revisamos los titulos de las columnas de la tabbla peliculas para determinar la que nos indica el tiempo de duracion de cada una "length" de este modo utilizamos el comando WHERE para esta filtracion 
WHERE length > 120; # filtra unicamente las filas que cumplen esta condicion.

# ORDER BY

# Ordenar clientes por apellido orden alfabetico A - Z
SELECT customer_id, last_name # seleccionamos primero la columna con el codigo clientes y apellidos clientes 
FROM customer # de la tabla clientes 
ORDER BY last_name ASC; # utilizamos el comando ASC para establecer el orden alfabetico

# Top las cinco peliculas mas largas
SELECT title, length # iniciamos con la seleccion del nombre de la pelicula y la duracion en minutos
FROM film # la tabla de peliculas 
WHERE length = (SELECT MAX(length)  FROM film) # utilizamos el comando WHERE para filtrar la filas, junto con la agregacion MAX (group by) al ser una funcion lleva parentesis para poner el dato que se va a agrupar, de esta manera lograr que me arroje las peliculas de mayor duracion.
LIMIT 5; # como es para una cantidad especifica, me arroja las cinco primeras peliculas de mas duracion.

# INNER JOIN 

# Cantidad pagada, fecha de pago con nombrey apellido del cliente.

SELECT customer.first_name, customer.last_name, payment.amount, payment.payment_date FROM  payment # # al requerir saber quien es el cliente y cuanto pago, al observar el esquema de relaciones (customer, payment)donde encontramos losnombres y apellidos; los pagos y las fechas, comando FROM para elegir la columna principal de pagos.
JOIN customer ON payment.customer_id = customer.customer_id; #  comando JOIN para unir las tablas payment y customer.

# Peliculas alquiladas

SELECT film.title, inventory.inventory_id, rental.rental_date FROM film # debemos seleccionar para este caso las tres tablas que contengan los titulos de las peliculas, la cantidad de la que se dispone(inventario) y rental que es el estado de alquiler de una pelicula, teniendo en cuenta que las peliculas alquiladas tienen una fecha de salida.
JOIN inventory ON film.film_id = inventory.film_id # para establecer la primera relacion, utilizamos comando JOIN con la tabla inventory, donde esta contenido film_id(fk: llave  foranea)
JOIN rental ON inventory.inventory_id = rental.inventory_id; # la relacion que es inventory_id que es llave foranea de inventory  y esta conteninda en rental, de esta manera al ejecutar se espera que arroje como resultado las peliculas allquiladas(fecha de salida del almacen).  

# LEFT JOIN 

# Nombre y apellidos de clientes sin pago

SELECT * FROM payment; # Me vi en la necesidad de revisar la tabla para ver si existe la columna  clientes sin pago, pero encuentro es clientes con pago 0.00, es decir filas que contienen este valor

SELECT customer.first_name, customer.last_name FROM customer
LEFT JOIN payment ON customer.customer_id = payment.customer_id 
WHERE payment.payment_id IS NULL; #  cuando utilizo este comando  (IS NULL) no me  arroja resultado alguno, probablemente sea que no existen clientes con cero pagos.

# Nuevo codigo
SELECT customer.first_name, customer.last_name, payment.amount FROM customer # selecciona las columnas solamente son importantes en esta parte del analisis
LEFT JOIN payment ON customer.customer_id = payment.customer_id # Utilizo  LEFT JOIN  para relacionar tablas Y ON para saber a quien corresponde el valor 0.00  que apaece en la columna amount
WHERE payment.amount =  0.00;
 
 # Nombres de las peliculas y su duracion de aquellos titulos que no tienen actores
 
 SELECT film_actor.actor_id,film.title, film.length FROM film_actor # necesitamos que SQL nos muestre titulos de las peliculas y la duracion teniendo en cuenta que sean peliculas que no cuentan con la participacion de actores 
 RIGHT JOIN film ON film_actor.film_id = film.film_id # utilizamos el comando RIGHT JOIN porque lee de izquierda a derecha, por tal razon le damos prioridad a la que se ubica en la derecha
 WHERE film_actor.actor_id IS NULL; # con WHERE filtramos las peliculas que no tienen participacion de actores
 
 # INSERT, UPDATE, DELETE 
 
 # Insertar actor temporal, Actualizar actor y Eliminar actor

# Insertar actor
INSERT INTO actor (first_name, last_name) # nuevo actor ( nombre de mi mascota)
VALUES ('DJANGO','PEREZ'); 
SELECT * FROM actor
WHERE first_name = 'DJANGO' AND last_name = 'PEREZ';

#Actualizar actor 
UPDATE actor # actualizar actor ( mi nombre)
SET 
    first_name = 'JHON',
    last_name = 'PEREZ'
WHERE actor_id = 221; # filtro que muestra inicamente actor en la fila con la nomenclatura 223
SELECT * FROM actor;

# Borrar actor # suprime el actor en la posicion 223 Django perz 
DELETE FROM actor
WHERE actor_id = 223;


# CONSULTAS AVANZADAS 

# Top 5 clientes con mayor cantidad de dinero pagado al servicio de rentas

SELECT customer.first_name, customer.last_name, SUM(payment.amount) AS total_pagado # seleccionamos la tabla customerpara extraer los nombres con los apellidos de los clientes que mas pagaron alquiler de peliculas, a la vez incluimos la funcion de agregacion SUM con el fin de obtener los pagos individuales de un cliente en total hasta el moneto, es necesario crear un alias para tener un nombre de refiera al total pagado
FROM customer 
JOIN payment ON customer.customer_id = payment.customer_id # relacionamos la tabla de pagos con la de clientes, esta es la forma de conocer el pago que hace un cliente
GROUP BY customer.customer_id 
ORDER BY total_pagado DESC # organizamos los datos de la consulta con el comando order by ascendente
LIMIT 5; 


# Top 5 Películas más alquiladas, agrupar los datos con conteo y tomar las mejores 5

SELECT film.title, COUNT(rental.rental_id) AS total_alquileres # seleccionamos las colunas especificas que necesitamos, utilizando la funcion de agregacion COUNT que suma la cantidad registro de alquileres
FROM film 
JOIN inventory ON film.film_id = inventory.film_id # Permite relacionar la tabla de clientes con alquileres 
JOIN rental ON inventory.inventory_id = rental.inventory_id  # Permite relacionar la tabla de alquileres e inventarios, se espera que permita saber cual es la pelicula mas alquilada, por ende tomar una desicion a la hora que estar interesado en ver una pelicula
GROUP BY film.film_id, film.title # permite agrupar los registros de cada cliente para presentarlos en una fila con el titulo de la pelicula 
ORDER BY total_alquileres DESC # organiza la lista en forma descendente.
LIMIT 5; # reduce la tabla de tal forma que me muestra la cantidad que desee seleccionar para mi enforme (top 5)

	





 











