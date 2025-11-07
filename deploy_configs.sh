#!/bin/zsh

set -euo pipefail

SCRIPT_DIR="${0:A:h}"
SOURCE_DIR="${SCRIPT_DIR}/config_files"
DEST_DIR="${HOME}"

if [[ ! -d "${SOURCE_DIR}" ]]; then
  echo "Source directory not found: ${SOURCE_DIR}" >&2
  exit 1
fi

# Collect files to deploy
files_to_deploy=()
while IFS= read -r -d '' source_file; do
  rel_path="${source_file#${SOURCE_DIR}/}"
  dest_path="${DEST_DIR}/${rel_path}"
  files_to_deploy+=("${dest_path}")
done < <(find "${SOURCE_DIR}" -type f -print0)

if [[ ${#files_to_deploy[@]} -eq 0 ]]; then
  echo "No files found in ${SOURCE_DIR}"
  exit 0
fi

# Show files that will be updated
echo "The following files will be updated:"
echo ""
for dest_path in "${files_to_deploy[@]}"; do
  rel_path="${dest_path#${DEST_DIR}/}"
  source_file="${SOURCE_DIR}/${rel_path}"
  if [[ -f "${dest_path}" ]]; then
    echo "  ${dest_path} (will be overwritten)"
  else
    echo "  ${dest_path} (new file)"
  fi
done
echo ""

# Ask for confirmation
read -q "REPLY?Proceed with deployment? (y/N): "
echo ""

if [[ ! ${REPLY} =~ ^[Yy]$ ]]; then
  echo "Deployment cancelled."
  exit 0
fi

# Deploy files
echo "Deploying config files from ${SOURCE_DIR} to ${DEST_DIR}"
echo ""

for dest_path in "${files_to_deploy[@]}"; do
  rel_path="${dest_path#${DEST_DIR}/}"
  source_file="${SOURCE_DIR}/${rel_path}"

  mkdir -p "$(dirname "${dest_path}")"
  cp -f "${source_file}" "${dest_path}"
  echo "Installed ${dest_path}"
done

echo ""
echo "Done."

