# Docker Swarm

## What

Docker Swarm is Docker’s built-in container orchestration system.

It manages a cluster of machines (nodes) and makes them behave like a single system.

## Why

Swarm exists to solve real production problems, not just “scaling.”

1. High Availability

- If one machine dies, your app keeps running on others.

2. Scaling (horizontal)

- Run multiple copies of your app

3. Load Balancing (built-in)

- Traffic is automatically distributed across containers.

4. Self-healing

- If a container crashes:
    → Swarm automatically restarts/replaces it

5. Declarative desired state

- You say:

> “I want 3 instances running”

Swarm ensures that is always true.