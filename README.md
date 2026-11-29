<p align="center", size="bold"><b>UNI-DBSEC</b></p>
<p align="center">This repository will hold scripts, configs and final project for the DB Security course.</p>

### Structure
```
.
├── .github/
│   └── workflows/
│       └── release.yml         
├── .devcontainer/
│   ├── Dockerfile              
│   └── devcontainer.json               
├── .vscode/
│   └── settings.json
├── labwork/
├── lab-project/
│   └── database/
│       ├── scripts/
│       ├── images/
│           └── diagram.png 
│       ├── docker-compose.yml 
│       └── slides.md              
│   └── essay/
│       ├── images/
│       ├── pages/
│       ├── main.tex
│       ├── references.bib
│       └── slides.md    
├── docker-compose.yml
├── .gitignore
└── README.md                     
```

### Tasks
- [ ] TBE

<details>
<summary>quick setup and commands for oracle db 26ai via docker</summary>

### Quick install
```
curl -fsSL https://get.docker.com -o get-docker.sh
sh get-docker.sh
rm get-docker.sh
docker login container-registry.oracle.com
docker pull container-registry.oracle.com/database/enterprise:23.26.1.0
```

### Useful commands

```
sudo chown -R 54321:54321 ./oradata
```
```
docker exec -it oracle-db bash
```
```
sqlplus sys@//localhost:1521/ORCLCDB as sysdba
```
```
docker exec -it oracle-db sqlplus / as sysdba
```
```
sqlplus sys/<passwd>@//localhost:<port>/<sid> as sysdba
```
```
docker exec oracle-db ./setPassword.sh <new passwd>
```

</details>
