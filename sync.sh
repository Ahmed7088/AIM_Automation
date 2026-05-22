#!/bin/bash

# Push to GitHub
if ! git push github main; then
  echo "Failed to push to GitHub"
  exit 1
fi

# Push to GitLab
if ! git push gitlab main; then
  echo "Failed to push to GitLab"
  exit 1
fi

echo "Successfully synced to both repositories"
