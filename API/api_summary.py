"""Read the two saved responses from the API lab."""
import json
from pathlib import Path

API_DIR = Path(__file__).resolve().parent


def main():
    profile = json.loads((API_DIR / "github_profile.json").read_text(encoding="utf-8"))
    posts = json.loads((API_DIR / "sample_posts.json").read_text(encoding="utf-8"))
    if not isinstance(posts, list):
        raise ValueError("Expected a JSON array of posts")
    summary = {
        "name": profile["name"],
        "repos": profile["public_repos"],
        "followers": profile["followers"],
        "joined": profile["created_at"],
    }
    print(json.dumps(summary, indent=2, ensure_ascii=False))
    print(f"Public posts: {len(posts)}")


if __name__ == "__main__":
    try:
        main()
    except (OSError, ValueError, KeyError, TypeError) as error:
        raise SystemExit(f"Check the saved API responses: {error}") from error
