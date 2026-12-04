# Reading a REST API

A client sends an HTTP request to the URL of a resource. A REST API returns a representation of that resource, often JSON, together with a status code describing the result.

## Fetch and inspect

From the repository root, run the following commands in Bash. Each download replaces its saved response only after curl succeeds and jq recognizes the expected data.

```bash
curl -fsSL https://api.github.com/users/ayushkindo -o API/profile.tmp &&
  jq -e '.login == "ayushkindo"' API/profile.tmp > /dev/null &&
  mv API/profile.tmp API/github_profile.json

curl -fsSL https://jsonplaceholder.typicode.com/posts -o API/posts.tmp &&
  jq -e 'type == "array"' API/posts.tmp > /dev/null &&
  mv API/posts.tmp API/sample_posts.json

jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}' API/github_profile.json
jq length API/sample_posts.json
python3 API/api_summary.py
```

The braces construct an object. Each key before a colon names an output field. The expression after it reads a field from the input. For example, `repos:.public_repos` displays the public repository count under `repos`. The other three fields show the display name, follower count and account creation timestamp. On a JSON array, `length` counts its elements.

## Observations

| Request | Status | Observation |
| --- | ---: | --- |
| GET /posts on JSONPlaceholder | 200 | The request succeeded and returned 100 posts. |
| GET /posts/999999 on JSONPlaceholder | 404 | The requested post could not be found. |

To repeat the status checks, run `curl -sS -o /dev/null -w '%{http_code}\n' URL` with either endpoint. A GitHub rate-limit error is an error object. Retry the profile fetch after the limit resets before running the summary.
