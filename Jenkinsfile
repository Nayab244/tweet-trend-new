def registry = 'https://trialzb4nsc.jfrog.io'
def imageName = 'trialzb4nsc.jfrog.io/valaxy-docker-local/ttrend'
def version   = '2.1.3'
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
        stage("Jar Publish") {
        steps {
            script {
                    echo '<--------------- Jar Publish Started --------------->'
                     def server = Artifactory.newServer url:registry+"/artifactory" ,  credentialsId:"artifact-cred"
                     def properties = "buildid=${env.BUILD_ID},commitid=${GIT_COMMIT}";
                     def uploadSpec = """{
                          "files": [
                            {
                              "pattern": "jarstaging/(*)",
                              "target": "maven-libs-release-local/{1}",
                              "flat": "false",
                              "props" : "${properties}",
                              "exclusions": [ "*.sha1", "*.md5"]
                            }
                         ]
                     }"""
                     def buildInfo = server.upload(uploadSpec)
                     buildInfo.env.collect()
                     server.publishBuildInfo(buildInfo)
                     echo '<--------------- Jar Publish Ended --------------->'  
            
            }
        }   
        }  
        stage(" Docker Build ") {
      steps {
        script {
           echo '<--------------- Docker Build Started --------------->'
           app = docker.build(imageName+":"+version)
           echo '<--------------- Docker Build Ends --------------->'
        }
      }
    }

            stage (" Docker Publish "){
        steps {
            script {
               echo '<--------------- Docker Publish Started --------------->'  
                docker.withRegistry(registry, 'artifact-cred'){
                    app.push()
                }    
               echo '<--------------- Docker Publish Ended --------------->'  
            }
        }
    }   
            stage(" Deploy ") {
       steps {
         script {
            echo '<--------------- Helm Deploy Started --------------->'
            sh 'helm install ttrend ttrend-0.1.0.tgz'
            echo '<--------------- Helm deploy Ends --------------->'
         }
       }
     }   
    }
 }
