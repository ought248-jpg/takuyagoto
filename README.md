# AWS 3-Tier Web Architecture with TerraformTerraformを用いて構築した、AWS上の3層Webインフラストラクチャ（プレゼンテーション層・アプリケーション層・データ層）のコード（IaC）リポジトリです。  

CloudFormationで設計・構築したMulti-AZ構成をベースに、Terraformによる宣言的なリソース管理・モジュール化しやすいファイル分割・セキュアなネットワーク分離を実装しています。


                         [Internet]
                             │
                             ▼ (HTTP:80)
                    ┌──────────────────┐
                    │ Internet Gateway │
                    └────────┬─────────┘
                             │
┌────────────────────────────┼───────────────────────────────────────┐
│ VPC (10.0.0.0/16)          │                                       │
│                            ▼                                       │
│   ┌───────────────────────────────────────────────────────────┐    │
│   │              ALB (internet-facing, 複数AZに跨る)           │    │
│   └───────────────┬───────────────────────────┬───────────────┘    │
│                   │                           │                    │
│  ┌────────────────┼──────────┐  ┌─────────────┼─────────────┐      │
│  │ Public Subnet A (AZ-a)    │  │ Public Subnet C (AZ-c)    │      │
│  │  - ALB ノード              │  │  -ALB ノード              │      │
│  │  - NAT Gateway + EIP      │  │  -NAT Gateway             │      │
│  └────────────────┬──────────┘  └─────────────┬─────────────┘      │
│                   │ (HTTP:80)                 │ (HTTP:80)          │
│                   ▼                           ▼                    │
│  ┌───────────────────────────┐  ┌───────────────────────────┐      │
│  │ Private Subnet A (AZ-a)   │  │ Private Subnet C (AZ-c)   │      │
│  │  - EC2 (AL2023 / Nginx)   │  │  - EC2 (AL2023 / Nginx)   │      │
│  │  - IAM Role (SSM)         │  │  - IAM Role (SSM)         │      │
│  └─────────┬─────────────────┘  └─────────┬─────────────────┘      │
│            │ (MySQL:3306)                 │ (MySQL:3306)           │
│            ▼                              ▼                        │
│  ┌───────────────────────────┐  ┌───────────────────────────┐      │
│  │ DB Subnet A (AZ-a, Private)│ │ DB Subnet C AZ-c, Private │      │
│  │  - RDS MySQL 8.4 (Primary)│  │ RDS Standby ※Multi-AZ    │      │
│  └───────────────────────────┘  └───────────────────────────┘      │
│                                                                    │
│  ※ EC2 → インターネット(dnf更新等): Private → NAT GW → IGW          │  
└────────────────────────────────────────────────────────────────────┘

│       ▼ (Metrics / Status Check)[CloudWatch Alarms] ──▶ [SNS Topic] ──▶ [Email Notification].├── .gitignore                 
   # .terraform/, *.tfstate, *.tfvars 等の除外設定├── README.md                  
   # 本ドキュメント├── variables.tf               
   # プロジェクト名・CIDR・DB認証情報・通知先等の変数定義├── outputs.tf                 
   # ALBのDNS名・RDSエンドポイントの出力定義├── vpc.tf                     
   # VPC, Public/Private Subnet (2AZ), IGW, NAT Gateway, Route Table├── security_group.tf          
   # ALB用・EC2用・RDS用のセキュリティグループ定義├── iam.tf                     
   # EC2用IAMロール（SSM Session Manager用）とインスタンスプロファイル├── ec2.tf                     
   # Amazon Linux 2023 EC2インスタンスと初期セットアップ（Nginx）├── alb.tf                     
   # ALB, ターゲットグループ, リスナー, ターゲットアタッチメント├── rds.tf                     
   # DBサブネットグループ, RDS (MySQL 8.4) インスタンス├── monitoring.tf              
   # SNSトピック, メールサブスクリプション, CloudWatchアラーム└── terraform.tfvars.example   
   # 変数設定用のサンプルファイル
