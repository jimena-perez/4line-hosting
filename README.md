# 4line-hosting

Configuración para publicar [4LINE](https://github.com/JoanCordero/4line) en Render: la API y la web quedan en una sola dirección HTTPS.

- `Dockerfile`: descarga la rama `main` de 4LINE, compila la API y la web, y las sirve con nginx.
- `render.yaml`: define el servicio gratuito de Render.

La cadena de conexión (`ConnectionStrings__FourLineDb`) se escribe en Render como variable secreta. No va en este repositorio.

`FourLine__PermitirIdentidadesPrueba=true` permite jugar como Joan-Test y Jimena-Test sin iniciar sesión. Es solo para el Sprint 1, hasta que exista el login (HU-19).
