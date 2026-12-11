# Gastos de la familia

Web app para que dos personas carguen gastos, los marquen como compartidos (50/50) o como deuda completa, y vean quién le debe a quién. Hecha con GitHub Pages (la página) y Supabase (la base de datos y el login).

## Qué hace
- **Login** por mail y contraseña. Solo los dos primeros usuarios registrados pueden entrar.
- **Tipos de movimiento**: compartido (50/50), "el otro me debe todo" y pago para saldar deuda.
- **Monedas**: ARS, USD, EUR, BRL, UYU, CLP y GBP. El balance se muestra por moneda, sin conversión.
- **Cada uno carga a su nombre**: nadie puede cargar, editar ni borrar movimientos del otro (lo hace cumplir la base de datos).
- **Editar y borrar** los movimientos propios.
- **Búsqueda y filtros**: por palabra, rango de fechas, tipo, quién pagó y moneda, con orden por fecha, concepto o monto.
- **Duplicados**: marca "posible duplicado" (misma fecha, monto, moneda y concepto) y avisa al cargar o importar.
- **Importar desde Excel/CSV**: columnas `fecha`, `descripcion`, `monto`, `tipo`, `moneda` y `usuario` (las dos últimas opcionales). Solo se importan filas del usuario logueado o sin usuario. Hay un botón para bajar la plantilla.
- **Color a elección** (se guarda en cada navegador).

## Archivos
| Archivo | Para qué sirve |
|---|---|
| `index.html` | La app completa (se publica en GitHub Pages) |
| `schema.sql` | Crea la base desde cero. **Borra y recrea las tablas**: usarlo solo en una instalación nueva |
| `politicas.sql` | Solo actualiza permisos (cada uno edita lo suyo). No borra datos |
| `monedas.sql` | Solo agrega la columna de moneda. No borra datos |

## Instalación desde cero

### 1. Supabase
1. Crear un proyecto en https://supabase.com (plan gratis). Dejar tildado **Enable Data API**.
2. **SQL Editor**: pegar y ejecutar `schema.sql` completo.
3. **Authentication > Sign In / Providers > Email**: desactivar "Confirm email".
4. **Project Settings > API Keys**: copiar la **Publishable key** (`sb_publishable_...`) y la **Project URL**. Nunca usar la Secret key.
5. Pegarlas en `index.html`, en `SUPABASE_URL` y `SUPABASE_ANON_KEY`.

### 2. GitHub Pages
1. Crear un repo **público** y subir `index.html` (y los demás archivos como respaldo).
2. **Settings > Pages > Deploy from a branch > main / (root) > Save**.
3. La app queda en `https://TU-USUARIO.github.io/NOMBRE-REPO/` (tarda uno o dos minutos).

### 3. Usarla
1. Cada persona se registra con su mail, contraseña y nombre. Los dos primeros quedan como miembros.
2. Cuando estén los dos, desactivar **Allow new users to sign up** en Authentication.

## Actualizar una instalación existente
- Si ya tenías datos, **no uses `schema.sql`**. Ejecutá en el SQL Editor solo lo que falte: `politicas.sql` y/o `monedas.sql`.
- Después reemplazá `index.html` en GitHub y esperá a que Pages termine de publicar.

## Cómo se calcula el balance
- **Compartido**: el que no pagó debe la mitad.
- **El otro me debe todo**: el que no pagó debe el monto completo.
- **Pago para saldar**: lo que se entrega suma a favor de quien pagó y reduce la deuda.
- El balance incluye todos los movimientos, aunque haya filtros activos.
