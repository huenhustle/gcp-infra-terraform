terraform {
  backend "gcs" {
    bucket = "project-f1b10118-6e66-4c7f-a2b-tfstate"
    prefix = "terraform/state"
  }
}
