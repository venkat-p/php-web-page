
pipeline {
    agent any

    parameters {
        choice(name: 'ENV', choices: ['dev','test','prod'], description: 'Deployment environment')
    }

    environment {
        AWS_REGION = "ap-south-1"
        DOCKER_IMAGE = "yourdockerhub/coretechfusions"
    }

    stages {

        stage('Checkout') {
            steps {
                git url: 'https://github.com/yourrepo/coretechfusions.git', branch: 'main'
            }
        }

        stage('Build Docker Image') {
            steps {
                sh "docker build -t $DOCKER_IMAGE:${params.ENV}-${BUILD_NUMBER} ."
            }
        }

        stage('Push Docker Image') {
            steps {
                withCredentials([usernamePassword(credentialsId: 'dockerhub-cred', usernameVariable: 'USER', passwordVariable: 'PASS')]) {
                    sh '''
                    echo $PASS | docker login -u $USER --password-stdin
                    docker push $DOCKER_IMAGE:${params.ENV}-${BUILD_NUMBER}
                    '''
                }
            }
        }

        stage('Terraform Init') {
            steps {
                dir("terraform/${params.ENV}") {
                    sh "terraform init"
                }
            }
        }

        stage('Terraform Apply') {
            steps {
                dir("terraform/${params.ENV}") {
                    sh "terraform apply -auto-approve"
                }
            }
        }

        stage('Update kubeconfig') {
            steps {
                sh "aws eks update-kubeconfig --region $AWS_REGION --name coretechfusions-${params.ENV}-eks"
            }
        }

        stage('Deploy Kubernetes') {
            steps {
                sh "kubectl apply -f k8s/${params.ENV}/"
            }
        }

    }
}
