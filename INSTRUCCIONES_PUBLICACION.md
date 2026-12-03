# 📋 Instrucciones de Publicación - DemoBanco

## ✅ Paso 1: Crear Cuenta en GitHub (5 minutos)

**Link:** https://github.com/signup

1. Ingresa tu email
2. Crea una contraseña segura
3. Elige un nombre de usuario (ej: `trodad` o similar)
4. Completa la verificación
5. **Verifica tu email**

**Guarda estos datos:**
- Usuario: _________________
- Email: _________________

---

## ✅ Paso 2: Crear Repositorio en GitHub (3 minutos)

Una vez en tu cuenta de GitHub:

1. Haz clic en el **+** (arriba a la derecha)
2. Selecciona "New repository"
3. Rellena con:
   - **Repository name:** `DemoBanco`
   - **Description:** Sitio de demostración bancaria
   - **Public** (selecciona esta opción)
4. Haz clic en "Create repository"

**Copiarás la URL SSH de tu repositorio, que será algo como:**
```
git@github.com:TuUsuario/DemoBanco.git
```

---

## ✅ Paso 3: Configurar Git Localmente (2 minutos)

Abre PowerShell en la carpeta DemoBanco y ejecuta:

```powershell
# Cambiar el origen remoto
git remote add origin git@github.com:TuUsuario/DemoBanco.git

# Cambiar la rama a 'main'
git branch -M main

# Subir los archivos
git push -u origin main
```

**Si te pide clave SSH:** 
- En GitHub: Settings → SSH and GPG keys → New SSH key
- Genera una clave con: `ssh-keygen -t rsa -b 4096 -C "tu_email@example.com"`

---

## ✅ Paso 4: Desplegar en Vercel (2 minutos)

1. Ve a https://vercel.com/signup
2. Haz clic en "Continue with GitHub"
3. Autoriza Vercel para acceder a tu GitHub
4. Haz clic en "Add New..." → "Project"
5. Selecciona `DemoBanco`
6. Haz clic en "Deploy"

**Tu sitio estará en:** `demobanco.vercel.app` (o similar)

---

## ✅ Paso 5: Conectar tu Dominio GoDaddy (5 minutos)

### En Vercel:
1. Ve al proyecto → "Settings" → "Domains"
2. Haz clic en "Add Domain"
3. Escribe tu dominio de GoDaddy (ej: `midominio.com`)
4. Vercel mostrará los **nameservers** (anotat los)

### En GoDaddy:
1. Inicia sesión en GoDaddy
2. Ve a "Mi Productos" → tu dominio
3. Haz clic en "Administrar DNS" o "Nameservers"
4. Reemplaza los nameservers actuales con los de Vercel
5. Guarda los cambios

**Puede tardar 24-48 horas en propagarse (a veces es inmediato).**

---

## 📞 Resumen Rápido

| Paso | Acción | Tiempo |
|------|--------|--------|
| 1 | Crear cuenta GitHub | 5 min |
| 2 | Crear repositorio | 3 min |
| 3 | Git push local | 2 min |
| 4 | Vercel deploy | 2 min |
| 5 | Configurar dominio | 5 min |
| **TOTAL** | | **17 minutos** |

---

## ⚠️ Notas Importantes

- Tu sitio es **público** en GitHub (eso es normal para sitios estáticos)
- Los datos de las solicitudes se guardan en **localStorage** del navegador (no en servidor)
- Vercel ofrece **SSL gratis** (tu sitio será https://)
- El dominio puede tomar 24-48h en estar activo

---

## 🆘 Si Algo Falla

**Error: "Git: Permission denied"**
- Genera clave SSH en GitHub
- Usa `git remote set-url origin git@github.com:usuario/repo.git`

**Error: "Vercel: Deploy failed"**
- Revisa que `index.html` esté en la raíz
- Revisa el log de errores en Vercel

**Dominio no funciona después de 48h:**
- Verifica los nameservers en GoDaddy
- Espera a propagación de DNS global

---

**¿Preguntas?** Vuelve aquí y dime en qué paso tienes problemas. 🚀
