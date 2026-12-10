output "url" {
  description = "Function URL."
  value       = google_cloudfunctions2_function.hello.service_config[0].uri
}

# The function is private, so the call carries an identity token.
output "curl" {
  description = "Command to test the function as a caller with Cloud Run Invoker."
  value       = "curl -H \"Authorization: Bearer $(gcloud auth print-identity-token)\" \"${google_cloudfunctions2_function.hello.service_config[0].uri}?name=SLD\""
}
