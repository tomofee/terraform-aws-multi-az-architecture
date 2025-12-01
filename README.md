# terraform-aws-multi-az-architecture

（Terraform / ALB / EC2 AutoScaling / RDS / CloudWatch / S3）

本プロジェクトは、Terraform を用いて AWS のマルチAZ構成の Web3層アーキテクチャを自動構築する技術検証プロジェクトです。
ALB / Auto Scaling / RDS / NAT Gateway / CloudWatch Logs / VPC Flow Logs など、実務レベルで頻出するサービスを網羅し、
可用性・拡張性・セキュリティを満たしたプロダクション準拠のインフラ構成をIaCで再現しています。

##  構成図（Architecture Diagram）

※図は `architecture/diagram.png` に配置する想定  
（draw.io で作成したものを保存して使用）

---

##  目的（What & Why）

本プロジェクトでは以下を目的としています。

- Terraform による実践的な IaC 設計（今回はモジュール未使用のベーシック構成）
- マルチAZ化による 高可用性の理解
- ALB + Auto Scaling Group による スケールアウト構成の検証
- Private Subnet と DB Subnet の分離による セキュアなネットワーク設計
- CloudWatch Logs を活用した ログ統合管理
- ALB アクセスログを S3 に保存し、セキュリティ分析や外形監視に利用可能な構成を学ぶ
- 個人の学習アウトプットとして AWSインフラ構築の可視化

---

##  全体構成（Architecture Overview）

本構成は以下の AWS リソースで構築されています。

### **ネットワーク**
- VPC（10.0.0.0/16）
- Public Subnet ×2（ap-northeast-1a/c）
- Private Subnet ×2（ap-northeast-1a/c）
- DB Subnet ×2（ap-northeast-1a/c）
- Internet Gateway
- NAT Gateway（AZごとに配置）
- Route Table（Public / Private / DB）

---

### **アプリケーションレイヤ**
- ALB（Application Load Balancer）
- Target Group（HTTP:80）
- Launch Template（EC2 UserData で Nginx 自動セットアップ）
- Auto Scaling Group（2〜4台 / Multi-AZ）
- Security Group による階層的アクセス制御

---

### **データベース**
- Amazon RDS for MySQL（Multi-AZ）
- DB Subnet Group（専用サブネット ×2）
- SSM Parameter Store でパスワード管理（SecureString）

---

### **ログ / モニタリング**
- CloudWatch Logs  
  - ALB  
  - Nginx Access/Error  
  - EC2 System Log  
  - RDS Log  
  - VPC Flow Logs  
- S3（ALB Access Logs 保存用）

---

### **セキュリティ**
- ALB / EC2 / RDS の Security Group を役割別に分離
- SSM Parameter Store（DB パスワード管理）
- Private Subnet に EC2、DB Subnet に RDS を配置（非公開）

---

##  Terraform ディレクトリ構成

project/
├── main.tf                # 全リソースの定義
├── variables.tf           # 変数定義
├── outputs.tf             # 出力定義
├── terraform.tfvars       # 個別環境設定（Git管理しない）
├── user_data.sh           # EC2起動時のセットアップ（Nginx + CWAgent）
├── architecture/
│   └── diagram.png        # 構成図
└── README.md



---

##  デプロイ手順

### **1. Terraform 初期化**

terraform init


---

### **2. 構成の確認**

terraform plan -var-file="terraform.tfvars"
※ パスワードを問われ続ける場合は必ず -var-file を付けること。

---

### **3. デプロイ**

terraform apply -var-file="terraform.tfvars"


---

### **4. 削除（環境破棄）**

terraform destroy -var-file="terraform.tfvars"


---

##  変数設定例（terraform.tfvars）

project = "aws-lab"
region  = "ap-northeast-1"

vpc_cidr = "10.0.0.0/16"

public_subnet_a  = "10.0.1.0/24"
public_subnet_c  = "10.0.3.0/24"
private_subnet_a = "10.0.2.0/24"
private_subnet_c = "10.0.4.0/24"
db_subnet_a      = "10.0.5.0/24"
db_subnet_c      = "10.0.6.0/24"

instance_type = "t3.micro"

db_password      = "example-password"
db_instance_type = "db.t3.micro"


使用技術

AWS
- VPC / Subnet / Route Table / NAT Gateway / IGW
- ALB / EC2 / Auto Scaling
- RDS（MySQL, Multi-AZ）
- CloudWatch Logs
- S3（ALBアクセスログ）
- IAM（EC2 Role / Flow Logs Role）
- SSM Parameter Store
- Terraform（AWS Provider）
- Linux / Nginx / ShellScript（UserData）

学習ポイント（自己成長ログ）

Terraform の依存関係解決・state管理を理解
ベストプラクティスに沿った マルチAZ構成 を再現
NAT Gateway と Private Subnet の正しい組み合わせ設計
CloudWatch Logs のマルチログ収集設計（Nginx / System / RDS）
セキュアな DBアクセス制御（SG・DB Subnet・SSM）
S3 バケットポリシー（ALBアクセスログ受信専用）を自作
ASG + Launch Template によるスケールアウト挙動を理解

今後の拡張予定

Terraform モジュール化（VPC / ALB / ASG / RDS）
GitHub Actions による CI/CD パイプライン構築
ECS または EKS 版でのコンテナ化
AWS WAF + AWS Shield の導入
SSM Session Manager を使った踏み台レス運用
RDS Proxy の追加

作成者
tomohiro sakaue