provider "google" {
  project = var.project_id
  region  = var.region
}

resource "google_storage_bucket" "raw_data" {
  name          = "${var.project_id}-raw-data-bucket"
  location      = var.region
  force_destroy = true
  uniform_bucket_level_access = true
}

resource "google_pubsub_topic" "events" {
  name = "dealer-events-topic"
}

resource "google_bigquery_dataset" "analytics" {
  dataset_id = "dealer_analytics"
  location   = var.region
}
