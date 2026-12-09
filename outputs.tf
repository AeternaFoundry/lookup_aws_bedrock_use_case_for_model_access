output "bedrock_use_case_for_model_access_lookup_form_data" {
  description = "Map of form_data values across all bedrock_use_case_for_model_access_lookup, keyed the same as var.bedrock_use_case_for_model_access_lookup except keys with no form_data are omitted"
  value       = { for k, v in data.aws_bedrock_use_case_for_model_access.bedrock_use_case_for_model_access_lookup : k => v.form_data if v.form_data != null && length(v.form_data) > 0 }
}

