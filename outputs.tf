output "project_id" {
  description = "ID del proyecto creado en Vercel."
  value       = vercel_project.frontend.id
}

output "project_name" {
  description = "Nombre del proyecto en Vercel."
  value       = vercel_project.frontend.name
}

output "default_url" {
  description = "URL por defecto asignada por Vercel."
  value       = "https://${vercel_project.frontend.name}.vercel.app"
}

output "custom_domains" {
  description = "Dominios personalizados asociados al proyecto en Vercel."
  value       = [for d in vercel_project_domain.custom : d.domain]
}

output "preview_domain" {
  description = "Dominio personalizado del ambiente Green/preview."
  value       = length(vercel_project_domain.preview) > 0 ? vercel_project_domain.preview[0].domain : null
}
