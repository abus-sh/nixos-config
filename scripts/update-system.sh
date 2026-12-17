sudo nix-channel --update

pushd ~/.nixos

# Check if there are any uncommitted changes
if git diff --quiet HEAD; then
  GIT_CLEAN=1
fi

nix flake update

# Update VS Code extension overlay rev
REV=$(git ls-remote https://github.com/nix-community/nix-vscode-extensions | \
  grep -F "refs/heads/master" | cut -f 1)
if [ "${#REV}" -eq 40 ]; then
  echo \"$REV\" > ./modules/extension-rev.nix
else
  echo "ERROR: unable to update extension-rev.nix"
fi

# If git was clean before the updates, automatically commit the changes
if [ -z ${GIT_CLEAN+x} ]; then
  echo "[WARNING] Unrelated uncommited changes, skipping autocommit"
else
  git add .
  git commit -m "chore: apply updates"
fi

# Automatically apply updates if requested
read -p "Update this system? [Y/n] " -n 1 -r answer
echo
if [[ $answer != [Nn] ]]; then
  ./scripts/apply.py system
fi

popd
