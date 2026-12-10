output "job" {
  description = "Job name."
  value       = google_cloud_run_v2_job.hello.name
}

output "run" {
  description = "Command to run the job once and wait for it."
  value       = "gcloud run jobs execute ${google_cloud_run_v2_job.hello.name} --region ${var.region} --project ${google_cloud_run_v2_job.hello.project} --wait"
}
