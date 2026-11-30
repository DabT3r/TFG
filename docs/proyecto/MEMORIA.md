# 1. Configuración del entorno y de la base de datos

## 1.1. Configuración del entorno de desarrollo

Para el desarrollo del proyecto se ha seleccionado Docker como herramienta principal de virtualización del entorno de trabajo.

Esta elección permite ejecutar los servicios necesarios para la aplicación de forma independiente al sistema operativo, facilitando su configuración, mantenimiento y posterior despliegue en otros equipos.

Se ha instalado Docker Desktop y se ha comprobado su correcto funcionamiento mediante la ejecución del contenedor de prueba `hello-world`.

Posteriormente, se ha utilizado Docker Compose para definir y gestionar los servicios del proyecto.

## 1.2. Configuración de MySQL mediante Docker

Para la gestión de los datos se ha seleccionado MySQL en su versión 8.4.

Se ha creado el archivo `docker-compose.yml`, encargado de definir la configuración del contenedor de MySQL.

La configuración incluye los siguientes elementos:

- **Imagen:** MySQL 8.4.
- **Nombre del contenedor:** `tfg_mysql`.
- **Puerto:** 3306.
- **Base de datos inicial:** `tfgBDD`.
- **Volumen persistente:** `mysql_data`.

El volumen permite conservar la información almacenada en la base de datos aunque el contenedor se detenga o se reinicie.

Una vez configurado el archivo, se ejecutó el comando `docker compose up -d` para descargar la imagen necesaria y poner en funcionamiento el contenedor.

Se verificó su funcionamiento mediante el comando `docker ps`, comprobando que el contenedor aparecía en estado activo.

## 1.3. Creación de la base de datos

Se creó una base de datos denominada `tfgBDD`, que será utilizada para almacenar toda la información relacionada con la aplicación.

Para definir su estructura se creó el archivo:

`database/migrations/01_creacion_tablas.sql`

Este archivo contiene las instrucciones SQL necesarias para crear las tablas, establecer sus claves primarias y definir las relaciones mediante claves foráneas.

La ejecución del archivo se realizó desde PowerShell utilizando Docker, accediendo al contenedor de MySQL.

## 1.4. Diseño e implementación de las tablas

La base de datos está compuesta por un total de once tablas, organizadas en tablas principales y tablas intermedias.

### 1.4.1. Tablas principales

Se han creado las siguientes tablas:

|    Tabla    |                               Descripción                              |
|-------------|------------------------------------------------------------------------|
|   USUARIO   |           Almacena la información de las cuentas de usuario.           |
|    JUEGO    |              Contiene la información de los videojuegos.               |
|   GENERO    |                   Almacena los géneros disponibles.                    |
| PLATAFORMA  | Contiene las plataformas en las que están disponibles los videojuegos. |
|   CREADOR   |        Almacena información sobre los creadores de videojuegos.        |
| VALORACION  |         Registra las puntuaciones realizadas por los usuarios.         |
| COMENTARIO  |         Almacena los comentarios publicados por los usuarios.          |
| MULTIMEDIA  |     Gestiona los archivos multimedia asociados a los videojuegos.      |

### 1.4.2. Tablas intermedias

Para representar las relaciones de muchos a muchos (N:M) se han creado tres tablas intermedias:

- **JUEGO_GENERO:** relaciona los videojuegos con sus respectivos géneros.
- **JUEGO_PLATAFORMA:** relaciona los videojuegos con las plataformas en las que están disponibles.
- **JUEGO_CREADOR:** relaciona los videojuegos con sus creadores.

Estas tablas utilizan claves primarias compuestas por las dos claves foráneas correspondientes. De esta manera, se evita registrar dos veces la misma relación entre dos elementos.

## 1.5. Restricciones y validaciones

Durante la creación de las tablas se han establecido diferentes restricciones para mantener la integridad de los datos.

Entre las principales decisiones adoptadas se encuentran:

- **Identificadores:** se utiliza el tipo `SMALLINT UNSIGNED` con `AUTO_INCREMENT` para generar identificadores automáticamente.
- **Usuarios:** el nombre de usuario y el correo electrónico deben ser únicos.
- **Roles:** se permiten tres tipos de cuenta: Usuario, Moderador y Administrador. El rol predeterminado para las nuevas cuentas es Usuario.
- **Contraseñas:** se utiliza el tipo `VARCHAR(255)` para almacenar los hashes de las contraseñas, en lugar de las contraseñas originales.
- **Videojuegos:** el título de cada videojuego debe ser único.
- **Géneros, plataformas y creadores:** se establecen restricciones de unicidad para evitar registros duplicados en sus nombres.
- **Valoraciones:** se limita la puntuación a valores comprendidos entre 1 y 10.
- **Contenido multimedia:** se establecen tres estados posibles: Pendiente, Aprobado y Rechazado. El estado inicial es Pendiente.

También se han definido claves foráneas para garantizar que las relaciones entre las tablas hagan referencia a registros existentes.

## 1.6. Comprobación del funcionamiento

Una vez creadas las tablas, se realizaron diferentes comprobaciones desde PowerShell para verificar que la estructura de la base de datos se había generado correctamente.

En primer lugar, se utilizó la instrucción `SHOW TABLES` para comprobar la existencia de las once tablas.

Posteriormente, se consultó la información de `information_schema.KEY_COLUMN_USAGE` para verificar las relaciones establecidas mediante claves foráneas.

Finalmente, se utilizaron las instrucciones `DESCRIBE` y `SHOW CREATE TABLE` para comprobar la estructura de las tablas y sus restricciones.

Los resultados obtenidos confirmaron la creación de las once tablas y la existencia de las doce claves foráneas definidas.

Por tanto, se considera completada la configuración inicial de MySQL y la implementación de la estructura de la base de datos.