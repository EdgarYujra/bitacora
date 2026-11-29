<p align="center"><img src="assets/portada.png" alt="bitácora: un fichero dibujado en línea blanca con la ficha «Retomar aquí» arriba, pestañas de sesiones y de áreas, y el nombre en el frente del cajón" width="100%"></p>

<p align="center"><strong>Que Claude Code recuerde cómo trabajas: quién eres, lo que le corriges y dónde quedaron.<br>Un plugin en español, sin servidores.</strong></p>

<p align="center">
  <a href="#instalar">Instalar</a> ·
  <a href="#cómo-se-usa">Cómo se usa</a> ·
  <a href="#cómo-funciona">Cómo funciona</a> ·
  <a href="docs/preguntas.md">Preguntas</a>
</p>

<p align="center"><img src="assets/seguimos-con.gif" alt="En la terminal escribo «seguimos con propuesta» y Claude retoma la sesión del 22 de noviembre: qué quedó y qué falta" width="100%"></p>

---

Cada vez que abres Claude Code empieza casi de cero: no sabe dónde quedaron ayer, le repites cómo
te gusta trabajar y vuelve a cometer el error que ya le corregiste. Claude Code sí trae memoria,
pero casi nadie la usa con un método.

bitácora es ese método, en un plugin. Lo armas en cinco minutos con una entrevista y después
funciona solo.

## Lo que ganas

- **Retomas donde quedaste.** Escribes «seguimos con propuesta» y Claude lee el resumen de esa
  sesión: qué decidieron, qué falta y por dónde seguir. Sin explicarle nada de nuevo.
- **Claude aprende de tus correcciones.** Cuando le corriges algo que debe valer siempre, lo guarda
  con su porqué, y las próximas sesiones ya lo saben.
- **Todo a la vista, en una carpeta tuya.** Son archivos de texto que puedes abrir, leer y editar.
  Sin apps extra ni servidores.
- **Ordenado por áreas.** Trabajo, clientes, personal: cada área tiene su contexto y sus sesiones, y
  no se mezclan.
- **Gasta poco.** Al abrir, una bitácora nueva carga entre 500 y 1.000 tokens. Lo demás se lee
  solo cuando hace falta.

## Instalar

Necesitas [Claude Code](https://code.claude.com). Probado en macOS, en la app de escritorio y en la
terminal; en Linux debería funcionar igual y en Windows todavía no está probado.

**Desde la app de Claude** (pestaña Code), sin terminal:

1. En la barra lateral, entra a **Plugins**.
2. Elige **Agregar › Agregar marketplace › Agregar desde un repositorio**.
3. Escribe `EdgarYujra/bitacora` y elige **Sincronizar**.
4. Cuando aparezca bitácora, elige **Agregar a esta computadora**.

**Desde la terminal**, dentro de Claude Code, escribe estas dos líneas:

```
/plugin marketplace add EdgarYujra/bitacora
/plugin install bitacora@bitacora
```

Después arma tu bitácora:

```
/bitacora:empezar
```

Claude te hace unas cinco preguntas, una a la vez, te propone tus áreas y crea tu carpeta. Si ya
tienes un `CLAUDE.md` o notas sueltas, los lee y los suma sin borrar ni mover nada.

> En el camino Claude Code puede pedirte confirmación: al agregar el plugin, la primera vez que
> abras la carpeta y al crear el archivo de ajustes. Es para que tu memoria quede a la vista en tu
> carpeta: dile que sí.

## Cómo se usa

Un día normal tiene cuatro pasos:

1. **Abre Claude desde tu carpeta.** En la app, elige el entorno de tu bitácora; en la terminal,
   `cd ~/Bitacora` y después `claude`. Claude ve tus últimas
   sesiones con su tema, sin cargarlas.
2. **Trabaja como siempre.** Si le corriges algo que debe valer siempre, te pregunta si lo guarda.
3. **Al terminar, escribe `/bitacora:guardar`.** Te muestra el resumen antes de guardarlo.
4. **Otro día, escribe «seguimos con <tema>».** Claude retoma desde ahí.

| Comando | Para qué |
|---|---|
| `/bitacora:empezar` | La entrevista que arma tu bitácora. También ordena lo que ya tengas. |
| `/bitacora:guardar` | Guarda el resumen de la sesión en su área. |
| `/bitacora:buscar` | "¿Qué decidimos sobre…?" Busca en tus sesiones y tu memoria sin cargarlo todo. |
| `/bitacora:revisar` | Una vez al mes: ordena la memoria antes de que crezca de más. |

## Cómo funciona

Lo que hablas con Claude vive en tres capas, y cada una dura distinto:

| Capa | Qué guarda | Cuánto dura | ¿Se carga sola al abrir? |
|---|---|---|---|
| La conversación | todo lo dicho, palabra por palabra | en la terminal, 30 días; en la app queda guardada | No |
| Tus sesiones | el resumen de cada sesión | para siempre | Claude ve las últimas y lee la que pides |
| Tu memoria | quién eres, cómo hablarte y lo que aprendió de tus correcciones | para siempre | Sí |

bitácora pone las tres a la vista en una carpeta tuya:

```
Bitacora/
├── CLAUDE.md        quién eres, cómo hablarte y tus áreas
├── memoria/         lo que Claude aprende de ti, cada nota con su porqué
├── Trabajo/
│   ├── CLAUDE.md    lo que solo importa en esta área
│   └── sesiones/    un resumen por sesión
└── Personal/
    └── ...
```

Más detalle en [docs/como-funciona.md](docs/como-funciona.md).

## Lo que no es

- **No es un "segundo cerebro" para juntar notas.** Es para que Claude sepa cómo trabajas.
- **No necesita otras apps.** Son archivos de texto en tu computadora.
- **No promete "memoria infinita".** Claude Code carga al abrir hasta 200 líneas o 25 KB del
  índice de memoria; por eso cada línea es corta y `/bitacora:revisar` te avisa cuando crece.
- **"/dream" y "Memory 2.0" no son funciones de Claude Code,** aunque aparezcan en videos.

## Si algo no funciona

- **Claude no ve tu bitácora.** Revisa que abriste Claude desde tu carpeta (`cd ~/Bitacora`).
- **No aparece el aviso con tus sesiones.** Revisa que el plugin esté instalado con `/plugin`.
- **Quieres desinstalarlo.** `/plugin uninstall bitacora@bitacora`. Tu carpeta y tu memoria
  quedan donde están: son tuyas.

Más dudas en [docs/preguntas.md](docs/preguntas.md).

## De dónde sale

Lo armé a partir del sistema que uso todos los días con Claude Code desde abril de 2026, con más de
mil notas. Soy [Edgar Yujra](https://github.com/EdgarYujra), product designer: dirijo a la IA en
todo mi trabajo y cuento cómo lo hago.

Licencia MIT.
