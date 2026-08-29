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
                sh 'docker build -t employee-app:1.0 .'
            }
        }

        stage('Run Docker Container') {
            steps {
                sh 'docker rm -f employee-app-container || true'
                sh 'docker run --name employee-app-container employee-app:1.0'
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