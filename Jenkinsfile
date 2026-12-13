pipeline {
    agent any

    options {
        timestamps()
        disableConcurrentBuilds()
        skipDefaultCheckout(true)
    }

    environment {
        IMAGE_NAME = 'gateshield:ci'
    }

    stages {
        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Validate') {
            steps {
                sh '''
                    test -f Dockerfile
                    test -f app/index.html
                    test -f .trivy-image
                    bash -n scripts/security-gate.sh
                    mkdir -p reports
                    echo "Validation passed"
                '''
            }
        }

        stage('Docker Build') {
            steps {
                sh 'docker build -t "$IMAGE_NAME" .'
            }
        }

        stage('Security Gate') {
            steps {
                sh '''
                    bash -o pipefail -c \
                    'bash scripts/security-gate.sh "$IMAGE_NAME" \
                    2>&1 | tee reports/jenkins-security.txt'
                '''
            }
        }

        stage('Release Approval') {
            steps {
                echo 'Security policy passed'
                echo 'Image eligible for release'
            }
        }
    }

    post {
        always {
            archiveArtifacts(
                artifacts: 'reports/jenkins-security.txt',
                allowEmptyArchive: true
            )
        }

        success {
            echo 'GATESHIELD: RELEASE APPROVED'
        }

        failure {
            echo 'GATESHIELD: RELEASE BLOCKED'
        }
    }
}
