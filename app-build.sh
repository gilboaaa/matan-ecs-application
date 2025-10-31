REGION=il-central-1
ACCOUNT_ID=$(aws sts get-caller-identity --query Account --output text --region $REGION)
cd app
docker build -t ecs-express:latest .
docker tag ecs-express:latest $ACCOUNT_ID.dkr.ecr.$REGION.amazonaws.com/ecs-express:latest
docker push $ACCOUNT_ID.dkr.ecr.$REGION.amazonaws.com/ecs-express:latest
cd ..