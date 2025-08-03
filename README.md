# 🔐 Terraform IAM Automation with YAML Input

Automatically create multiple AWS IAM users with login profiles and policy attachments using a single YAML config file. Designed with a clean, reusable Terraform structure.

---

## 📦 Features

- 🔁 Create IAM users from a simple `users.yaml` file
- 🛡️ Attach multiple IAM policies per user
- 🔑 Auto-generate IAM login passwords (with lifecycle safety)
- 🧩 Uses `yamldecode`, `for_each`, `flatten`, and `lifecycle` blocks
- ✅ Clean modular structure – ready for production

---

## 📁 Folder Structure
.
├── main.tf
├── users.yaml
└── README.md

 ## **How to Run**

# 1. Initialize Terraform
terraform init

# 2. Apply the configuration
terraform apply --auto-approve


# **What It Does**
Reads all user-role mappings from users.yaml

Creates IAM users dynamically

Attaches each policy under roles to the respective user

Generates login profiles (passwords) for each user

Uses lifecycle rules to prevent accidental password overwrite
