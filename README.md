# 📥 Customer Data Importer

> Aplicación JavaFX para importar clientes desde CSV a MySQL: vista previa, validación fila a fila, gestión de duplicados y exportación de los registros rechazados.

![Java](https://img.shields.io/badge/Java-21-ED8B00?style=flat-square&logo=openjdk&logoColor=white)
![JavaFX](https://img.shields.io/badge/JavaFX-21-3874B8?style=flat-square&logo=java&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-00758F?style=flat-square&logo=mysql&logoColor=white)
![Commons CSV](https://img.shields.io/badge/Commons_CSV-1.10-D22128?style=flat-square&logo=apache&logoColor=white)

## 🎯 El problema

En una importación masiva, una sola fila mal formada suele abortar toda la carga o, peor, se cuela sin que nadie lo note. Esta herramienta **revisa antes de escribir**: valida cada fila, detecta qué clientes ya existen y te deja decidir qué hacer con ellos.

## ✨ Funcionalidades

- 👀 **Vista previa** del CSV antes de tocar la base de datos.
- ✅ **Validación de 6 campos** por fila:
  - **DNI**: 8 dígitos + letra, con **comprobación de la letra de control**
  - **Apellidos**: obligatorio, máx. 100 caracteres
  - **Código postal**: 5 dígitos (opcional)
  - **Nombre** (80), **email** (254, formato válido) y **ciudad** (100): opcionales
- 🔁 **Duplicados**: detecta DNI repetidos dentro del CSV y clientes ya existentes en la BD. Para cada uno eliges **Conservar** o **Actualizar**.
- ⛔ **Filas rechazadas** con el motivo del error; el resto se procesa igualmente.
- 📤 **Exportar rechazados** a un nuevo CSV para corregirlos y reimportarlos.
- 📝 **Registro de errores** en `logs/no_insertados.log` con fecha, archivo, línea, motivo y fila original.
- 🔄 **Transacciones** con commit/rollback.
- 📎 Acepta el formato antiguo (`dni;apellidos;cp`) y el nuevo (`dni;apellidos;cp;nombre;email;ciudad`).

## 🔄 Flujo

```mermaid
flowchart TD
    A["Abrir CSV"] --> B["Leer y validar cada fila"]
    B --> C{"¿Válida?"}
    C -- No --> R["Rechazada<br/>(motivo + línea)"]
    C -- Sí --> D{"¿DNI ya en MySQL?"}
    D -- No --> N["Nuevo"]
    D -- Sí --> E["Ya existe → Conservar / Actualizar"]
    N --> F["Importar clientes"]
    E --> F
    F --> G[("MySQL · clientes")]
    R --> H["logs/no_insertados.log"]
    R --> I["Exportar rechazados (CSV)"]
```

## 📄 Formato del CSV

Separador `;`, codificación UTF-8. Ejemplo en [`ejemplos/clientes.csv`](ejemplos/clientes.csv):

```csv
dni;apellidos;cp
00000000T;García Pérez;08001
00000001R;Santos Vega;
00000002W;"Martín; López";28001
00000000T;García Pérez;08001
00000003A;;28002
```

## ⚙️ Puesta en marcha

**Requisitos:** JDK 21, Maven y MySQL.

```bash
git clone https://github.com/celguanche/CustomerDataImporter.git
cd CustomerDataImporter

# 1. Crear la base de datos y la tabla
mysql -u root -p < db/schema.sql

# 2. Configurar la conexión
export IMPORT_DB_USER="tu_usuario"
export IMPORT_DB_PASSWORD="tu_contraseña"
# Opcional (por defecto: jdbc:mysql://localhost:3306/customer_importer)
export IMPORT_DB_URL="jdbc:mysql://localhost:3306/customer_importer"

# 3. Ejecutar
mvn javafx:run
```

## 📁 Estructura

```
src/main/java/dataimporter/
├── ImporterApp.java        # Interfaz JavaFX
├── CsvService.java         # Lectura, validación, exportación y log
├── Customer.java           # Modelo + reglas de validación
├── CustomerRepository.java # Acceso a MySQL (JDBC)
└── ImportRow.java          # Estado de cada fila
```

## 🛣️ Próximos pasos

- [ ] Tests unitarios de validación (DNI, CP, email)
- [ ] Inserciones por lotes (`addBatch`) para ficheros muy grandes
- [ ] Soporte de otros separadores y codificaciones
- [ ] Barra de progreso en importaciones largas

## 👤 Autor

**Luis Ernesto Guanche** · [LinkedIn](https://www.linkedin.com/in/celguanche) · [celguanche@gmail.com](mailto:celguanche@gmail.com)
