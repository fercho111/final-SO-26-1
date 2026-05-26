aws ecr get-login-password --region us-east-2 | docker login --username AWS --password-stdin 437629396318.dkr.ecr.us-east-2.amazonaws.com
 
aws ecr create-repository --repository-name final-so-lambda-jfgb  --region us-east-2

docker build --platform linux/amd64 --provenance=false -t final-so-lambda-jfgb:latest .

docker tag final-so-lambda-jfgb:latest 437629396318.dkr.ecr.us-east-2.amazonaws.com/final-so-lambda-jfgb:latest

docker push 437629396318.dkr.ecr.us-east-2.amazonaws.com/final-so-lambda-jfgb:latest