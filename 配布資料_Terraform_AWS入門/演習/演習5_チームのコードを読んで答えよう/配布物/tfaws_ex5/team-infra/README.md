# team-infra

Web チームの、検証用の Web サーバーを作るコードです。
dev（開発用）と stg（検証用）の2つの環境を、同じコードで作ります。

## 使い方

1. 打つ前に、アカウントを確かめる
   aws sts get-caller-identity
2. state の置き場所を渡して、準備する
   terraform init -backend-config=backend.hcl
3. 環境を選ぶ（dev か stg）
   terraform workspace select dev
4. 環境の値のファイルを渡して、予告を見る
   terraform plan -var-file=envs/dev.tfvars

## チームの決まり

- 手を入れる前に、何も書き換えずに plan を打ち、変更なし（No changes.）を確かめる
- 直すのは、頼まれた1か所だけ。plan で、その1か所だけが変わることを確かめてから apply する
- コンソールで手で変えない。変えたいときは、このコードを直す
- インスタンスの種類を変えるときは、料金が変わるので、チームに相談する
