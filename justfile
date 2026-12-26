# List available recipes
default:
    @just --list

# Check the Ruby syntax of every formula
lint:
    for f in Formula/*.rb; do ruby -c "$f" || exit 1; done
