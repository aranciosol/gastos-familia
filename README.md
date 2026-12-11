# Gastos de la familia

Web app simple para que dos personas carguen gastos, los marquen como compartidos (50/50) o como deuda completa, y vean el balance.

## Puesta en marcha

### 1. Supabase (base de datos)
1. Crear cuenta en https://supabase.com y un proyecto nuevo (plan gratis).
2. Ir a **SQL Editor**, pegar todo `schema.sql` y ejecutar.
3. Ir a **Authentication > Providers > Email** y desactivar "Confirm email" (así no hace falta confirmar por mail).
4. Ir a **Project Settings > API** y copiar `Project URL` y la clave `anon public`.
5. Pegarlas en `index.html` (`SUPABASE_URL` y `SUPABASE_ANON_KEY`). La clave anon es pública por diseño; la seguridad la dan las reglas RLS del SQL.

### 2. GitHub Pages (hosting)
1. Crear un repo en GitHub y subir `index.html`, `schema.sql` y este README.
2. **Settings > Pages > Deploy from a branch > main / (root)**.
3. La app queda en `https://TU-USUARIO.github.io/NOMBRE-REPO/`.

### 3. Usarla
1. Cada papá abre la web y se registra con su mail, contraseña y nombre. **Los dos primeros usuarios quedan como miembros**; nadie más puede ver ni cargar datos.
2. Cuando los dos estén registrados, en Supabase desactivá **Authentication > Sign In / Providers > "Allow new users to sign up"** para cerrar la puerta.

## Cómo se calcula el balance
- **Compartido**: el que no pagó debe la mitad.
- **El otro me debe todo**: el que no pagó debe el monto completo.
- **Pago**: registra plata entregada para saldar; resta de la deuda.
