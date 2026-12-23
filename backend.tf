terraform {
  backend "gcs" {
    bucket = "project-ba222518-5f24-4ee7-94b"
    prefix = "terraform/state"
  }
}
