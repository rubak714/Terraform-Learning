# 🏠 Terraform Learning · One web server, two ports

**What changes when port 8080 is already taken?** A small Terraform lab for planning an Nginx container on your own computer.

[![Lab checks](https://github.com/rubak714/Terraform-Learning/actions/workflows/check.yml/badge.svg)](https://github.com/rubak714/Terraform-Learning/actions/workflows/check.yml)
[Original notebook](docs/original-notes.md) · [Practice sheet](docs/practice.md) · [Check history](https://github.com/rubak714/Terraform-Learning/actions)

## 🌍 The real problem, and who it helps

An app works on one laptop but another developer already uses port 8080. The host port should be easy to change without editing the image or exposing the server to the network.

## 🧒 How I would explain it to a 10-year-old

Imagine an apartment with two door numbers. Visitors use the number on the street. Inside the building the caretaker still delivers everything to room 80.

## 🧩 How it works

```mermaid
flowchart LR
  A[host_port] --> B[Terraform plan]
  B --> C[Docker on localhost] --> D[Nginx port 80]
```

[main.tf](main.tf) binds the host side to `127.0.0.1`. The URL and mapping read the same variable. The provider is locked in Git. State stays local.

## 🛠️ Tools I used, and why

- Terraform 1.7+ supports a mock provider for [plan tests](tests/ports.tftest.hcl).
- The Docker provider supplies the schema. No Docker daemon is needed for the tests.
- GitHub Actions checks formatting and validation before the tests.

## 🚀 Try it yourself

From the repository root, run these commands. Use a 64-bit Terraform CLI. Initial setup downloads the provider.

```sh
terraform init -backend=false
terraform fmt -check -recursive
terraform validate
terraform test
```

## 📊 Results to check

| Input | Expected plan |
| --- | --- |
| Default | `127.0.0.1:8080` to port 80 |
| 9090 | URL and mapping change together |
| 80, 65536, 8080.5 | Validation rejects each input |

Five mock checks cover the table. The original notebook contains older examples. Use the checked-in configuration for this exercise.

## 🌱 What I learned, and my proof

A valid plan cannot tell me whether another app is listening on 8080. A running container still needs its own HTTP check.

**Personal run still open.** The [practice sheet](docs/practice.md) gives me a change to predict, test and explain. Automated checks and my own screenshots are separate evidence.

## 🚧 What is left

Try a real local Docker run in a disposable environment. CI never applies a plan. The Nginx tag can change between pulls.

## 🙋 Who did what

| Who | Contribution |
| --- | --- |
| Rubaiya Kabir Pranti | Project owner and human contributor. Chose the direction, made project decisions and contributed analysis. |
| Claude (AI assistant) | Assisted with earlier portfolio work and the documentation style used as a reference here. |
| OpenAI Codex (AI assistant) | Prepared this lab refresh, implementation, automated checks and documentation. |

[Original Terraform workflow diagram](docs/terraform_flowchartt.png) · [Terraform tests](https://developer.hashicorp.com/terraform/language/tests)
