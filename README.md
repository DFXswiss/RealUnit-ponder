# RealUnit-ponder

Ponder for RealUnit Token

## CI

The workflows run on GitHub-hosted runners only, and every run of a pull request or a push stays under ten minutes,
waiting included (`timeout-minutes` on every job; make a slow job faster instead of raising it).

- `ci-dev.yml`: every pull request into `develop` runs Type check (`npm run typecheck`), Lint (`npm run lint`) and
  Docker build (the image is built, never pushed). A push to `develop` runs the checks and then publishes
  `dfxswiss/realunitshares-ponder:beta`.
- `ci-prd.yml`: a push to `main` runs the checks and then publishes `dfxswiss/realunitshares-ponder:latest`.
- `build-push-docker.yml`: builds the amd64 and arm64 images with a layer cache per platform and moves the tag; only
  the commit that is still the head of its branch moves it (checked before and again inside the serialized tag step).
  Called by the two workflows above or dispatched by hand (`beta`). Time limits: checks 3, build 3, head check 1, tag
  step 1 minute plus at most 1 minute of waiting for another tag step: 9 minutes per push run.

Pull requests get no secret: their jobs read none, their token is read-only, and nothing is published from a pull
request. Every external action is pinned to a full commit SHA.
