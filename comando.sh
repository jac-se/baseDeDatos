##Comando Dockets

#ver contendores en este equipo 
docker ps

#instalar el contenedor
docker-compose up -d

#docker run -it --rm postgres psql -h <host> -U <usuario> -d <base_de_datos>

#ingresar a la base de datos
docker exec -it ContDBpractMod3 psql -U Admin -d credenciales

#uso a la base de datos use database
\c credenciales
\dt

#ejecutar desde cmd o terminal
docker exec -i ContDBpractMod3 psql -U Admin -d credenciales < create.sql

##termial bash

#instalr libreria
pip install psycopg2

#correr Python nombre de la aplicacion  
python prueba.py
