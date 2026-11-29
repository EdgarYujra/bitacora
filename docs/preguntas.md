# Preguntas

**¿Necesito alguna otra app?**
No. Son archivos de texto en una carpeta. Si ya tienes notas en otra app, como Obsidian o Notion,
`/bitacora:empezar` las lee y te propone qué sumar, sin moverlas.

**¿Cuántos tokens gasta?**
Poco. Medido con `/context` el 22-nov-2026 en cuatro bitácoras de prueba: una recién creada carga
entre 500 y 1.000 tokens de memoria al abrir (el `CLAUDE.md` y el índice), más unos 500 de las
descripciones de los cuatro comandos. La de su autor, con meses de uso y más de mil notas, carga
unos 8.200 de memoria. Con una ventana de un millón de tokens, todo eso es menos del 1 %. Lo demás se lee
solo cuando hace falta, y `/bitacora:buscar` busca por texto, sin cargar toda la bitácora.

**¿Claude no tenía memoria ya?**
Sí. Claude Code trae `CLAUDE.md` y una memoria que escribe solo. bitácora usa las dos y les suma un
método: tus reglas por escrito, cada corrección con su porqué y un resumen al cerrar cada sesión.

**¿Qué pasa con mis conversaciones?**
En la terminal, Claude Code las borra a los 30 días; las de la app de escritorio se conservan. En
los dos casos, una sesión nueva no las lee. Lo que guardaste con `/bitacora:guardar` y tu memoria no
se borran.

**¿Funciona en la app de escritorio de Claude?**
Sí. Probado el 29-nov-2026 en la pestaña Code, en macOS, de punta a punta: se instaló desde
**Plugins › Agregar › Agregar marketplace › Agregar desde un repositorio**, corrió la entrevista,
guardó una sesión con «guardar sesión» y la retomó en una sesión nueva con «seguimos con…». En la
app, abrir Claude desde tu carpeta es elegir el entorno de tu bitácora.

**¿Y en Cowork, ChatGPT o Gemini?**
bitácora es para Claude Code. Cowork no lee la carpeta `~/.claude` de tu computadora. ChatGPT y
Gemini tienen su propia memoria; las ideas sirven, pero los comandos no.

**¿Mis datos salen de mi computadora?**
Los archivos viven en tu computadora. Cuando Claude los lee, su contenido viaja al modelo como
cualquier cosa que le escribes. No pongas contraseñas ni datos que no le dirías a Claude.

**¿Puedo usarla en dos computadoras?**
La memoria de Claude Code, por defecto, no viaja entre computadoras. Como bitácora la deja en tu
carpeta, puedes sincronizar esa carpeta (con iCloud Drive, Dropbox o Syncthing) en el mismo lugar
de las dos máquinas.

**¿"/dream" o "Memory 2.0"?**
No son funciones oficiales de Claude Code. "Dreaming" existe en otro producto de Anthropic, Claude
Managed Agents.
