# List the recipes.
default:
    @just --list

# Typecheck and check ownership.
check:
    blood check

# Run every test.
test:
    blood test

# Look for soundness, style and dead-code problems.
lint:
    blood lint

# Everything that must pass before a commit or a tag.
ci: check lint test
