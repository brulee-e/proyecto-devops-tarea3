# AgendaTurnos. Proyecto DevOps Tarea 3

Portal web de información y solicitud de horas médicas para una red de centros de atención ambulatoria. Es un sitio estático servido con Nginx en Docker, con un pipeline CI/CD en GitHub Actions.

El formulario es una simulación y no envía datos.

## Estructura

```
├── src/
│   ├── index.html # especialidades, horarios, formulario y estado
│   ├── styles.css
│   └── verificacion.html # ruta de verificación del servicio
├── .github/workflows/ci-cd.yml
├── evidencias/
├── Dockerfile
├── compose.yaml
├── .gitignore
└── README.md
```

## Requisitos

- Git
- Docker Desktop iniciado
- Puerto 8080 libre

## Ejecución local

```bash
git clone https://github.com/brulee-e/proyecto-devops-tarea3.git
cd proyecto-devops-tarea3
docker compose up -d --build
docker compose ps
```

- Página principal en http://localhost:8080
- Verificación en http://localhost:8080/verificacion.html

## Logs y métricas

```bash
docker logs agendaturnos-web
docker stats --no-stream agendaturnos-web
```

## Detener

```bash
docker compose down
```

## Pipeline

| Job | Qué hace | Cuándo corre |
|---|---|---|
| `build` | Revisa archivos, valida `compose.yaml` y construye la imagen | Pull request y push a `main` |
| `test` | Prueba contenido, `verificacion.html`, versión y respuesta 404 | Si `build` termina bien |
| `deploy` | Levanta el servicio con Compose, lo verifica, guarda evidencias y lo baja | Si `test` termina bien y es un push a `main` |

El deploy ocurre dentro del runner de GitHub. No se publica en ningún servidor externo.

## Seguridad

No hay credenciales ni datos personales en el repositorio. Los archivos `.env` están excluidos en `.gitignore`.
