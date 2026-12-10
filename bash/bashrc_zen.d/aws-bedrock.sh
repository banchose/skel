# Bail early if the command isn't available (only meaningful when sourced)
(return 0 2>/dev/null) || {
  printf >&2 '%s: must be sourced, not executed\n' "${BASH_SOURCE[0]}"
  exit 1
}
command -v aws >/dev/null 2>&1 || return 0

echo "Sourcing ${BASH_SOURCE[0]}"

echo "ENV: Setting CLAUDE_CODE_USE_BEDROCK=1"
export CLAUDE_CODE_USE_BEDROCK=1

aws_bedrock_test_ask_ok() {

  curl -X POST "https://bedrock-runtime.us-east-1.amazonaws.com/model/us.anthropic.claude-haiku-4-5-20251001-v1:0/converse" \
    -H "Content-Type: application/json" \
    -H "Authorization: Bearer $AWS_BEARER_TOKEN_BEDROCK" \
    -d '{
    "messages": [
        {
            "role": "user",
            "content": [{"text": "This is a test. Please resond with 'OK'"}]
        }
    ]
  }'
}

aws_bedrock_get_inference_model_ids() {

  aws bedrock list-inference-profiles --query "inferenceProfileSummaries[].inferenceProfileId" --output table --region us-east-1 --profile test

}
