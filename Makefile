IMAGE_NAME ?= my-odoo
IMAGE_TAG  ?= 18
DOCKERFILE ?= docker/Dockerfile

build:
\tdocker build -f $(DOCKERFILE) -t $(IMAGE_NAME):$(IMAGE_TAG) .

run:
\tdocker run --rm -it --name $(IMAGE_NAME) -p 8069:8069 \
\t  -e DB_HOST=$(DB_HOST) -e DB_USER=$(DB_USER) -e DB_PASSWORD=$(DB_PASSWORD) \
\t  $(IMAGE_NAME):$(IMAGE_TAG)

push:
\t# ví dụ nếu bạn dùng ECR thì login & tag rồi push (xem phần dưới)
\t@echo "Use 'aws ecr get-login-password' then docker push ..."
