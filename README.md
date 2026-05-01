# 🚀 Instalador Automático de Gemini CLI para Windows

Este repositorio incluye un script de automatización (`autogemini.bat`) diseñado para configurar Node.js y el Gemini CLI en sistemas Windows de la manera más sencilla y robusta posible, solucionando automáticamente los problemas comunes de instalación.

## 📋 ¿Qué hace este script?

El instalador realiza las siguientes acciones de forma secuencial:
1.  **Elevación de Privilegios:** Solicita permisos de Administrador si no los tiene.
2.  **Seguridad de PowerShell:** Configura las políticas de ejecución para permitir scripts de npm.
3.  **Node.js LTS:** Instala la versión estable más reciente de Node.js a través de `winget`.
4.  **Google Antigravity:** Intenta la instalación de este paquete adicional.
5.  **Refresco de Entorno:** Actualiza las variables de entorno (PATH) en la sesión actual sin necesidad de reiniciar la terminal.
6.  **Gemini CLI:** Instala la última versión de `@google/gemini-cli` de forma global.

## ⚙️ Requisitos
- **Sistema Operativo:** Windows 10 (versión 1809 o superior) o Windows 11.
- **Winget:** El Administrador de Paquetes de Windows (viene preinstalado en versiones modernas).

## 🚀 Instrucciones de Uso

1.  Descarga el archivo `autogemini.bat`.
2.  Haz doble clic sobre el archivo.
3.  Si Windows solicita permisos de administrador, haz clic en **Sí**.
4.  Espera a que finalicen los 5 pasos de instalación.
5.  ¡Listo! Abre una nueva terminal y escribe `gemini --help`.

## 🛠️ Problemas Solucionados
Este script ha sido diseñado basándose en la documentación de `problemas.md` para mitigar fallos típicos:
- ✅ **PATH no reconocido:** Se fuerza la actualización de rutas durante la ejecución.
- ✅ **Scripts bloqueados:** Se ajusta la política `RemoteSigned` automáticamente.
- ✅ **Errores de permisos (EPERM):** La ejecución como administrador previene bloqueos de carpetas del sistema.
- ✅ **Logs ruidosos:** Se filtran advertencias innecesarias de dependencias opcionales.

---
*Generado automáticamente el 2026-05-01 22:37:09*
