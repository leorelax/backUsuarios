# ServeRest — Automatización de API de Usuarios

Suite de pruebas automatizadas para la API de Usuarios de [ServeRest](https://serverest.dev/) usando Karate DSL con Java y Maven.

---

## Stack

| Herramienta | Versión | Rol |
|---|---|---|
| Java | 11+ | Runtime |
| Maven | 3.6+ | Gestor de dependencias y ejecución |
| Karate DSL | 1.3.1 | Framework de pruebas API |
| JUnit 5 | 5.9.2 | Motor de ejecución |

---

## Estructura

```
src/test/
├── java/usuarios/
│   └── UsuariosRunner.java         # Runner principal — ejecuta todos los features
└── resources/
    ├── karate-config.js            # URL base y configuración global
    ├── helpers/
    │   ├── datos.feature           # Generador de datos dinámicos con timestamp
    │   └── schema-usuario.json     # Esquema JSON para validación de respuestas
    └── usuarios/
        ├── listar-usuarios.feature    # GET /usuarios
        ├── registrar-usuario.feature  # POST /usuarios
        ├── buscar-usuario.feature     # GET /usuarios/{id}
        ├── actualizar-usuario.feature # PUT /usuarios/{id}
        └── eliminar-usuario.feature   # DELETE /usuarios/{id}
```

---

## Cobertura de tests

| Endpoint | Escenario | Tipo |
|---|---|---|
| GET /usuarios | Listar todos los usuarios | Positivo |
| GET /usuarios | Filtrar por nombre | Positivo |
| GET /usuarios | Filtrar por administrador | Positivo |
| POST /usuarios | Registro exitoso | Positivo |
| POST /usuarios | Email duplicado | Negativo |
| POST /usuarios | Campo email faltante | Negativo |
| POST /usuarios | Email con formato inválido | Negativo |
| GET /usuarios/{id} | Buscar usuario existente | Positivo |
| GET /usuarios/{id} | ID inexistente | Negativo |
| PUT /usuarios/{id} | Actualizar exitoso | Positivo |
| PUT /usuarios/{id} | ID inexistente crea nuevo usuario | Positivo |
| PUT /usuarios/{id} | Email ya utilizado | Negativo |
| DELETE /usuarios/{id} | Eliminar usuario existente | Positivo |
| DELETE /usuarios/{id} | ID inexistente | Negativo |


---

## Inicio rápido

### Prerequisitos
- Java 11+
- Maven 3.6+

### Clonar y ejecutar

```bash
git clone https://github.com/TU_USUARIO/retoBackUsuarios.git
cd retoBackUsuarios
mvn test
```

### Ejecutar un feature específico

```bash
mvn test -Dkarate.options="classpath:usuarios/listar-usuarios.feature"
mvn test -Dkarate.options="classpath:usuarios/registrar-usuario.feature"
mvn test -Dkarate.options="classpath:usuarios/buscar-usuario.feature"
mvn test -Dkarate.options="classpath:usuarios/actualizar-usuario.feature"
mvn test -Dkarate.options="classpath:usuarios/eliminar-usuario.feature"
```

---

## Reporte

Karate genera automáticamente un reporte HTML tras cada ejecución:

```
target/karate-reports/karate-summary.html
```

Para abrirlo:

```bash
open target/karate-reports/karate-summary.html
```
