pipeline {
    agent {
        node {
            label 'maven'
        }
    }
environment {
    PATH = "/opt/apache-maven-3.10.3/bin:$PATH"
    SONAR_SCANNER_JAVA_OPTS = "-Xmx384m"
}
    stages {
        stage('build') {
            steps {
                sh 'mvn clean deploy'
            }
        }
    stage('SonarQube analysis') {
    environment {
      scannerHome = tool 'valaxy-sonar-scanner'
    }
    steps {
    withSonarQubeEnv('valaxy-sonarqube-server') { // If you have configured more than one global server connection, you can specify its name
      sh """
          echo "Checking SonarScanner version..."
          ${scannerHome}/bin/sonar-scanner --version

          echo "Running SonarQube analysis..."
          ${scannerHome}/bin/sonar-scanner \
                        -Dsonar.projectKey=valaxy01-key_twittertrend \
                        -Dsonar.exclusions=**/target/**,**/*.jar,**/node_modules/**
                    """
    }
    }
  }
}
}
