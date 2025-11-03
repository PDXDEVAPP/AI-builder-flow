# Deployment Guide

## Docker Deployment

### Using Docker Compose (Recommended)

```bash
# 1. Configure environment
cp .env.example .env
# Edit .env with your settings

# 2. Start services
docker-compose up -d

# 3. Check status
docker-compose ps

# 4. View logs
docker-compose logs -f backend

# 5. Stop services
docker-compose down
```

## Cloud Deployment

### Heroku

```bash
# Install Heroku CLI
# https://devcenter.heroku.com/articles/heroku-cli

# Login
heroku login

# Create app
heroku create ai-builder-flow

# Set environment variables
heroku config:set OPENAI_API_KEY=sk-...

# Deploy
git push heroku main

# Open app
heroku open
```

### AWS (EC2)

```bash
# 1. Launch EC2 instance (Ubuntu 22.04)
# 2. SSH into instance
ssh -i key.pem ubuntu@your-ip

# 3. Install dependencies
sudo apt update
sudo apt install -y python3-pip docker.io docker-compose

# 4. Clone project
git clone your-repo
cd AI-Builder-Flow

# 5. Start with Docker
docker-compose up -d

# 6. Configure nginx (optional)
sudo apt install nginx
# Configure reverse proxy
```

### DigitalOcean App Platform

```bash
# 1. Connect GitHub repository
# 2. Configure environment variables in dashboard
# 3. Deploy automatically on push
```

## Production Checklist

- [ ] Set strong SECRET_KEY in .env
- [ ] Configure proper CORS_ORIGINS
- [ ] Enable HTTPS/SSL
- [ ] Set up database backups
- [ ] Configure monitoring (Sentry, DataDog)
- [ ] Set up logging aggregation
- [ ] Enable rate limiting
- [ ] Configure firewall rules
- [ ] Set up domain name
- [ ] Configure CDN (optional)

## Monitoring

### Health Check Endpoint

```bash
curl https://your-domain.com/health
```

### Metrics

```bash
curl https://your-domain.com/api/analytics
```

## Scaling

### Horizontal Scaling

```yaml
# docker-compose.yml
services:
  backend:
    deploy:
      replicas: 3
```

### Load Balancing

Use nginx or cloud load balancer to distribute traffic across backend instances.
