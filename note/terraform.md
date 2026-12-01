resource "aws_s3_bucket" "reports"  
→ resource {リソースの種類}{Terraform内の呼び名}　　
aws_s3_bucket: AWSプロバイダー内で決まっている名前　　　　
reports: 自分で自由につける名前　　

terraform fmt # 見た目を整える（いつでもOK）　　
terraform init # プロバイダーのダウンロード（最初の1回、またはプロバイダーを変えたとき）　　
terraform validate # 書き方が正しいかチェック（init のあと）　　
terraform plan # 何が作られるか確認　　
terraform apply # 実際に作る　　
