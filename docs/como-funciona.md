# Cómo funciona

## Las tres capas

**1. La conversación.** Todo lo que hablas con Claude Code queda guardado en tu computadora, palabra
por palabra. En la terminal se borra sola a los 30 días (es el ajuste `cleanupPeriodDays`); las de la
app de escritorio se conservan. Mientras exista, puedes volver a ella desde la lista de sesiones de
la app, o con `claude --continue` o `claude --resume`. Pero una sesión nueva no la lee por su cuenta.

**2. Tus sesiones.** Con `/bitacora:guardar`, el hilo de la conversación queda en un resumen corto
dentro de su área: qué hicieron, qué decidieron, qué falta y por dónde retomar. No vence. Al abrir,
el aviso de bitácora le muestra a Claude las últimas seis con su tema, sin cargarlas, y cuando
escribes «seguimos con <tema>» lee solo esa.

**3. Tu memoria.** Es lo que vale en todas las sesiones:

- `CLAUDE.md` de la raíz: quién eres, cómo hablarte, tus reglas y tus áreas. Se carga siempre.
- `CLAUDE.md` de cada área: lo que solo importa ahí. Se carga cuando Claude trabaja con esa carpeta.
- `memoria/`: lo que Claude aprende de tus correcciones. Es la memoria que Claude Code ya trae
  (escribe notas solo y lleva un índice, `MEMORY.md`); bitácora solo la pone a la vista en tu
  carpeta con el ajuste `autoMemoryDirectory` y le pide que cada nota diga su porqué.

## Por qué cada corrección lleva su porqué

"Respuestas cortas" sirve para un caso. "Respuestas cortas, porque lee en el celular entre
reuniones" le sirve a Claude para decidir en casos que nunca le dijiste. Por eso cada nota tiene
tres partes: qué hacer, **Por qué** y **Cómo aplicarlo**.

## Qué se carga al abrir

- El `CLAUDE.md` de la raíz.
- Las primeras 200 líneas o 25 KB de `memoria/MEMORY.md`.
- El aviso con tus últimas sesiones (unas pocas líneas).

Las notas de memoria, los `CLAUDE.md` de las áreas y las sesiones se leen solo cuando hacen falta.
Por eso conviene que el índice y el `CLAUDE.md` de la raíz sean cortos.

Medido con `/context`: una bitácora recién creada carga entre 500 y 1.000 tokens de memoria al
abrir, más unos 500 de las descripciones de los comandos; una con meses de uso, unos 8.200 de memoria.

## Una regla

Abre Claude siempre desde tu carpeta Bitácora. Desde otra carpeta, Claude no la ve.
