# Shared checks for .githooks/pre-commit and .githooks/commit-msg (Job App Builder).
# Sourced by the hooks, not run on its own. Patterns are written so these files never match themselves.

# Secrets: private keys, GitHub tokens, AWS access keys, Anthropic/OpenAI-style API keys.
secret_re='-----BEGIN [A-Z ]*PRIVATE'' KEY-----|gh[pousr]_''[A-Za-z0-9]{36}|AKIA''[0-9A-Z]{16}|sk-''(ant-)?[A-Za-z0-9_-]{24,}'

# Home-folder paths that carry a username (C:\Users\<name>, /Users/<name>, /home/<name> with a real name). A placeholder in angle
# brackets (C:\Users\<you>) is allowed. Split with '' so this file does not match itself.
home_re='[A-Za-z]:[\\/]{1,2}User''s[\\/]{1,2}[^<\\/ "]|(^|[^A-Za-z0-9_.~])/(User''s|hom''e)/[^<\\/ "]'

find_python() {
  for c in python3 python py; do
    if command -v "$c" >/dev/null 2>&1 && "$c" -c 'import sys; sys.exit(sys.version_info[0] != 3)' >/dev/null 2>&1; then
      echo "$c"
      return 0
    fi
  done
  return 1
}

# Values in local.json that must never be committed: data_root (in both slash styles) and every entry in
# "blocked_terms" (your name, phone, profile handles, contact names, client names, req IDs ...).
# Read at commit time, so the values themselves are never written into a committed file.
py_terms='
import json, sys
try:
    data = json.load(open("local.json", encoding="utf-8"))
except Exception as e:
    sys.stderr.write(str(e))
    sys.exit(2)
out = set()
root = str(data.get("data_root", "")).strip()
if len(root) >= 4 and "<" not in root:
    out.add(root.replace("\\", "/"))
    out.add(root.replace("/", "\\"))
for v in data.get("blocked_terms", []):
    v = str(v).strip()
    if len(v) >= 3 and "<" not in v:
        out.add(v)
print("\n".join(sorted(out)))
'

# Text inside Office files (docx/pptx/xlsx are zip archives), so terms in them are found too.
py_office='
import io, sys, zipfile
try:
    z = zipfile.ZipFile(io.BytesIO(sys.stdin.buffer.read()))
except Exception:
    sys.exit(0)
for n in z.namelist():
    if n.endswith((".xml", ".rels")):
        sys.stdout.write(z.read(n).decode("utf-8", "ignore") + "\n")
'

PY=$(find_python || true)
local_terms=""
local_err=""
if [ ! -f local.json ]; then
  local_err="local.json is missing, so the guard cannot check for your personal terms. Create it from local.example.json (README, Setup)."
elif [ -z "$PY" ]; then
  local_err="Python 3 was not found, so the guard cannot read local.json. Install Python 3."
elif ! local_terms=$("$PY" -c "$py_terms" 2>&1); then
  local_err="local.json is not valid JSON (${local_terms}). Fix it, then commit again."
  local_terms=""
fi
local_terms=${local_terms//$'\r'/}

# Write the terms to one pattern file so each scanned file costs a single grep, not one per term
# (process start-up is slow on Windows, and a per-term loop made a 40-file commit take minutes).
terms_file=""
if [ -n "$local_terms" ]; then
  terms_file=$(mktemp) && printf '%s\n' "$local_terms" > "$terms_file"
  trap 'rm -f "$terms_file"' EXIT
fi

# staged_text FILE: print the staged content of FILE as text (Office files unzipped).
staged_text() {
  case "$(printf '%s' "$1" | tr '[:upper:]' '[:lower:]')" in
    *.docx|*.docm|*.pptx|*.pptm|*.xlsx|*.xlsm)
      if [ -n "$PY" ]; then
        git show ":$1" 2>/dev/null | "$PY" -c "$py_office" 2>/dev/null
        return 0
      fi ;;
  esac
  git show ":$1" 2>/dev/null
}

# scan_text NAME: read text on stdin and print one line per problem found (never the matched value).
scan_text() {
  local name=$1 tmp hits t
  tmp=$(mktemp) || return 0
  cat > "$tmp"
  hits=$(grep -naE -- "$secret_re" "$tmp" | cut -d: -f1 | head -3 | tr '\n' ' ')
  if [ -n "$hits" ]; then
    echo "$name has what looks like a key or token, line(s) ${hits% }. Remove it: secrets stay in the tool's own credential store."
  fi
  hits=$(grep -naiE -- "$home_re" "$tmp" | cut -d: -f1 | head -3 | tr '\n' ' ')
  if [ -n "$hits" ]; then
    echo "$name has a home-folder path with a username in it, line(s) ${hits% }. Write it as C:\\Users\\<you>\\... or ~/... instead."
  fi
  if [ -n "$terms_file" ]; then
    hits=$(grep -naiF -f "$terms_file" -- "$tmp" | cut -d: -f1 | head -3 | tr '\n' ' ')
    if [ -n "$hits" ]; then
      echo "$name has a value from your local.json (the data folder path or a blocked term), line(s) ${hits% }. Personal data belongs in the data folder, not the repo."
    fi
  fi
  rm -f "$tmp"
}
