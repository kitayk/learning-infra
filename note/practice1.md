# 問題1

1. 作られるリソース  
   S3バケット
2. 主な設定  
   名前: reports  
   公開の範囲: プライベート  
   public access block
3. 作られる順番  
   S3→versioning→access_block
4. 消される順番  
   access_block→versioning→S3

# 問題2

1. 作られるリソース  
   セキュリティグループ
2. 主な設定  
   名前: web  
   公開の範囲:
   httpは203.0.113.0-255からのhttp通信　　
3. 作られる順番  
   セキュリティグループができてからその設定
4. 消される順番  
   access_block→versioning→S3
   設定を消してからセキュリティグループ

# 問題3

1. 作られるリソース  
   S3
2. 主な設定  
   名前: index、notice
   公開の範囲: 不明　　
3. 作られる順番  
   site→index→notice
4. 消される順番  
   access_block→versioning→S3

# 問題4

インデント  
アクセスキーとシークレットキーが直打ち  
sshの公開範囲が全体公開になっている
