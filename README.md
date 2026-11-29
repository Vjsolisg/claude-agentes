# claude-agentes

Aquí cargaré todos los agentes que vaya creando para poder usarlos en cualquier sesión.

## Agentes

| Agente | Para qué sirve | Herramientas |
|---|---|---|
| `lector` | Lee carpetas y PDF y devuelve datos exactos con la ruta de cada uno | Read, Grep, Glob |
| `verificador` | Comprueba datos solo en fuentes oficiales; si no hay, «NO CONFIRMADO» | WebSearch, WebFetch, Read |
| `auditor` | Revisión en frío: fallos graves, lo que sobra y veredicto LISTO / NO SALE TODAVÍA | Read, Grep, Glob |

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

## Nota sobre la memoria

Cada agente guarda lo aprendido en `~/.claude/agent-memory/<nombre>/`. En el Mac esa memoria se conserva; en cloud se pierde al cerrar cada sesión. Este repositorio es público: no guardes aquí datos privados.

## Añadir un agente nuevo

Crea `agents/<nombre>.md`, haz commit y push, y en el Mac ejecuta `git pull && ./instalar.sh`.
