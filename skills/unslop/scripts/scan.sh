#!/usr/bin/env bash
# unslop scanner: grep a codebase for common AI-slop UI tells.
# Usage: scan.sh [path]   (default: .)
set -uo pipefail

ROOT="${1:-.}"
INCLUDES=(--include='*.tsx' --include='*.jsx' --include='*.ts' --include='*.js'
          --include='*.vue' --include='*.svelte' --include='*.astro' --include='*.html'
          --include='*.css' --include='*.scss' --include='*.mdx' --include='*.swift' --include='*.kt' --include='*.dart')
EXCLUDES=(--exclude-dir=node_modules --exclude-dir=.next --exclude-dir=dist --exclude-dir=build
          --exclude-dir=.git --exclude-dir=.svelte-kit --exclude-dir=.nuxt --exclude-dir=out
          --exclude-dir=coverage --exclude-dir=Pods --exclude='*.min.*')

TOTAL=0

check() {
  local label="$1" pattern="$2" flags="${3:--E}"
  local hits
  hits=$(cd "$ROOT" && grep -rn $flags "${INCLUDES[@]}" "${EXCLUDES[@]}" -e "$pattern" . 2>/dev/null | sed 's|^\./||')
  local n=0
  [ -n "$hits" ] && n=$(printf '%s\n' "$hits" | wc -l | tr -d ' ')
  if [ "$n" -gt 0 ]; then
    TOTAL=$((TOTAL + n))
    printf '\n\033[1m%-44s %4s\033[0m\n' "$label" "$n"
    printf '%s\n' "$hits" | head -5 | cut -c1-160 | sed 's/^/   /'
    [ "$n" -gt 5 ] && printf '   … %d more\n' $((n - 5))
  fi
}

echo "unslop scan: $ROOT"

# Color
check "🔴 Purple/indigo/violet gradient" '(from|via|to)-(indigo|violet|purple|fuchsia)-[0-9]{3}|#(6366f1|8b5cf6|a855f7|7c3aed|4f46e5)'
check "🔴 Gradient text" 'bg-clip-text|background-clip:[[:space:]]*text|-webkit-background-clip:[[:space:]]*text'
check "🟡 Neon glow shadows" 'shadow-\[0_0_[0-9]+px|box-shadow:[^;]*0 0 [2-9][0-9]px'

# Surface & decoration
check "🔴 Blur blobs / orbs" 'blur-(2xl|3xl)|filter:[[:space:]]*blur\(([4-9][0-9]|[0-9]{3})px'
check "🔴 Glassmorphism" 'backdrop-blur|backdrop-filter'
check "🟡 rounded-2xl/3xl" 'rounded-(2xl|3xl)'
check "🟡 Big shadows" 'shadow-(xl|2xl)'
check "🟡 Grid/dot pattern bg + mask" 'mask-image|\[mask-image|bg-grid|bg-dot'
check "🟡 hover:scale" 'hover:scale-1[0-9]{2}|group-hover:scale'
check "🟡 Animated gradient / shimmer / beam" 'animate-(gradient|shimmer|beam|border|spotlight|aurora)|shimmer|border-beam'

# Icons & emoji
check "🔴 Emoji in markup" '🚀|✨|⚡|🎯|💡|🔥|🎉|💪|🙌|⭐|🌟|🔒|📈|💎'
check "🟡 Sparkles icon" 'Sparkles|sparkles' '-E'

# Copy
check "🔴 Buzzword copy" '\b(unlock|unleash|empower|elevate|seamless(ly)?|effortless(ly)?|supercharge|revolutioni[sz]e|next-gen(eration)?|cutting-edge|game[- ]chang|harness the|streamline|at your fingertips|like never before|to the next level|all-in-one)\b' '-Ei'
check "🔴 Fake social proof" '(trusted by|loved by|join) [0-9,.]+[kK+]*\+? |[0-9]+,?000\+ (users|teams|companies|developers|customers)' '-Ei'
check "🟡 Placeholder people/data" 'lorem ipsum|john doe|jane doe|acme (inc|corp)|pravatar|randomuser\.me|i\.pravatar' '-Ei'
check "🟡 Eyebrow labels (uppercase+tracking)" '(uppercase[^"]*tracking-(wide|wider|widest|\[)|tracking-(wide|wider|widest|\[)[^"]*uppercase)|class(Name)?="[^"]*\b(eyebrow|overline|kicker|pretitle|section-label)\b' '-E'
check "🟡 Default page title" 'Create Next App|Vite \+ React|Vite App|React App' '-E'

# Second-order slop ("tasteful AI" defaults)
check "🔴 Claude look (cream + terracotta)" '#(faf9f5|f0eee6|f5f4ed|f5f1e8|d97757|c15f3c|cc785c|da7756|bd5d3a)\b' '-Ei'
check "🟡 Overused AI fonts (ok as body face only)" '(Inter|Geist|Space Grotesk|DM Sans|Manrope|Plus Jakarta|Outfit|Poppins|Satoshi|Instrument Serif|Fraunces|Playfair Display|Bricolage Grotesque|JetBrains Mono|Space Mono)\b' '-E'
check "🟡 Neo-brutalist offset shadows" 'shadow-\[[0-9]+px_[0-9]+px_0(px)?_|box-shadow:[[:space:]]*-?[0-9]+px -?[0-9]+px 0(px)? (#000|black|rgb\(0)' '-E'
check "🟡 Default zinc/slate neutrals" '\b(bg|text|border)-(zinc|slate)-[0-9]{2,3}\b' '-E'

# Motion
check "🟡 Scroll fade-ins" 'whileInView|data-aos|animate-fade-(in|up)|fadeInUp|useInView' '-E'

echo
if [ "$TOTAL" -eq 0 ]; then
  echo "No code-level tells found. Still check the rendered app for composition tells (centering, card grids, hierarchy)."
else
  printf '\033[1mTotal hits: %d\033[0m. Review in context; not every hit is a problem.\n' "$TOTAL"
fi
