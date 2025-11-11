# Weather App (Flutter)

### Descripción
Aplicación Flutter que consume la API de OpenWeatherMap de forma segura usando un archivo `.env` para ocultar la API key.

### Características
- Consumo de API REST (GET)
- Manejo de errores y estados (cargando, error, vacío)
- Validación y sanitización de entradas
- Timeout y manejo de códigos HTTP
- No se expone la API key en el código

### Dependencias
- `http`
- `flutter_dotenv`

### Configuración
1. Crea un archivo `.env` en la raíz con tu API key:
