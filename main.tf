resource "vercel_project" "frontend" {
  name      = var.project_name
  framework = "vite"

  install_command  = "npm ci"
  build_command    = "npm run build"
  output_directory = "dist"

  git_repository = {
    type              = "github"
    repo              = var.github_repo
    production_branch = var.production_branch
  }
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
  count = var.custom_domain != null && var.custom_domain != "" ? 1 : 0

  project_id = vercel_project.frontend.id
  domain     = var.custom_domain
}
