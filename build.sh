#!/bin/bash
set -e

# Pinned by version and digest, so a changed or compromised upstream scanner image can't run in our builds
TRIVY_IMAGE="aquasec/trivy:0.76.2@sha256:8f6bb947dbc528902e11f2f5be52f7b519f6a39d5d148f41166f2040499768fb"


run_trivy() {
    # Scans the Python packages in a Docker image for known vulnerabilities (CVEs) with Trivy.
    # Trivy skips unpinned packages in a requirements.txt (e.g. 'sqlalchemy>=2.0'), so instead it scans the dev image,
    # in which pip has resolved and installed requirements.txt and requirements_test.txt. Only Python packages
    # (--pkg-types library): the dev image itself doesn't ship, the library does.
    #
    # Runs two passes, both skipping vulnerabilities without a fixed version yet (nothing we can act on):
    #   1. Report: lists HIGH and CRITICAL vulnerabilities, never fails the build
    #   2. Gate: aborts the build if any CRITICAL vulnerability remains
    #
    # Accepted risks go in .trivyignore.yaml, each with a reason and an expiry date after which it blocks again:
    #   vulnerabilities:
    #     - id: CVE-2026-12345
    #       statement: Only affects the XYZ extension, which we don't use
    #       expired_at: 2027-03-01
    #
    # Usage: run_trivy <image>
    #
    # docker run flags:
    #   MSYS_NO_PATHCONV=1                  stops Git Bash on Windows from rewriting container paths into Windows paths. No effect on Linux
    #   -v /var/run/docker.sock             lets Trivy read the freshly built image from the host's Docker engine
    #   -v "$HOME/.cache/trivy"             keeps the vulnerability database between builds
    #   -v .trivyignore.yaml                mounts only the ignore file, not the repo
    local image=$1
    local mounts=(-v /var/run/docker.sock:/var/run/docker.sock -v "$HOME/.cache/trivy:/root/.cache/trivy")
    local args=(--scanners vuln --pkg-types library --ignore-unfixed --skip-version-check)
    if [[ -f .trivyignore.yaml ]]; then
        mounts+=(-v "$(pwd)/.trivyignore.yaml:/trivyignore.yaml:ro")
        args+=(--ignorefile /trivyignore.yaml)
    fi
    local trivy=(docker run --rm "${mounts[@]}" "$TRIVY_IMAGE" image "${args[@]}")

    echo "-----------------------------------------------------------------------------------------------------------"
    echo "Scanning dependencies for vulnerabilities"
    echo "-----------------------------------------------------------------------------------------------------------"
    MSYS_NO_PATHCONV=1 "${trivy[@]}" --severity HIGH,CRITICAL "$image"
    if ! MSYS_NO_PATHCONV=1 "${trivy[@]}" --severity CRITICAL --exit-code 1 --quiet --skip-db-update --skip-java-db-update \
      --format json --output /dev/null "$image"; then
        echo ""
        echo "ACTION REQUIRED: fix the CRITICAL vulnerabilities listed above by bumping the affected packages in"
        echo "requirements.txt or requirements_test.txt, or accept the risk in .trivyignore.yaml, then re-run: build"
        exit 1
    fi
}


echo ""
echo "-----------------------------------------------------------------------------------------------------------"
echo "Starting build for stellaspark_utils"
echo "-----------------------------------------------------------------------------------------------------------"

docker-compose build stellaspark_utils
run_trivy stellaspark-utils:latest

docker build -t stellaspark_build -f dev_tools/build/Dockerfile dev_tools/build
MSYS_NO_PATHCONV=1 docker run --rm -v "$(pwd)":/code stellaspark_build
