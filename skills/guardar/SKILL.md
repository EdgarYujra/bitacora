---
name: guardar
description: Guarda la sesión de hoy en la bitácora. Úsala cuando la persona escriba /bitacora:guardar o diga "guarda la sesión", "guardemos", "guardar y cerrar" o equivalentes. Resume solo el hilo de esta conversación (qué se hizo, qué se decidió, pendientes y por dónde retomar) en un archivo del área que corresponde, muestra un borrador y espera el sí antes de escribir.
---

# Guardar la sesión

Una sesión nueva no lee las conversaciones anteriores, y en la terminal se borran solas a los 30
días. Este resumen queda para siempre, y al abrir Claude ve las últimas sesiones por su tema. Por eso importan el título y la carpeta.

## 1. Encuentra la bitácora

Sube desde la carpeta actual hasta encontrar el archivo `.bitacora`. Esa es la raíz. Si no la
encuentras, dile a la persona que abra Claude desde su bitácora o que use `/bitacora:empezar`.

## 2. Elige el área

Por el tema de la conversación, no por costumbre. Las áreas están en el `CLAUDE.md` de la raíz. Si
el hilo tocó dos áreas, guárdalo en la principal y menciona la otra en "Lo que decidimos" o en
"Pendientes". Si no está claro, pregunta.

## 3. Escribe el borrador y muéstralo

Solo el hilo de esta conversación, sin inventar nada que no se haya dicho:

```markdown
# Sesión AAAA-MM-DD · <tema en pocas palabras>

> Para retomar: «seguimos con <tema>».

## Qué hicimos
<2 a 4 líneas>

## Lo que decidimos
- <decisión> (porque <motivo>)

## Archivos
- `<ruta relativa a la raíz de la bitácora; lo que está fuera de la bitácora, siempre absoluta>`

## Resultado
<si lo que salió fue un texto (un correo, una respuesta, un guion), su versión final aquí>

## Pendientes
- [ ] <tarea>

## Retomar aquí
<qué hacer primero la próxima vez y qué leer antes>
```

- El título lleva `·` entre la fecha y el tema. El aviso al abrir lee el tema de ahí.
- Fechas siempre absolutas: "mañana" se escribe como fecha.
- Quita las secciones vacías.
- Si lo que se hizo fue un texto que la persona se lleva (un correo, una explicación), guarda su
  versión final en "Resultado": una sesión nueva no lee la conversación (y en la terminal se borra a
  los 30 días), así que eso se perdería.

- Si en la sesión se guardó una regla nueva, en "Lo que decidimos" basta con "regla nueva en
  `<archivo>`": no la copies.

Muéstralo así: "Lo guardo en `<Área>/sesiones/AAAA-MM-DD.md`. ¿Va así o cambias algo?". Espera la
respuesta. Si corrige algo, muestra la parte cambiada antes de guardar, aunque diga "lo demás va".

## 4. Guarda

- Nombre: `AAAA-MM-DD.md`. Si ya existe, `AAAA-MM-DD-2.md` y así. Nunca sobrescribas.
- Después de guardar, dile en el chat la frase para retomar: «seguimos con <tema>». No la agregues
  al final del archivo: ya está arriba.

## 5. ¿Algo debe quedar para siempre?

Si en la conversación la persona corrigió algo que debería valer en todas las sesiones (una regla,
una preferencia, una decisión que dura), pregúntale si lo guardas en su memoria. Cada nota lleva qué
hacer, **Por qué** (con sus palabras, sin agregar motivos que no dijo) y **Cómo aplicarlo**, más una línea corta en `memoria/MEMORY.md`. La sesión
guarda el hilo; la memoria guarda lo que vale siempre.
