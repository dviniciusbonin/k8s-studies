function start_cluster() {
    echo "Starting Minikube cluster..."
    minikube start
    minikube addons enable ingress
    minikube addons enable metrics-server
}


function set_docker_env() {
    echo "Setting Docker environment to use Minikube's Docker daemon..."
    eval $(minikube docker-env)
}


function build_docker_image() {
    echo "Building Docker image 'dvinciiusbonin/k8s-hello-world'..."
    docker build -t dvinciiusbonin/k8s-hello-world .
}

function deploy_application() {
    echo "Deploying Kubernetes..."

    echo "Applying secret.yaml..."
    kubectl apply -f k8s/secret.yaml

    echo "Applying config-map.yaml..."
    kubectl apply -f k8s/config-map.yaml

    echo "Applying deployment.yaml..."
    kubectl apply -f k8s/deployment.yaml

    echo "Applying service.yaml..."
    kubectl apply -f k8s/svc.yaml

    echo "Applying ingress.yaml..."
    kubectl apply -f k8s/ingress.yaml

    echo "Applying hpa.yaml..."
    kubectl apply -f k8s/hpa.yaml

    echo "Application deployed successfully!"
}


start_cluster
set_docker_env
build_docker_image
deploy_application
