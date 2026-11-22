---
name: revisar
description: Revisa la bitácora y propone arreglos. Úsala cuando la persona escriba /bitacora:revisar, diga que Claude "ya no se acuerda bien", que su memoria está desordenada, o una vez al mes. Mide el índice de memoria contra el tope que carga Claude Code, busca áreas que ya no usa, notas sin su porqué y sesiones sin "Retomar aquí". No cambia nada sin permiso.
---

# Revisar la bitácora

La memoria crece y se desordena. Esta revisión encuentra lo que conviene arreglar y lo arregla solo
con un sí.

## 1. Encuentra la raíz

Sube desde la carpeta actual hasta el archivo `.bitacora`. Si la persona tiene una memoria armada a
su manera (sin `.bitacora`), revisa la carpeta que te indique con los mismos criterios.

**Solo se cambia lo que está dentro de la bitácora.** Si ves algo afuera (un `CLAUDE.md` en una
carpeta de arriba, notas originales), menciónalo, pero nunca propongas editarlo.

## 2. Revisa

Usa tus herramientas propias (Grep, Glob, leer archivos) y comandos sueltos. Nada de `|`, `;` ni
bucles en la terminal: piden permiso y la persona no sabe qué aprobar. Para las líneas largas del
índice, busca con Grep el patrón `^.{200,}`; para el tamaño, `wc -lc memoria/MEMORY.md` solo.

1. **El índice de memoria** (`memoria/MEMORY.md`). Claude Code solo carga las primeras 200 líneas
   o 25 KB al abrir. Mide líneas y tamaño. Marca las líneas de más de unos 200 caracteres: el
   detalle va en el archivo de la nota y en el índice queda una línea corta.
2. **`CLAUDE.md` de la raíz.** Se carga en cada sesión. Si pasa de unas 60 líneas, propone qué
   llevar a la memoria o al `CLAUDE.md` de un área.
3. **Áreas.** Lista las carpetas `sesiones` con `find <raíz> -maxdepth 2 -type d -name sesiones`
   (la búsqueda de archivos no muestra carpetas vacías: no concluyas que algo falta sin esto). Las
   que no tienen sesiones en los últimos 60 días: propone archivarlas o juntarlas. Las que aparecen
   en `CLAUDE.md` pero no tienen carpeta, o al revés.
4. **Notas sin su porqué.** Las de `memoria/` que no dicen por qué ni cómo aplicarlo.
5. **Notas que se contradicen** o que repiten lo mismo.
6. **Sesiones** sin "Retomar aquí" o con un título sin `·` entre la fecha y el tema (el aviso al
   abrir no les encuentra el tema).

## 3. Muestra lo que encontraste

Una lista corta, de lo más importante a lo menos, con el arreglo que propones para cada punto.
Espera el sí.

## 4. Arregla con cuidado

- Antes de acortar una línea del índice, confirma que su detalle ya está en el archivo de la nota.
  Si no está, pásalo ahí primero.
- Antes de cambiar un archivo, cópialo en un paso aparte (`cp archivo.md archivo.md.antes-AAAA-MM-DD`,
  sin opciones), comprueba que la copia existe y recién después edita. Dile dónde quedó.
- No borres sesiones. Archivar es moverlas a `<Área>/sesiones/archivo/`.
- Al terminar, di qué cambió y cuánto bajó el índice.
