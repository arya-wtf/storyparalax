#!/bin/zsh
# new_site.sh <project-dir> <scroll-v|scroll|poster> <worker-name>     (scroll-v = vertical, scroll = horizontal)
#
# Lays out a new project the way both original builds were laid out:
#   site/            what gets deployed (img/, fonts/, vendor/ with GSAP + Lenis, _headers)
#   prompts/         one image brief per file + order.txt
#   assets/raw/      untouched renders
#   study/           notes and captures of a reference site
#   verify/          screenshots taken while checking
#   _example/        the finished site of this type, to READ and borrow mechanics from. Never deployed.
#   wrangler.jsonc   Cloudflare Workers static-assets config
# Refuses to touch a folder that already has a site in it.
set -u
P=${1:A}; kind=$2; name=$3; skill=${0:A:h:h}
[[ $kind == scroll || $kind == scroll-v || $kind == poster ]] || { echo "type must be scroll-v (vertical), scroll (horizontal) or poster"; exit 2 }
[[ -e $P/site/index.html ]] && { echo "$P already has a site; pick another folder"; exit 2 }
mkdir -p $P/site/img $P/site/fonts $P/site/vendor $P/prompts $P/assets/raw $P/logs $P/study $P/verify $P/_example
cp $skill/assets/vendor/gsap.min.js $skill/assets/vendor/lenis.min.js $P/site/vendor/
[[ $kind == poster ]] && cp $skill/assets/vendor/ScrollTrigger.min.js $P/site/vendor/
cp $skill/assets/_headers $P/site/_headers
ex=$kind; [[ $kind == scroll-v ]] && ex=scroll-vertical; cp $skill/assets/example-$ex/* $P/_example/
print -r -- "{
  \"name\": \"$name\",
  \"compatibility_date\": \"$(date +%Y-%m-%d)\",
  \"assets\": { \"directory\": \"./site\" },
  \"workers_dev\": true,
  \"preview_urls\": false
}" > $P/wrangler.jsonc
: > $P/prompts/order.txt
echo "ready: $P  (type $kind, worker $name)"
echo "next: write the story and the look, then the briefs in prompts/, then build into site/"
