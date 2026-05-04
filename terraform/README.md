# Terraform for private-isu

このディレクトリは、以下の CloudFormation gist を Terraform に移植したものです。

- https://gist.github.com/tohutohu/024551682a9004da286b0abd6366fa55

作成される主なリソース:

- VPC `192.168.0.0/16`
- Public subnet `192.168.1.0/24` (`ap-northeast-1a` が既定)
- Internet Gateway / Route Table
- Security Group
- EC2 2 台
  - 競技用サーバ: `192.168.1.10`
  - ベンチマーカー: `192.168.1.20`
- Elastic IP 2 個

## 構成

- `main.tf`: root module。各子 module の配線だけを持つ
- `modules/network`: VPC, subnet, IGW, route table
- `modules/security`: 共有 security group
- `modules/instances`: EC2 2 台、EIP 2 個、Session Manager 用 IAM role

## 使い方

```sh
aws sso login --profile your-sso-profile
cd terraform
cp terraform.tfvars.example terraform.tfvars
terraform init
terraform plan
terraform apply
```

`terraform.tfvars` では少なくとも以下を設定してください。

- `aws_profile`: 利用する AWS CLI / AWS SSO profile 名

## 注意

- AMI ID は gist 記載の値をそのまま既定値にしています。利用時点で利用不可になっている場合は `terraform.tfvars` で上書きしてください。
- Session Manager 前提のため、セキュリティグループは `80`, `443` のみを公開しています。SSH (`22`) は開けていません。
- EC2 には `AmazonSSMManagedInstanceCore` を付けた instance profile を設定しています。接続前に対象 AMI 側で SSM Agent が利用可能か確認してください。
- 競技用サーバーは `user_data` で `app_repo_url` / `app_repo_branch` を初回起動時に同期し、`app_deploy_commands` 実行後に `app_service_name` を再起動します。EC2 再作成時も fork の状態までは復元されます。
- `user_data` は初回起動時のみ自動実行されます。日々の確認は Session Manager で対象サーバーに入り、`git pull` と build / service 再起動を行う運用を想定しています。

例: Go 実装を起動する場合の `terraform.tfvars`

```hcl
app_repo_url        = "https://github.com/aoki-ryusei/private-isu.git"
app_repo_branch     = "main"
app_deploy_commands = ["cd /home/isucon/private_isu/webapp/golang && make"]
app_service_name    = "isu-go"
```
