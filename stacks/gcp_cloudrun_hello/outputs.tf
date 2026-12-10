output "url" {
  description = "Service URL."
  value       = google_cloud_run_v2_service.hello.uri
}

# Cloud Run Developer cannot open the service to everyone, so the call carries an identity token.
output "curl" {
  description = "Command to test the service as a caller with Cloud Run Invoker."
  value       = "curl -H \"Authorization: Bearer $(gcloud auth print-identity-token)\" ${google_cloud_run_v2_service.hello.uri}"
}
