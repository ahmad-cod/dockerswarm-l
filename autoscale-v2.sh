#!/bin/bash

SERVICE="web"
MIN_REPLICAS=1
MAX_REPLICAS=5

echo "Starting intelligent autoscaling..."

while true
do
  # Simulate load (0-100)
  LOAD=$((RANDOM % 100))

  # Get current replicas
  CURRENT=$(docker service ls --filter name=$SERVICE --format "{{.Replicas}}" | cut -d'/' -f1)

  echo "$(date) | Load: $LOAD | Current replicas: $CURRENT"

  # Scale up Condition
  if [ $LOAD -gt 70 ] && [ $CURRENT -lt $MAX_REPLICAS ]; then
    NEW=$((CURRENT + 1))
    echo "High load -> Scaling up to $NEW"
    docker service scale $SERVICE=$NEW
    echo "$(date) | Load: $LOAD | Replicas: $CURRENT" >> autoscale.log

  # Scale down condition
  elif [ $LOAD -lt 30 ] && [ $CURRENT -gt $MIN_REPLICAS ]; then
    NEW=$((CURRENT - 1))
    echo "Low load -> Scaling down to $NEW"
    docker service scale $SERVICE=$NEW
    echo "$(date) | Load: $LOAD | Replicas: $CURRENT" >> autoscale.log

  else
    echo "No scaling action needed"

  fi

  sleep 5
done
