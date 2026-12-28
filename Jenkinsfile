pipeline {
    agent {
        node {
            label 'maven'
        }
    }
    stages {
        stage ('Clone-code') {
            steps {
                git branch: 'main', url: 'https://github.com/Nayab244/tweet-trend-new.git'
            }
        }
    }
}