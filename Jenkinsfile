pipeline {
    agent any

    environment {
        VENV_DIR = "venv"
        RESULTS_DIR = "results"
      	PYTHON_EXE = 'C:\\Users\\Raju\\AppData\\Local\\Programs\\Python\\Python311\\python.exe'
    }

    stages {
        stage('Setup Environment') {
            steps {
                bat '''
                    if not exist "%VENV_DIR%" (
                        "%PYTHON_EXE%" -m venv "%VENV_DIR%"
                    )
                    call "%VENV_DIR%\\Scripts\\activate.bat"
                    python -m pip install --upgrade pip
                    if exist requirements.txt pip install -r requirements.txt
                '''
            }
        }

        stage('Run Robot Tests') {
            steps {
                bat '''
                    call "%VENV_DIR%\\Scripts\\activate.bat"
                    python -m robot -d "%RESULTS_DIR%" tests/
                '''
            }
        }
    }

    post {
        always {
            archiveArtifacts artifacts: "${RESULTS_DIR}/**/*", allowEmptyArchive: true
            script {
                if (fileExists("${RESULTS_DIR}/output.xml")) {
                    robot outputPath: "${RESULTS_DIR}", passThreshold: 100.0, unstableThreshold: 95.0
                }
            }
        }
    }
}
