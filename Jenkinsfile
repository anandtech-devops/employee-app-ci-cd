pipeline {

    agent any

    stages {

        stage('Clone') {
            steps {
                git branch: 'main',
                    url: 'https://github.com/anandtech-devops/employee-app-ci-cd.git'
            }
        }

        stage('Build with Maven') {
            steps {
                sh 'mvn clean package'
            }
        }

        stage('Build Docker Image') {
            steps {
                sh 'docker build -t anandsri13796/employee-app:1.0 .'
            }
        }

        stage('Push to Docker Hub') {
            steps {
                withCredentials([
                    usernamePassword(
                        credentialsId: 'dockerhub-credentials',
                        usernameVariable: 'DOCKER_USERNAME',
                        passwordVariable: 'DOCKER_PASSWORD'
                    )
                ]) {
                    sh '''
                        echo "$DOCKER_PASSWORD" | docker login -u "$DOCKER_USERNAME" --password-stdin
                        docker push anandsri13796/employee-app:1.0
                        docker logout
                    '''
                }
            }
        }

        stage('Run Docker Container') {
            steps {
                sh 'docker rm -f employee-app-container || true'
                sh 'docker run --name employee-app-container anandsri13796/employee-app:1.0'
            }
        }
    }

    post {
        success {
            echo 'Employee App CI/CD Pipeline completed successfully!'
        }

        failure {
            echo 'Employee App CI/CD Pipeline failed!'
        }
    }
}