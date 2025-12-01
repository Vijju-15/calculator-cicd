pipeline{
    agent any
    stages{
        stage('checkout/pull'){
            steps{
                checkout scm
            }
        }
        stage('Package'){
            steps{
                bat """
                pip install math numpy
                """
            }
        }
        stage('Build'){
            steps{
                bat """
                python calculate.py > artifacts.txt
                """
            }
        }
    }
    post{
        always{
            archiveArtifacts artifacts: 'artifacts.txt', fingerprint: true, allowEmptyArchive: false
        }
    }
}