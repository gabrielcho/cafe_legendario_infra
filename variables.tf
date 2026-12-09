variable "vercel_api_token" {
  description = "Token de API de Vercel (o usa la variable de entorno VERCEL_API_TOKEN)."
  type        = string
  sensitive   = true
  default     = null
}

variable "vercel_team_id" {
  description = "ID o slug del equipo en Vercel (opcional para cuentas personales)."
  type        = string
  default     = null
}

variable "project_name" {
  description = "Nombre del proyecto en Vercel."
  type        = string
  default     = "cafe-legendario"
}

variable "github_repo" {
  description = "Repositorio de GitHub en formato owner/repo (opcional si despliegas desde GitHub Actions)."
  type        = string
  default     = null
}

variable "production_branch" {
  description = "Rama de producción en GitHub (Trunk-Based Development)."
  type        = string
  default     = "main"
}

variable "visits_api_url" {
  description = "URL pública de Cafe_Legendario_Back (se inyecta como VITE_VISITS_API_URL)."
  type        = string
}

variable "api_url" {
  description = "URL pública opcional de la API principal (se inyecta como VITE_API_URL)."
  type        = string
  default     = ""
}

variable "custom_domains" {
  description = "Lista de dominios personalizados de producción para asociar al proyecto en Vercel (con redirección o rama opcional)."
  type = list(object({
    domain               = string
    redirect             = optional(string)
    redirect_status_code = optional(number)
    git_branch           = optional(string)
  }))
  default = []
}

variable "preview_domain" {
  description = "Dominio personalizado opcional para el ambiente Green/preview (ej. preview-cafe.lyce.co)."
  type        = string
  default     = null
}

variable "preview_environment_name" {
  description = "Nombre del Custom Environment en Vercel para el despliegue Green (no puede ser production/preview/development)."
  type        = string
  default     = "green"
}
