# Café Legendario — Infraestructura Vercel (Terraform)

Infraestructura como código (IaC) con Terraform para aprovisionar y configurar el proyecto frontend **Cafe_Legendario** en Vercel usando el provider oficial `vercel/vercel`.

> **Nota:** `Cafe_Legendario_Back` no corre en Vercel (requiere disco persistente para `visits.json`); su URL pública se inyecta aquí mediante `visits_api_url` → `VITE_VISITS_API_URL`.

## Recursos gestionados

- `vercel_project.frontend`: proyecto Vite conectado al repositorio de GitHub (`main` como rama de producción).
- `vercel_project_environment_variable.visits_api_url`: inyecta `VITE_VISITS_API_URL` en `production`, `preview` y `development`.
- `vercel_project_environment_variable.api_url` (opcional): inyecta `VITE_API_URL` si se define `api_url`.
- `vercel_project_domain.custom` (opcional): asocia uno o más dominios personalizados (con redirección o rama opcional) mediante `custom_domains`.

## Uso

1. Exporta tu token de Vercel (o defínelo en `terraform.tfvars`):

```bash
export VERCEL_API_TOKEN="tu_token_de_vercel"
```

2. Crea tu archivo de variables locales:

```bash
cp terraform.tfvars.example terraform.tfvars
```

3. Inicializa, revisa el plan y aplica:

```bash
terraform init
terraform plan
terraform apply
```
