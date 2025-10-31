REGION=il-central-1
ACCOUNT_ID=$(aws sts get-caller-identity --query Account --output text --region $REGION)
cd prometheus
docker build -t prom:latest .
docker tag prom:latest $ACCOUNT_ID.dkr.ecr.$REGION.amazonaws.com/prom:latest
docker push $ACCOUNT_ID.dkr.ecr.$REGION.amazonaws.com/prom:latest
cd ..
