#!/usr/bin/env bash
# Aviso al abrir de bitácora.
# Si abriste Claude dentro de una bitácora (una carpeta con el archivo .bitacora), le muestra a
# Claude tus últimas sesiones guardadas con su tema, sin cargarlas. Fuera de una bitácora no dice nada.

dir="$PWD"
raiz=""
while [ -n "$dir" ] && [ "$dir" != "/" ]; do
  if [ -f "$dir/.bitacora" ]; then raiz="$dir"; break; fi
  dir=$(dirname "$dir")
done
[ -z "$raiz" ] && exit 0

# ¿Hay otro CLAUDE.md en alguna carpeta de arriba? Claude Code lo cargaría junto con el de la bitácora.
arriba=""
d=$(dirname "$raiz")
while [ -n "$d" ] && [ "$d" != "/" ]; do
  [ -f "$d/CLAUDE.md" ] && arriba="$arriba $d/CLAUDE.md"
  d=$(dirname "$d")
done
avisa_arriba() {
  [ -n "$arriba" ] && echo "[bitácora] Ojo: además del CLAUDE.md de la bitácora, se está cargando:$arriba. Si repite o contradice reglas de la bitácora, avísale a la persona una sola vez y no lo edites."
}

recientes=$(ls -t "$raiz"/*/sesiones/*.md 2>/dev/null | head -6)

if [ -z "$recientes" ]; then
  echo "[bitácora] Estás en la bitácora de esta persona ($raiz). Todavía no tiene sesiones guardadas: es probable que la acabe de crear. Si viene a probarla, guíala: que pida algo pequeño de un área, luego /bitacora:guardar, que cierre y abra Claude otra vez aquí y escriba «seguimos con <tema>». Si no, cuando terminen algo que quiera retomar, recuérdale /bitacora:guardar."
  avisa_arriba
  exit 0
fi

echo "[bitácora] Últimas sesiones guardadas, de la más nueva a la más vieja. No están cargadas."
while IFS= read -r f; do
  titulo=$(head -1 "$f" | sed -E 's/^#+[[:space:]]*//')
  case "$titulo" in
    *" · "*) tema="${titulo#* · }" ;;
    *) tema="$titulo" ;;
  esac
  area=$(basename "$(dirname "$(dirname "$f")")")
  echo "- [$area] $tema → $f"
done <<< "$recientes"
echo "Si la persona escribe «seguimos con <tema>», lee SOLO el archivo de ese tema y retoma desde su sección «Retomar aquí». Si ninguno calza, pregúntale cuál. No leas los demás."
echo "Cuando terminen algo que quiera retomar después, recuérdale /bitacora:guardar."
avisa_arriba
exit 0
