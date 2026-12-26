# List the recipes.
default:
    @just --list

# Typecheck and check ownership.
check:
    blood check

# Run every test, then the property tests on more input and the rest optimized. Property tests
# can't run in a release build.
test:
    blood test
    blood test --tag property --seeds 5000
    blood test --release --skip-tag property

# Look for soundness, style and dead-code problems.
lint:
    blood lint

# Everything that must pass before a commit or a tag.
ci: check lint test
