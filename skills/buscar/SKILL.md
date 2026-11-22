---
name: buscar
description: Busca algo de antes en la bitácora (sesiones, memoria y CLAUDE.md). Úsala cuando la persona escriba /bitacora:buscar o pregunte "¿qué decidimos sobre…?", "¿te acuerdas de…?", "¿en qué sesión vimos…?" o "busca en mis notas". Busca por varias palabras a la vez, lee solo lo mejor y dice de qué archivo sale.
---

# Buscar en la bitácora

No hay índice ni servidor: tú entiendes la pregunta y el buscador de texto encuentra los archivos.
Así no se carga toda la bitácora y se gastan pocos tokens.

## 1. Encuentra la raíz

Sube desde la carpeta actual hasta el archivo `.bitacora`.

## 2. Abre la pregunta en varias palabras

Entre 5 y 8 variantes: las palabras exactas, sinónimos ("plata" y "dinero"), la palabra en inglés
si es un término técnico, nombres propios relacionados y fechas si habla de "la semana pasada"
(conviértelas a `AAAA-MM-`).

## 3. Busca de una sola pasada

Usa tu herramienta de búsqueda propia (Grep), que no le pide permiso a la persona: un solo patrón
con todas las variantes (`variante1|variante2|variante3`), sin distinguir mayúsculas, primero en modo
conteo sobre la raíz para ver qué archivos tienen más coincidencias. Después mira el contexto solo de
los 3 a 5 mejores y lee completo el que responde.

No uses comandos de terminal encadenados con `|`: piden permiso y la persona no sabe qué aprobar.

## 4. Responde

Lo que encontraste, en pocas líneas, con la ruta del archivo y la fecha. Si citas, cita literal. Si no hay nada, dilo: no
completes con lo que suena probable.
