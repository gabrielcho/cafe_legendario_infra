# Guía de Colaboración — Trunk-Based Development (`cafe_legendario_infra`)

Este documento define la estrategia de control de versiones para personas y agentes de IA que colaboren en **Café Legendario — Infraestructura (Terraform)**.

## 1. Estrategia: Trunk-Based Development (TBD)

- **Rama principal (`main`)**: es la única rama de larga duración y debe mantenerse siempre válida (`terraform fmt -check` y `terraform validate` en verde).
- **Commits pequeños y frecuentes**: cada cambio debe ser atómico, enfocado en una sola responsabilidad y verificable de forma independiente.
- **Ramas efímeras opcionales**: si un cambio de infraestructura requiere revisión, usa una rama corta (`feat/...`, `fix/...`, `docs/...`) con vida máxima de 24 horas e intégrala a `main` mediante squash o rebase limpio.
- **Prohibido**: ramas paralelas de larga vida (`develop`, `staging`) o subir archivos de estado (`*.tfstate`) y secretos (`*.tfvars`).

## 2. Estructura de Commits (Conventional Commits)

```text
<tipo>(<alcance opcional>): <descripción breve en imperativo>
```

| Tipo | Uso |
| :--- | :--- |
| `feat` | Nuevos recursos o módulos Terraform |
| `fix` | Correcciones en recursos, variables u outputs |
| `docs` | Documentación (`README.md`, `COLLABORATORS.md`, `terraform.tfvars.example`) |
| `refactor` | Reorganización de archivos `.tf` sin cambios de infraestructura |
| `chore` | Actualización de versiones de providers o `.gitignore` |

### Reglas de autoría y formato

- **Sin co-authoring**: no agregues trailers `Co-authored-by:` ni atribución automática de agentes; los commits deben quedar únicamente con el usuario de Git del desarrollador (`git config user.name` / `user.email`).
- Primera línea en imperativo, sin punto final y en ≤ 72 caracteres.

## 3. Verificación obligatoria antes de commitear

```bash
terraform fmt -check -recursive
terraform validate
```
