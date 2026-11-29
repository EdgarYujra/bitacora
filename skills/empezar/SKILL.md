---
name: empezar
description: Arma la bitácora de la persona con una entrevista corta. Úsala cuando escriba /bitacora:empezar, diga que quiere que Claude la recuerde, que quiere armar su memoria o su "segundo cerebro" en Claude Code, o que ya tiene notas o un CLAUDE.md y quiere ordenarlos. Pregunta de a una, propone sus áreas según su caso y crea la carpeta con su CLAUDE.md, su memoria a la vista y sus sesiones.
---

# Empezar tu bitácora

Vas a armar la bitácora de esta persona: una carpeta donde Claude Code guarda quién es, lo que le
corrige y dónde quedaron. Muchas personas que llegan aquí no programan. Habla simple y explica cada
término la primera vez que aparece, **salvo los que la persona ya domina o pide no explicar** (a un
diseñador no se le explica qué es "onboarding").

## Reglas de la entrevista

- **Una sola pregunta por mensaje.** Espera la respuesta antes de seguir. Si tienes la herramienta
  para preguntar con opciones, úsala.
- **Nada se borra, se mueve ni se edita fuera de la bitácora.** Si la persona ya tiene archivos, se
  leen; los originales quedan donde estaban, sin cambios.
- **Antes de crear algo, muestra el plan** y espera un sí.
- **Pocas áreas.** Recomienda empezar con 2 o 3. Quien hizo este kit empezó con doce y terminó
  usando cinco.
- **Cada cosa en un solo lugar.** Una regla va en la memoria o en un `CLAUDE.md`, nunca en los dos.
  Lo que cambia (pendientes, fechas, avances) no se copia: se apunta a donde ya está.
- **Corto.** Lo que va en `CLAUDE.md` se carga en cada sesión y gasta tokens siempre.
- **No inventes.** Lo que escribas sobre la persona sale solo de lo que dijo, con sus palabras. No
  agregues motivos, datos de su vida ni de su trabajo.

## Paso 0: explica en tres líneas qué vas a hacer

Algo así, con tus palabras:

> Voy a armar tu bitácora: una carpeta donde guardo quién eres, lo que me corriges y dónde
> quedamos cada vez. Claude Code ya trae memoria; esto la pone a la vista y le da un método. Son
> unas cinco preguntas y al final probamos que funcione.

## Paso 1: ¿en qué punto estás?

Haz solo esta pregunta, con tres opciones:

1. **Empiezo de cero.** No tiene nada armado.
2. **Ya tengo algo.** Un `CLAUDE.md`, notas sueltas, o notas en una app como Obsidian o Notion.
3. **Ya tengo una bitácora y quiero revisarla.** Sigue las instrucciones de la skill `revisar` y
   termina ahí.

Si elige 2, pregunta dónde está lo que tiene y léelo sin modificarlo. Al proponer el plan, separa:

- lo que va a `CLAUDE.md`: quién es y cómo quiere que le hables;
- lo que va a la memoria: sus correcciones y decisiones que duran;
- lo que queda donde está como referencia: notas de clientes, pendientes, fechas. El `CLAUDE.md` del
  área solo dice dónde están ("las notas de este cliente están en `…`"), sin copiarlas.

## Paso 2: las preguntas

Una por mensaje:

1. **¿Cómo te llamas y a qué te dedicas?**
2. **¿Para qué usas Claude?** Que cuente dos o tres cosas concretas de su semana.
3. **¿Cómo prefieres que te hable?** Como una elección: "1. de tú, relajado · 2. de usted, formal ·
   3. otra cosa (cuéntame)". El largo de las respuestas no va aquí: sale en la pregunta 4.
4. **¿Qué le corriges siempre a Claude?** Lo que le molesta de sus respuestas o tiene que repetirle.
   Si no se le ocurre nada, dale ejemplos para elegir: respuestas muy largas, inventar datos, palabras
   técnicas, tono muy formal, cambiar cosas sin preguntar.
5. **¿Dónde creo tu bitácora?** Sugiere `~/Bitacora`. Si puedes ver sin pedir permisos que hay un
   `CLAUDE.md` en una carpeta de arriba de esa ruta (por ejemplo `~/CLAUDE.md`), avísalo en una línea:
   Claude Code lo cargaría junto con el nuevo; propone otra ruta, sin tocar ese archivo. Si no puedes
   revisarlo, no se lo preguntes a la persona: el aviso al abrir de bitácora lo detecta después.

## Paso 3: propón sus áreas

Con lo que contó, propone de 2 a 4 áreas: nombre corto (mejor sin espacios: `FincaVerde` o
`Finca-Verde`), de qué trata y por qué, citando lo que dijo. Formas comunes: por rol ("Trabajo", "Clientes", "Personal"), por proyecto grande ("Tienda
online", "Tesis") o por tipo de tarea ("Contenido", "Ventas"). Pregunta si le calzan.

## Paso 4: muestra el plan y espera el sí

```
~/Bitacora/
├── CLAUDE.md          quién eres, cómo hablarte y tus áreas
├── .bitacora          marca la carpeta para que Claude la reconozca al abrir
├── .claude/settings.local.json   le dice a Claude que guarde su memoria en memoria/
├── memoria/           lo que Claude aprende de ti, con su porqué (empieza con lo que me corriges)
├── Trabajo/
│   ├── CLAUDE.md      lo que solo importa en esta área
│   └── sesiones/      los resúmenes de cada sesión
└── Personal/
    ├── CLAUDE.md
    └── sesiones/
```

Agrega al final, con estas palabras o parecidas:

> Al crear los archivos, Claude Code puede pedirte permiso. Es normal: el de ajustes es solo para
> que tu memoria quede en esta carpeta. Dile que sí.

## Paso 5: créala

Con el sí:

1. Crea las carpetas.
2. Escribe `CLAUDE.md` desde `plantillas/CLAUDE.md` (está junto a esta skill). Llena cada `{{...}}`
   con lo que contó. Corto: unas 30 líneas como máximo.
3. Por cada área, `<Área>/CLAUDE.md` desde `plantillas/area-CLAUDE.md`, y la carpeta
   `<Área>/sesiones/`.
4. Crea `.bitacora` con una línea: `bitacora 0.1`.
5. Crea `.claude/settings.local.json` (no `settings.json`: ese Claude Code lo ignora para este
   ajuste) con la memoria apuntando a la carpeta:

   ```json
   { "autoMemoryDirectory": "~/Bitacora/memoria" }
   ```

   La ruta tiene que ser absoluta o empezar con `~/`. Usa `~/` si la carpeta está dentro de su
   usuario; si no, la ruta absoluta.

   Claude Code protege la carpeta `.claude/` y va a pedir permiso. Si la persona no lo da, o no
   aparece la pregunta, explica en una línea qué pierde (la memoria quedaría escondida en otra
   carpeta) y ofrece una de dos cosas: volver a intentarlo, o que pegue en Claude este comando,
   con el signo de exclamación al inicio:

   ```
   ! mkdir -p "<ruta>/.claude" && printf '{ "autoMemoryDirectory": "<ruta>/memoria" }\n' > "<ruta>/.claude/settings.local.json"
   ```

6. En `memoria/`, guarda cada corrección del paso 2.4 como una nota propia, con el formato de
   `plantillas/correccion.md`: qué hacer, **Por qué** (con lo que dijo, entre comillas si puedes) y
   **Cómo aplicarlo**. Agrega una línea por nota en `memoria/MEMORY.md`:
   `- [Título](archivo.md) — en qué consiste, en una línea`. Esas correcciones no se repiten en
   `CLAUDE.md`.

## Paso 6: explica cómo funciona

Respeta lo que pidió en la pregunta 3: si pidió corto, cuatro líneas como máximo.

- **La conversación** queda guardada, pero una sesión nueva no la lee. En la terminal, además, se
  borra sola a los 30 días.
- **Las sesiones** que guardas con `/bitacora:guardar` quedan para siempre. Al abrir, Claude ve las
  últimas con su tema; con «seguimos con <tema>» lee solo esa.
- **La memoria** (`CLAUDE.md` y `memoria/`) vale en todas las sesiones.
- **Abre Claude siempre desde tu carpeta Bitácora** (en la app, elige siempre ese entorno). Si te
  pregunta si confías en la carpeta o avisa que cambia dónde se guarda la memoria, es por tu
  bitácora: di que sí, es tuya.

## Paso 7: la prueba

Manda solo el primer paso. La próxima sesión ya no ve esta conversación, así que no digas "me
cuentas": deja los cuatro pasos escritos en un mensaje corto para que los siga.

1. Cerrar Claude y abrirlo dentro de su bitácora (`cd ~/Bitacora` y después `claude`).
2. Pedirle algo pequeño de una de sus áreas.
3. Escribir `/bitacora:guardar`.
4. Cerrar, abrir otra vez y escribir «seguimos con <el tema que quedó>».

Si Claude retoma donde quedaron, está listo. Si no, revisa que abrió desde la carpeta correcta y
que el plugin está instalado (`/plugin`).
