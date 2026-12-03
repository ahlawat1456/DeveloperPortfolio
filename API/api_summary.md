# REST API & jq Summary

## What is a REST API?
A REST (Representational State Transfer) API is an interface that lets client applications communicate with a web server over HTTP using standard methods like `GET`, `POST`, `PUT`, and `DELETE`. Clients send requests to specific resource URLs (endpoints), and the server responds with structured data—typically in JSON format—along with an HTTP status code describing the outcome.

## HTTP Status Codes Observed
- **200 OK:** The request succeeded and the server returned the requested JSON resource in the response body (observed when querying my GitHub profile and the JSONPlaceholder `/posts` endpoint).
- **404 Not Found:** The server could not locate any resource at the requested endpoint URL (observed when requesting a nonexistent GitHub username or invalid path).

## The `jq` Filter Used
Filter used:

    cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'

What each part does:
- `{ ... }`: Constructs a new, filtered JSON object containing only the fields we specify.
- `name:.name`: Creates the output key `"name"` and maps it to the `.name` field from the JSON response.
- `repos:.public_repos`: Extracts the `.public_repos` count and renames the output key to `"repos"`.
- `followers:.followers`: Extracts the `.followers` count under the output key `"followers"`.
- `joined:.created_at`: Extracts the account creation date `.created_at` and renames the output key to `"joined"`.
