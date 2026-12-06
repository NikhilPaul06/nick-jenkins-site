pipeline {
    agent any
    stages {
        stage('Checkout') {
            steps {
                echo "Branch: ${env.BRANCH_NAME}"
                sh 'ls -la'
            }
        }
        stage('Test') {
            steps {
                sh 'test -f index.html && echo "index.html mil gaya ✅"'
            }
        }
        stage('Deploy') {
            when { branch 'main' }
            steps {
                sshagent(['azure-vm']) {
                    sh '''
                      tar czf - --exclude=.git --exclude=Jenkinsfile . | \
                      ssh -o StrictHostKeyChecking=no azureuser@172.198.51.7 \
                      "sudo tar xzf - -C /var/www/html"
                    '''
                }
            }
        }
    }
}