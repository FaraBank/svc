#!/usr/bin/env bash
# Verifies that FAB_REPOS_RO_FG_PAT can read FaraBank/Workspace and resolves
# which Workspace ref to check out: BRANCH if it exists there, otherwise main.
# Writes "ref=<ref>" to $GITHUB_OUTPUT.
#
# Env:
#   FAB_REPOS_RO_FG_PAT  fine-grained PAT with contents read on FaraBank/Workspace
#   BRANCH               branch to look for in FaraBank/Workspace
set -eo pipefail

tmp_dir="${RUNNER_TEMP:-$(mktemp -d)}"
output="${GITHUB_OUTPUT:-/dev/stdout}"

token="$(printf '%s' "${FAB_REPOS_RO_FG_PAT}" | tr -d '[:space:]')"
if [ -z "${token}" ]; then
  echo "::error::Repository secret FAB_REPOS_RO_FG_PAT is missing. Create a fine-grained PAT with contents read on FaraBank/Workspace and store it as FAB_REPOS_RO_FG_PAT."
  exit 1
fi
if [ -z "${BRANCH}" ]; then
  echo "::error::BRANCH is not set."
  exit 1
fi

repo_code="$(curl -sS -o "${tmp_dir}/ws-repo.json" -w "%{http_code}" \
  -H "Authorization: Bearer ${token}" \
  -H "Accept: application/vnd.github+json" \
  -H "X-GitHub-Api-Version: 2022-11-28" \
  "https://api.github.com/repos/FaraBank/Workspace")"
echo "Workspace repo lookup: HTTP ${repo_code}"
if [ "${repo_code}" != "200" ]; then
  if [ -s "${tmp_dir}/ws-repo.json" ]; then
    cat "${tmp_dir}/ws-repo.json"
    echo
  fi
  echo "::error::FAB_REPOS_RO_FG_PAT cannot read FaraBank/Workspace (HTTP ${repo_code}). Store the PAT value, not its name. It needs contents read on that repository."
  exit 1
fi

branch_code="$(curl -sS -o /dev/null -w "%{http_code}" \
  -H "Authorization: Bearer ${token}" \
  -H "Accept: application/vnd.github+json" \
  -H "X-GitHub-Api-Version: 2022-11-28" \
  "https://api.github.com/repos/FaraBank/Workspace/git/ref/heads/${BRANCH}")"
echo "Workspace branch ${BRANCH}: HTTP ${branch_code}"
if [ "${branch_code}" = "200" ]; then
  ref="${BRANCH}"
elif [ "${branch_code}" = "404" ]; then
  ref=main
else
  echo "::error::Could not look up FaraBank/Workspace branch ${BRANCH} (HTTP ${branch_code})."
  exit 1
fi

echo "ref=${ref}" >> "${output}"
echo "Workspace ref: ${ref}"
