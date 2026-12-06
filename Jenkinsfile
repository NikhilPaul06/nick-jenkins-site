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
            steps {
                echo 'Yahan baad mein VM pe deploy karenge 🚀'
            }
        }
    }
}