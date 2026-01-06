#!/bin/bash
sudo apt-get update -y
sudo apt-get install -y nginx
sudo systemctl start nginx
sudo systemctl enable nginx


mkdir azagent;cd azagent;curl -fkSL -o vstsagent.tar.gz https://download.agent.dev.azure.com/agent/4.266.2/vsts-agent-linux-x64-4.266.2.tar.gz;tar -zxvf vstsagent.tar.gz; if [ -x "$(command -v systemctl)" ]; then ./config.sh --environment --environmentname "FrontendEnv" --acceptteeeula --agent $HOSTNAME --url https://dev.azure.com/Umarfarooq12340701/ --work _work --projectname 'NewRecap' --auth PAT --token F2cfoCIDpO4Kzob8MFNpLLQOCsb8mpth039VHF6DNl8DdzEAzKPmJQQJ99CAACAAAAAAAAAAAAASAZDO3Qax --runasservice; sudo ./svc.sh install; sudo ./svc.sh start; else ./config.sh --environment --environmentname "FrontendEnv" --acceptteeeula --agent $HOSTNAME --url https://dev.azure.com/Umarfarooq12340701/ --work _work --projectname 'NewRecap' --auth PAT --token F2cfoCIDpO4Kzob8MFNpLLQOCsb8mpth039VHF6DNl8DdzEAzKPmJQQJ99CAACAAAAAAAAAAAAASAZDO3Qax; ./run.sh; fi