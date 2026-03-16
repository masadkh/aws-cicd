# 🚀 AWS CI/CD DevOps Pipeline

This project demonstrates a **complete CI/CD pipeline** using GitHub Actions, Docker, Terraform, and AWS.
The pipeline automatically builds a Docker image, pushes it to AWS ECR, and deploys it to an EC2 instance created using Terraform.

---

# 🏗 Architecture

```
Developer Push Code
        │
        ▼
GitHub Repository
        │
        ▼
GitHub Actions (CI/CD)
   ├── Build Docker Image
   ├── Push Image to AWS ECR
   └── Deploy to EC2 via SSH
        │
        ▼
AWS Infrastructure (Terraform)
   ├── EC2 Instance
   ├── Security Group
   └── SSH Key Pair
        │
        ▼
Docker Container Running Application
```

---

# ⚙️ Technologies Used

* GitHub Actions (CI/CD)
* Docker
* Terraform
* AWS EC2
* AWS ECR
* SSH Auto Deployment

---

# 📂 Project Structure

```
aws-cicd/
│
├── app/
│   └── application source code
│
├── Dockerfile
│
├── terraform/
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   └── devops-key.pub
│
└── .github/
    └── workflows/
        └── deploy.yml
```

---

# 🐳 Docker

The application is containerized using Docker.

Build image locally:

```
docker build -t devops-cicd .
```

Run container:

```
docker run -p 3000:3000 devops-cicd
```

---

# ☁️ Terraform Infrastructure

Terraform automatically provisions AWS infrastructure.

Resources created:

* EC2 Instance
* Security Group
* SSH Key Pair

Run Terraform:

```
cd terraform

terraform init
terraform plan
terraform apply
```

Terraform will output the EC2 public IP.

---

# 🔄 CI/CD Pipeline

The CI/CD pipeline is implemented using GitHub Actions.

Pipeline workflow:

```
GitHub Push
     │
     ▼
GitHub Actions
     │
     ├── Build Docker Image
     ├── Push Image → AWS ECR
     │
     ▼
Deploy to EC2
     │
     ▼
Docker Container Restart
```

---

# 🔐 GitHub Secrets

The following secrets must be configured in the repository:

```
AWS_ACCESS_KEY_ID
AWS_SECRET_ACCESS_KEY
AWS_REGION
AWS_ACCOUNT_ID
EC2_HOST
EC2_SSH_KEY
```

---

# 🚀 Deployment

After pushing code to the **main branch**, the pipeline automatically:

1. Builds the Docker image
2. Pushes the image to AWS ECR
3. Connects to EC2 via SSH
4. Pulls the latest Docker image
5. Restarts the container

---

# 🌐 Application Access

After deployment, the application can be accessed using the EC2 public IP.

Example:

```
http://EC2_PUBLIC_IP
```

---

# 📈 Future Improvements

Possible enhancements for this project:

* Add Prometheus & Grafana monitoring
* Implement Trivy container security scanning
* Use Terraform remote state (S3 + DynamoDB)
* Deploy application to Kubernetes (EKS)

---

# 👨‍💻 Author

Asad Khan
DevOps Engineer

---

# ⭐ If you like this project

Give it a star on GitHub!
