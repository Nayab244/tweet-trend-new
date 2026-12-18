pipeline {
    agent {
        node {
            label 'maven'
        }
    }
environment {
    PATH = "/opt/apache-maven-3.10.3/bin:$PATH"
}
    stages {
        stage('build') {
            steps {
                echo "--- build started ---"
                sh 'mvn clean deploy'
                echo "--- build completed ---"
            }
        }
        stage('test') {
            steps {
                echo "--- Unit test started ---"
                sh 'mvn surefire-report:report'
                echo "--- Unit test completed ---"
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
        stage("Quality Gate"){
        steps {
            script {
            timeout(time: 10, unit: 'MINUTES') { // Just in case something goes wrong, pipeline will be killed after a timeout
            def qg = waitForQualityGate() // Reuse taskId previously collected by withSonarQubeEnv
            if (qg.status != 'OK') {
            error "Pipeline aborted due to quality gate failure: ${qg.status}"
              }
              echo "SonarQube Quality Gate Passed!"
             }
            }
          }
        }
    }
 }
