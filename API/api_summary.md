# API interaction summary

A REST API exposes resources over HTTP using predictable URLs and standard request methods. A client sends a request and receives a response, often as JSON, so programs can exchange structured data without sharing implementation details.

## Responses captured

- JSONPlaceholder posts: HTTP 200; 100 records saved in `sample_posts.json` and the count is recorded in `sample_posts_count.txt`.
- GitHub profile: not yet fetched. The exact GitHub username is required to request `/users/{username}`; no profile identity has been guessed. Run `python API/fetch_api_data.py <github-username>` after supplying it.

HTTP 200 means the request succeeded. HTTP 404 means the requested resource was not found at that URL.

## jq filter

`{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}` creates an object with four named output keys. Each value after the colon selects a field from the GitHub profile JSON: display name, public repository count, follower count, and account creation timestamp.

## Reproduce

```bash
curl https://api.github.com/users/<username> > API/github_profile.json
jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}' API/github_profile.json
curl https://jsonplaceholder.typicode.com/posts > API/sample_posts.json
jq length API/sample_posts.json
```
