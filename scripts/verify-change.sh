#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT_DIR"

if [ "${SKIP_LINT:-0}" = "1" ]; then
  echo "[verify] 1/3 skipping lint (SKIP_LINT=1)"
else
  echo "[verify] 1/3 running lint"
  npm run lint
fi

detect_changed_files() {
  if [ -n "${BASE_REF:-}" ] && git rev-parse --verify "$BASE_REF" >/dev/null 2>&1; then
    git diff --name-only "$BASE_REF"...HEAD
    return
  fi

  if [ -n "${GITHUB_BASE_REF:-}" ] && git rev-parse --verify "origin/${GITHUB_BASE_REF}" >/dev/null 2>&1; then
    git diff --name-only "origin/${GITHUB_BASE_REF}"...HEAD
    return
  fi

  if git rev-parse --verify HEAD~1 >/dev/null 2>&1; then
    git diff --name-only HEAD~1...HEAD
    return
  fi

  {
    git diff --name-only --cached || true
    git diff --name-only || true
    git ls-files --others --exclude-standard || true
  } | sort -u
}

echo "[verify] 2/3 checking change scope"
changed_files="$(detect_changed_files | sed '/^$/d' | sort -u)"

if [ -z "$changed_files" ]; then
  echo "[verify] no changed files found, skipping change-based checks"
  exit 0
fi

logic_changed=0
has_test_or_verification=0
logic_file_list=""

while IFS= read -r file; do
  case "$file" in
    miniprogram/node_modules/*|miniprogram/miniprogram_npm/*)
      continue
      ;;
  esac

  if [[ "$file" == miniprogram/* || "$file" == cloudfunctions/* ]] && [[ "$file" == *.js ]]; then
    logic_changed=1
    logic_file_list="${logic_file_list}\n- ${file}"
  fi

  case "$file" in
    *".test.js"|*".spec.js"|*".test.ts"|*".spec.ts"|*"/__tests__/"*|tests/*|*/tests/*|docs/verification/*.md|docs/verification/*/*.md)
      has_test_or_verification=1
      ;;
  esac
done <<< "$changed_files"

if [ "$logic_changed" -eq 1 ] && [ "$has_test_or_verification" -ne 1 ]; then
  echo "[verify] failed: logic files changed without test/verification evidence"
  printf "%b\n" "$logic_file_list"
  echo
  echo "Add at least one of the following in the same change:"
  echo "- test files (e.g. *.test.js, */__tests__/*, tests/*)"
  echo "- verification notes under docs/verification/*.md"
  exit 1
fi

echo "[verify] 3/3 passed"
