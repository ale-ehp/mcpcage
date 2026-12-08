# Base images mcpcage builds caged servers from, pinned by digest. mcpcage reads the FROM lines
# below at build time; keeping them in a Dockerfile lets Dependabot propose digest updates.
FROM node:22-bookworm-slim@sha256:4b150b48b4116e2a22f2c39cc27025fbf4f153e2078fd3b14d159fdb5c7279da AS install
FROM gcr.io/distroless/nodejs22-debian12:nonroot@sha256:13593b7570658e8477de39e2f4a1dd25db2f836d68a0ba771251572d23bb4f8e AS runtime
# PyPI servers (uvx). The resolve image runs `uv pip compile` (it needs an interpreter to query, which
# the distroless uv image cannot even look for); the uv image gives the install stage its uv binary,
# the same release; the install stage is the runtime's base as root, so the Python and the wheels
# are put together against the C library they run on; the runtime has no shell and runs as 65532.
FROM ghcr.io/astral-sh/uv:0.13.13-python3.13-trixie-slim@sha256:9e39bc6371dd6bbbff46f98f7228ad4aa0ba50a4082055908b4344f205c49e00 AS pypi-resolve
FROM ghcr.io/astral-sh/uv:0.13.13@sha256:b22461f453ec935bce4a4c3f81f6a0b108868936a28d19ba268187a561bb27af AS pypi-uv
FROM gcr.io/distroless/cc-debian13:latest@sha256:58e12be899275afaa05f1b03051ab19037ed7f252528e57a3a9ad7e220a62578 AS pypi-install
FROM gcr.io/distroless/cc-debian13:nonroot@sha256:08476c244888bfb425bae1ae4dd7c17f093e972aab8426883d97f3c6f280f7c1 AS pypi-runtime
