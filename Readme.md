# DevOps FAT2 - Docker and Linux Commands

This project demonstrates the use of Docker, Linux commands, and Git for DevOps practices. It includes a Dockerfile that showcases basic Linux operations and explains the complete workflow.

## 📋 Table of Contents

- [DevOps Concepts](#-devops-concepts)
- [Prerequisites](#-prerequisites)
- [Project Structure](#-project-structure)
- [Installation and Usage](#-installation-and-usage)
- [Commands Used](#-commands-used)
- [Learning Outcomes](#-learning-outcomes)
- [Troubleshooting](#-troubleshooting)
- [Author](#-author)

## 🔧 DevOps Concepts

This assignment covers five key DevOps concepts:

1. **Automation**: Using Docker to automate environment setup and deployment, reducing manual configuration errors

2. **Version Control**: Using Git to track changes, collaborate, and maintain project history

3. **Containerization**: Using Docker to create portable, consistent environments across different systems

4. **Infrastructure as Code**: Defining infrastructure and configurations in code (Dockerfile) for reproducibility

5. **Continuous Integration**: Building and testing Docker images as part of an automated workflow

## 📦 Prerequisites

Before you begin, ensure you have the following installed:

- **Docker** (version 20.10 or higher)
  - [Download Docker Desktop](https://www.docker.com/products/docker-desktop)
  - Verify installation: `docker --version`

- **Git** (latest version)
  - [Download Git](https://git-scm.com/downloads)
  - Verify installation: `git --version`

- **GitHub Account**
  - [Sign up for GitHub](https://github.com/signup)

- **Basic knowledge of terminal/command line**

## 📁 Project Structure

```
.
├── Dockerfile          # Docker configuration with Linux commands
└── README.md          # Project documentation
```

## 🚀 Installation and Usage

### Step 1: Clone the Repository

```bash
git clone https://github.com/<your-username>/<repo-name>.git
cd <repo-name>
```

**Replace** `<your-username>` and `<repo-name>` with your actual GitHub username and repository name.

### Step 2: Build the Docker Image

```bash
docker build -t devops-linux-demo .
```

This command:
- Reads the Dockerfile in the current directory
- Creates an image tagged as `devops-linux-demo`
- Executes all instructions defined in the Dockerfile

### Step 3: Run the Container

**Interactive mode (recommended):**

```bash
docker run -it devops-linux-demo
```

**To view specific files:**

```bash
# View welcome message
docker run devops-linux-demo cat /app/data/welcome.txt

# List directory contents
docker run devops-linux-demo ls -la /app

# View log file
docker run devops-linux-demo cat /app/logs/app.log
```

### Step 4: Explore Inside the Container

Once inside the interactive shell, you can run:

```bash
ls -la /app                    # View directory structure
cat /app/data/welcome.txt      # Read welcome message
cat /app/logs/app.log          # View log file
pwd                            # Check current directory
whoami                         # Display current user
```

To exit the container, type `exit` or press `Ctrl+D`.

## 📝 Commands Used

### Docker Commands

| Command | Description |
|---------|-------------|
| `docker build -t devops-linux-demo .` | Build Docker image from Dockerfile |
| `docker run -it devops-linux-demo` | Run container in interactive mode |
| `docker images` | List all Docker images |
| `docker ps -a` | List all containers (running and stopped) |
| `docker rmi <image-id>` | Remove a Docker image |
| `docker rm <container-id>` | Remove a stopped container |
| `docker logs <container-id>` | View container logs |

### Git Commands

| Command | Description |
|---------|-------------|
| `git init` | Initialize new Git repository |
| `git add .` | Stage all files for commit |
| `git commit -m "message"` | Commit changes with message |
| `git remote add origin <url>` | Link local repo to GitHub |
| `git push -u origin main` | Push code to GitHub |
| `git status` | Check repository status |
| `git log` | View commit history |
| `git branch` | List all branches |

### Linux Commands in Dockerfile

| Command | Purpose |
|---------|---------|
| `apt-get update` | Update package lists |
| `apt-get install` | Install software packages |
| `mkdir -p` | Create directories (including parent directories) |
| `touch` | Create empty files |
| `echo >` | Write text to files |
| `cp` | Copy files |
| `ls -la` | List directory contents with details |
| `uname -a` | Display system information |
| `pwd` | Print working directory |
| `whoami` | Display current user |

## 📚 Learning Outcomes

### How This Helps Learn DevOps, Linux, Git, and Docker

#### DevOps
- Understand automation workflows and CI/CD concepts
- Learn how to version control infrastructure code
- Practice containerization for consistent deployments
- Experience the DevOps lifecycle: build, test, deploy
- Implement Infrastructure as Code principles

#### Linux
- Practice essential Linux commands in a safe environment
- Understand file system operations and permissions
- Learn package management and system administration
- Gain hands-on experience with shell commands
- Navigate and manipulate directories and files

#### Git
- Master version control fundamentals
- Learn branching, committing, and pushing workflows
- Understand collaboration through GitHub
- Track changes and maintain project history
- Handle merge conflicts and version management

#### Docker
- Understand containerization concepts
- Learn to write Dockerfiles for custom images
- Practice building and running containers
- Create isolated, reproducible environments
- Manage container lifecycle and dependencies

## 🔍 Troubleshooting

### Common Issues and Solutions

**Issue: Docker daemon not running**
```
Error: Cannot connect to the Docker daemon
```
**Solution**: Start Docker Desktop or run `sudo systemctl start docker` on Linux

**Issue: Permission denied**
```
Error: Got permission denied while trying to connect to the Docker daemon socket
```
**Solution**: Add your user to the docker group:
```bash
sudo usermod -aG docker $USER
```
Then log out and log back in.

**Issue: Port already in use**
```
Error: Bind for 0.0.0.0:XXXX failed: port is already allocated
```
**Solution**: Stop the container using the port or use a different port mapping

**Issue: Image build fails**
```
Error: failed to solve with frontend dockerfile.v0
```
**Solution**: Check your Dockerfile syntax and ensure all referenced files exist

## 👤 Author

**Anshika Priya**  
Email: anshika.priya@mitwpu.edu.in

## 📅 Submission Details

- **Course**: DevOps FAT2
- **Submission Deadline**: 28 Nov 2025
- **Institution**: MIT World Peace University

## 📄 License

This project is created for educational purposes as part of the DevOps course at MIT World Peace University.

---

*This project demonstrates practical DevOps skills including Docker containerization, Linux command operations, and Git version control.*

## 🤝 Contributing

This is an academic project. For suggestions or improvements, please contact the author.

## 📚 Additional Resources

- [Docker Documentation](https://docs.docker.com/)
- [Git Documentation](https://git-scm.com/doc)
- [Linux Command Line Basics](https://ubuntu.com/tutorials/command-line-for-beginners)
- [DevOps Roadmap](https://roadmap.sh/devops)
