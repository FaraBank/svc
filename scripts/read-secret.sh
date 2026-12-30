# Shared by the entry scripts of all images. Source it; works in sh and bash.
# Prints a Docker secret without line endings, or fails when it is missing or empty.
read_secret() {
	if [ ! -r "$1" ]; then
		echo "Missing secret file: $1" >&2
		return 1
	fi
	_secret=$(tr -d '\r' < "$1")
	if [ -z "$_secret" ]; then
		echo "Secret file is empty: $1" >&2
		return 1
	fi
	printf '%s' "$_secret"
}
