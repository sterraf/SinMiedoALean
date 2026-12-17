# Restricciones de acceso de Claude Code

JSON no admite comentarios, así que la documentación de la configuración
vive acá. Configuración aplicada el 2026-12-17.

## Qué puede tocar Claude

| Directorio | Lectura | Escritura |
|---|---|---|
| `/home/pedro/git/lean-test` (este proyecto) | sí | sí |
| `/tmp/claude-1000/-home-pedro-git-lean-test` (temporales de cada sesión) | sí | sí |
| `/home/pedro/.claude/projects/-home-pedro-git-lean-test/memory` (memoria) | sí | sí |
| `~/.elan` (toolchain de Lean, para `lake`/`lean`) | solo comandos de Bash | no |

Todo lo demás está bloqueado.

## Dónde está cada pieza

- **`.claude/settings.json`** (este repo):
  - `permissions.blockReadsOutsideWorkingDirectories` y
    `permissions.blockWritesOutsideWorkingDirectories`: las herramientas de
    archivos de Claude rechazan rutas fuera de los directorios de trabajo,
    en cualquier modo de permisos. Ninguna regla `allow` las anula.
  - `sandbox.enabled`: los comandos de Bash corren en un sandbox
    (bubblewrap), que les quita acceso al home. Sin esto, un `cat` podría
    leer fuera de los directorios permitidos.
  - `sandbox.failIfUnavailable`: si el sandbox no arranca, Claude Code no
    inicia (en vez de seguir sin sandbox).
- **`~/.claude/settings.json`** (usuario, vale para *todos* los proyectos):
  - `permissions.additionalDirectories`: agrega el temporal y la memoria
    como directorios de trabajo. Tiene que estar acá: en la configuración
    del repo no cuenta para los bloqueos.
  - `sandbox.filesystem.allowRead: ["~/.elan"]`: el sandbox puede leer el
    toolchain, sin escribirlo.

## Limitaciones

- **Instalar o cambiar toolchains no anda.** `elan` no puede escribir en
  `~/.elan`. Al cambiar `lean-toolchain`, instalá la versión nueva desde
  una terminal propia (o con `elan toolchain install ...`) antes de pedirle a
  Claude que compile.
- **Caché de Mathlib:** `lake exe cache get` escribe en `.lake` (permitido),
  pero puede usar `~/.cache/mathlib`, que queda bloqueado. Si falla,
  corrélo desde una terminal propia.
- **Sin acceso a otros proyectos ni al resto del home** (claves SSH,
  credenciales, etc.). Por ejemplo, `git push` puede fallar si necesita
  credenciales; hacelo desde tu terminal. Excepción: el sandbox de Claude
  Code deja leer por defecto la configuración de git (`~/.gitconfig`,
  `~/.config/git/*` y los archivos que incluyan), para que `git` funcione.
- **Otros proyectos:** los directorios de lean-test en
  `~/.claude/settings.json` cuentan como directorios de trabajo en cualquier
  proyecto. Si se empieza a usar Claude en otro repo, mover esa
  configuración o ajustarla.
- **Versión:** los bloqueos requieren Claude Code ≥ 2.1.257 (lectura) y
  ≥ 2.1.314 (escritura). En versiones anteriores se ignoran sin aviso.
- **El sandbox no es una frontera de seguridad** según la documentación de
  Claude Code; es una capa de contención, no una garantía.

## Cómo deshacerlo

Borrar `.claude/settings.json` y dejar `~/.claude/settings.json` en
`{"theme": "light"}`.
