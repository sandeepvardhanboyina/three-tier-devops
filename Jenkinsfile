
pipeline {
    agent any
    
    options {
    disableConcurrentBuilds()
}

    environment {
        APP_SERVER = '10.0.1.229'
    }

    stages {
        stage('Verify Jenkins') {
            steps {
                echo 'Jenkins is running successfully!'
                sh 'whoami'
                sh 'hostname'
            }
        }

        stage('Test SSH to App EC2') {
            steps {
                echo 'Testing SSH connection to Application EC2...'

                sh '''
                    ssh -o BatchMode=yes \
                        -o StrictHostKeyChecking=yes \
                        -o ConnectTimeout=10 \
                        -i /var/lib/jenkins/.ssh/id_ed25519 \
                        ubuntu@$APP_SERVER \
                        "hostname && whoami"
                '''
            }
        }

        stage('Check Application Containers') {
            steps {
                echo 'Checking Docker containers on Application EC2...'

                sh '''
                    ssh -o BatchMode=yes \
                        -o StrictHostKeyChecking=yes \
                        -i /var/lib/jenkins/.ssh/id_ed25519 \
                        ubuntu@$APP_SERVER \
                        "cd /opt/three-tier-app && sudo -n docker compose ps"
                '''
            }
        }
        stage('Deploy Application') {
    steps {
        echo 'Starting deployment on Application EC2...'

        sh '''
            ssh -o BatchMode=yes \
                -o StrictHostKeyChecking=yes \
                -o ConnectTimeout=10 \
                -i /var/lib/jenkins/.ssh/id_ed25519 \
                ubuntu@$APP_SERVER \
                "/opt/three-tier-scripts/deploy.sh"
        '''

        echo 'Application deployment completed successfully!'
    }
}
    }
}
