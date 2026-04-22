#!/bin/bash

SERVICE_NAME="web"

echo "Starting autoscaling simulation..."

# Scale up gradually
for i in 1 2 3 4 5
do
  echo "Scaling up $i replicas..."
  docker service scale $SERVICE_NAME=$i
  sleep 5
done

# Simulate peak load hold
echo "Holding peak load..."
sleep 10

# Scale down gradually
for i in 4 3 2 1
do
  echo "Scaling down to $i replicas..."
  docker service scale $SERVICE_NAME=$i
  sleep 5
done

echo "Autoscaling simulation complete..."

