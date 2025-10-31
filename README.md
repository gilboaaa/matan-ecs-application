# ECS + ALB + Prometheus (Fargate)

## דרישות
- AWS CLI, Terraform 1.6+
- ECR עם שני רפוזיטוריז: `ecs-express`, `prom`
- VPC קיים עם 2×AZ: תתי-רשתות ציבוריות (ל-ALB) ופרטיות (ל-ECS)

## בניית תמונות ודחיפה ל-ECR
```bash
# לוגין ל-ECR
REGION=il-central-1
ACCOUNT_ID=123456789012
aws ecr get-login-password --region $REGION \
 | docker login --username AWS --password-stdin $ACCOUNT_ID.dkr.ecr.$REGION.amazonaws.com

# אפליקציה
cd app
docker build -t ecs-express:latest .
docker tag ecs-express:latest $ACCOUNT_ID.dkr.ecr.$REGION.amazonaws.com/ecs-express:latest
docker push $ACCOUNT_ID.dkr.ecr.$REGION.amazonaws.com/ecs-express:latest
cd ..

# Prometheus
cd prometheus
docker build -t prom:latest .
docker tag prom:latest $ACCOUNT_ID.dkr.ecr.$REGION.amazonaws.com/prom:latest
docker push $ACCOUNT_ID.dkr.ecr.$REGION.amazonaws.com/prom:latest
cd ..
