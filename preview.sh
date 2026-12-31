#!/bin/zsh
# Local preview: run ./preview.sh then open http://localhost:4000
export PATH=/opt/homebrew/opt/ruby@3.3/bin:$PATH
cd "$(dirname "$0")" && bundle exec jekyll serve --livereload --open-url
