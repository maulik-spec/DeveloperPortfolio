#!/usr/bin/env python3
"""Fetch public profile data and sample posts for this portfolio."""
import json
import sys
from urllib.error import HTTPError, URLError
from urllib.request import Request, urlopen
from pathlib import Path

API_DIR = Path(__file__).resolve().parent

def fetch(url):
    request = Request(url, headers={"User-Agent": "DeveloperPortfolio/1.0"})
    with urlopen(request, timeout=20) as response:
        payload = response.read()
        return response.status, json.loads(payload)

def main():
    if len(sys.argv) != 2:
        raise SystemExit("Usage: python API/fetch_api_data.py <github-username>")
    username = sys.argv[1]
    try:
        status, profile = fetch(f"https://api.github.com/users/{username}")
        if status != 200:
            raise SystemExit(f"GitHub API returned HTTP {status}")
        (API_DIR / "github_profile.json").write_text(json.dumps(profile, indent=2) + "\n", encoding="utf-8")
        fields = {"name": profile.get("name"), "repos": profile.get("public_repos"), "followers": profile.get("followers"), "joined": profile.get("created_at")}
        print(json.dumps(fields, indent=2))
        post_status, posts = fetch("https://jsonplaceholder.typicode.com/posts")
        if post_status != 200:
            raise SystemExit(f"JSONPlaceholder returned HTTP {post_status}")
        (API_DIR / "sample_posts.json").write_text(json.dumps(posts, indent=2) + "\n", encoding="utf-8")
        print(f"Saved {len(posts)} sample posts (HTTP {post_status})")
    except (HTTPError, URLError, TimeoutError) as error:
        raise SystemExit(f"API request failed: {error}") from error

if __name__ == "__main__":
    main()
