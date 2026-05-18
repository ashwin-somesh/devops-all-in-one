pipeline {
    agent any
    
    environment {
        // Set your Docker Hub username here
        DOCKER_USER = 'your-dockerhub-username'
        IMAGE_NAME  = 'python-status-app'
    }
    
    stages {
        stage('Pre-Flight Evaluation') {
            steps {
                echo 'Executing local check shell script...'
                sh 'chmod +x local_check.sh'
                sh './local_check.sh'
            }
        }
        
        stage('Compile and Build Image') {
            steps {
                echo "Building Docker image: ${DOCKER_USER}/${IMAGE_NAME}:${BUILD_NUMBER}"
                sh "docker build -t ${DOCKER_USER}/${IMAGE_NAME}:${BUILD_NUMBER} ."
                sh "docker tag ${DOCKER_USER}/${IMAGE_NAME}:${BUILD_NUMBER} ${DOCKER_USER}/${IMAGE_NAME}:latest"
            }
        }
        
        stage('Push to Registry') {
            steps {
                // Securely log into Docker Hub using credentials configured inside Jenkins UI
                withCredentials([usernamePassword(credentialsId: 'dockerhub-credentials', passwordVariable: 'DOCKER_PASS', usernameVariable: 'DOCKER_USERNAME')]) {
                    sh "echo \$DOCKER_PASS | docker login -u \$DOCKER_USERNAME --password-stdin"
                    sh "docker push ${DOCKER_USER}/${IMAGE_NAME}:latest"
                    sh "docker push ${DOCKER_USER}/${IMAGE_NAME}:${BUILD_NUMBER}"
                }
            }
        }
        
        stage('Deploy Cluster Rollout') {
            steps {
                echo 'Deploying application stack to Kubernetes cluster...'
                // Applies deployment configurations and restarts pods to pull the fresh image
                sh "kubectl apply -f k8s-deployment.yaml"
                sh "kubectl rollout restart deployment/python-app-deployment"
            }
        }
    }
}