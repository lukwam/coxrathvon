resource "google_app_engine_application" "app" {
  project       = module.project.services["appengine.googleapis.com"].project
  location_id   = var.app_region
  database_type = "CLOUD_FIRESTORE"
}

data "google_app_engine_default_service_account" "default" {
  project = module.project.services["appengine.googleapis.com"].project
}
