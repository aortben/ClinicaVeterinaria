# Clínica Veterinaria

Aplicación para gestionar una clínica veterinaria: clientes, mascotas, veterinarios, citas y tratamientos. Tiene una API REST con Spring Boot y un frontend con Angular.

Es un proyecto del ciclo de Desarrollo de Aplicaciones Web en el IES Alixar, desarrollado entre diciembre de 2025 y marzo de 2026.

| Citas | Tratamientos |
| --- | --- |
| ![Listado de citas](docs/citas.jpg) | ![Listado de tratamientos](docs/tratamientos.jpg) |

## Qué permite hacer

- Crear, consultar, editar y borrar clientes, mascotas, veterinarios, citas y tratamientos.
- Buscar en los listados, con paginación desde el servidor.
- Ver el coste de cada cita a partir de sus tratamientos.
- Subir la foto de cada mascota.
- Iniciar sesión con dos roles: el veterinario puede modificar los datos y el cliente solo consultarlos.

El registro de usuarios existe en la API, pero todavía no tiene pantalla en el frontend.

## Tecnologías

| Parte | Tecnologías |
| --- | --- |
| Backend | Java 21, Spring Boot 4, Spring Security, Spring Data JPA |
| Autenticación | JWT firmado con RSA y contraseñas con BCrypt |
| Frontend | Angular 21, Angular Material, TypeScript |
| Base de datos | MariaDB con Docker |

## Ejecutarlo en local

Necesitas Java 21, Maven, Node.js 22 y Docker.

```bash
# Base de datos
docker compose up -d

# API, en http://localhost:8081
mvn spring-boot:run
```

En otra terminal:

```bash
# Frontend, en http://localhost:3000
cd frontend
npm ci
npm start
```

Cuentas de ejemplo, ambas con la contraseña `1234`:

| Email | Rol |
| --- | --- |
| `vet@test.com` | Veterinario |
| `cliente@test.com` | Cliente |

## API

Todas las rutas necesitan un token, salvo las de autenticación y las fotos de las mascotas.

| Ruta | Uso |
| --- | --- |
| `/api/auth/iniciar-sesion`, `/api/auth/registro` | Obtener un token o crear una cuenta |
| `/api/clientes`, `/api/mascotas`, `/api/veterinarios`, `/api/citas`, `/api/tratamientos` | Gestión de cada entidad |
| `/api/dashboard` | Totales y últimas citas |

La colección [ClinicaVeterinaria_Postman.json](ClinicaVeterinaria_Postman.json) incluye peticiones listas para probar en Postman.

## Autor

[Álvaro Ortega Benítez](https://github.com/aortben)
