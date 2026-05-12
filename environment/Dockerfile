# Dockerfile for Zola SWE-bench task
FROM rust:1.80-slim

# Install system dependencies
RUN apt-get update && apt-get install -y \
    pkg-config \
    libssl-dev \
    git \
    curl \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Set up environment
ENV RUST_BACKTRACE=1
ENV CARGO_TERM_COLOR=always

# The source code will be mounted by codimango at /app
# We don't COPY here because codimango handles that

# Default command
CMD ["/bin/bash"]
