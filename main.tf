resource "vercel_project" "frontend" {
  name      = var.project_name
  framework = "vite"

  install_command  = "npm ci"
  build_command    = "npm run build"
  output_directory = "dist"

  git_repository = var.github_repo != null && var.github_repo != "" ? {
    type              = "github"
    repo              = var.github_repo
    production_branch = var.production_branch
  } : null
}

resource "vercel_project_environment_variable" "visits_api_url" {
  project_id = vercel_project.frontend.id
  key        = "VITE_VISITS_API_URL"
  value      = var.visits_api_url
  target     = ["production", "preview", "development"]
}

resource "vercel_project_environment_variable" "api_url" {
  count = var.api_url != "" ? 1 : 0

  project_id = vercel_project.frontend.id
  key        = "VITE_API_URL"
  value      = var.api_url
  target     = ["production", "preview", "development"]
}

resource "vercel_project_domain" "custom" {
  for_each = { for d in var.custom_domains : d.domain => d }

  project_id           = vercel_project.frontend.id
  domain               = each.value.domain
  redirect             = each.value.redirect
  redirect_status_code = each.value.redirect_status_code
  git_branch           = each.value.git_branch
}
