#!/bin/bash

function delete_resources() {
    echo "Deleting Kubernetes resources..."

    echo "Deleting hpa..."
    kubectl delete -f k8s/hpa.yaml

    echo "Deleting ingress..."
    kubectl delete -f k8s/ingress.yaml

    echo "Deleting service..."
    kubectl delete -f k8s/svc.yaml

    echo "Deleting deployment..."
    kubectl delete -f k8s/deployment.yaml

    echo "Deleting config-map..."
    kubectl delete -f k8s/config-map.yaml

    echo "Deleting secret..."
    kubectl delete -f k8s/secret.yaml

    echo "All Kubernetes resources have been deleted."
}

delete_resources

echo "K8S resources destroyed!"
