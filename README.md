# claude-agentes

Aquí cargaré todos los agentes que vaya creando para poder usarlos en cualquier sesión.

## Agentes

| Agente | Para qué sirve | Herramientas |
|---|---|---|
| `lector` | Lee carpetas y PDF y devuelve datos exactos con la ruta de cada uno (solo lectura, usa el mapa privado del Mac) | Read, Grep, Glob |
| `verificador` | Comprueba datos solo en fuentes oficiales; si no hay, «NO CONFIRMADO» (solo lectura, usa `fuentes-fiables.md`) | WebSearch, WebFetch, Read, Glob |
| `auditor` | Revisión en frío: fallos graves, lo que sobra y veredicto LISTO / NO SALE TODAVÍA (solo lectura, usa `errores-repetidos.md`) | Read, Grep, Glob |

## Instalar en el Mac (una sola vez)

```bash
git clone https://github.com/Vjsolisg/claude-agentes.git ~/claude-agentes
cd ~/claude-agentes && ./instalar.sh
```

Para actualizar: `cd ~/claude-agentes && git pull`

## En Claude cloud

El script de arranque del entorno cloud copia `agents/*.md` a `~/.claude/agents/` al empezar cada sesión.

## Cómo llamarlos

Escribe `@` y elige `@agent-lector`, `@agent-verificador` o `@agent-auditor`, o pídelo con palabras («usa el verificador para…»).

## Registro de fuentes fiables

`fuentes-fiables.md` guarda las fuentes oficiales que han funcionado y las normas ya verificadas, con su fecha. El verificador lo lee, pero no lo modifica: propone las líneas nuevas en la sección «PARA GUARDAR EN fuentes-fiables.md» de su respuesta, y se añaden con un commit.

## Registro de errores repetidos

`errores-repetidos.md` guarda los tipos de error que se repiten, sin datos privados. El auditor lo lee, pero no lo modifica: propone las filas nuevas en la sección «PARA GUARDAR EN errores-repetidos.md» de su respuesta.

## Mapa de documentos (privado, solo en el Mac)

El lector usa `~/.claude/mapa-documentos.md`, que **solo existe en tu Mac** y nunca se sube a este repositorio: está en `.gitignore`. El lector propone las líneas nuevas en «PARA GUARDAR EN mapa-documentos.md», y las añades tú o me pides que lo haga en una sesión de Claude desktop.

## Nota sobre la memoria

Los agentes no usan la memoria automática (`memory`), porque en cloud no funcionaba. Lo que deben recordar está en los registros de arriba. Este repositorio es público: no guardes aquí datos privados.

## Añadir un agente nuevo

Crea `agents/<nombre>.md`, haz commit y push, y en el Mac ejecuta `git pull && ./instalar.sh`.
