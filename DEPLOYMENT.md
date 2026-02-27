# MKHONDO ISMS - Live Server Deployment Guide

## 🚀 Deployment Options

Choose one of these hosting platforms:

### Option 1: Render.com (Recommended - FREE)
### Option 2: Railway.app (FREE)
### Option 3: Heroku (Paid)
### Option 4: VPS (DigitalOcean, AWS, Azure)

---

## 🎯 Option 1: Deploy on Render.com (FREE)

### Step 1: Create Account
1. Go to https://render.com
2. Sign up with GitHub or email
3. Verify your account

### Step 2: Push Code to GitHub
```bash
# Create a new repository on GitHub
# Then push your code:
git init
git add .
git commit -m "Initial commit - Mkhondo ISMS"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/mkhondo-isms.git
git push -u origin main
```

### Step 3: Deploy PostgreSQL Database
1. In Render Dashboard, click "New +" → "PostgreSQL"
2. Name: `mkhondo-db`
3. Region: Choose closest to South Africa (EU)
4. Plan: Free ($0/month)
5. Click "Create Database"
6. **Copy the Internal Database URL** (you'll need it)

### Step 4: Deploy Backend API
1. Click "New +" → "Web Service"
2. Connect your GitHub repository
3. Configure:
   - **Name**: `mkhondo-api`
   - **Environment**: Node
   - **Build Command**: `cd backend && npm install`
   - **Start Command**: `cd backend && npm start`
   - **Plan**: Free

4. Add Environment Variables:
   ```
   NODE_ENV=production
   PORT=10000
   DATABASE_URL=postgresql://... (paste from Step 3)
   JWT_SECRET=your_super_secret_key_here_min_32_chars
   JWT_EXPIRES_IN=7d
   ```

5. Click "Create Web Service"

### Step 5: Deploy Frontend
1. Click "New +" → "Static Site"
2. Connect your GitHub repository
3. Configure:
   - **Name**: `mkhondo-isms`
   - **Build Command**: `cd frontend && npm install && npm run build`
   - **Publish Directory**: `frontend/build`
   - **Plan**: Free

4. Add Environment Variable:
   ```
   REACT_APP_API_URL=https://mkhondo-api.onrender.com/api
   ```

5. Click "Create Static Site"

### Step 6: Update CORS
In `backend/src/index.js`, update the CORS origin:
```javascript
const corsOptions = {
  origin: 'https://mkhondo-isms.onrender.com', // Your frontend URL
  credentials: true
};
```

### Step 7: Deploy & Test
- Backend URL: `https://mkhondo-api.onrender.com`
- Frontend URL: `https://mkhondo-isms.onrender.com`

---

## 🚂 Option 2: Deploy on Railway.app (FREE)

### Step 1: Setup
1. Go to https://railway.app
2. Login with GitHub
3. Click "New Project" → "Deploy from GitHub repo"

### Step 2: Add PostgreSQL
1. Click "New" → "Database" → "Add PostgreSQL"
2. Railway creates database automatically

### Step 3: Deploy Backend
1. Add your GitHub repo
2. Set environment variables in Railway dashboard:
   ```
   NODE_ENV=production
   PORT=3000
   DATABASE_URL=${{Postgres.DATABASE_URL}}
   JWT_SECRET=your_secret_key_here
   ```

### Step 4: Deploy Frontend
1. Add new service → "Static Site"
2. Set build command: `cd frontend && npm install && npm run build`
3. Set environment: `REACT_APP_API_URL=${{backend.URL}}/api`

---

## 🌐 Option 3: Deploy on VPS (DigitalOcean/AWS/Azure)

### Requirements
- Ubuntu 20.04+ server
- Domain name (optional)
- SSL certificate (Let's Encrypt)

### Step 1: Server Setup
```bash
# SSH into your server
ssh root@your-server-ip

# Update system
apt update && apt upgrade -y

# Install Node.js 18
curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash -
apt-get install -y nodejs

# Install PostgreSQL
apt install postgresql postgresql-contrib -y

# Install Nginx
apt install nginx -y

# Install PM2
npm install -g pm2
```

### Step 2: Database Setup
```bash
# Switch to postgres user
sudo -u postgres psql

# Create database
CREATE DATABASE mkhondo_isms;
CREATE USER mkhondo_user WITH PASSWORD 'your_secure_password';
GRANT ALL PRIVILEGES ON DATABASE mkhondo_isms TO mkhondo_user;
\q
```

### Step 3: Upload Code
```bash
# On your local machine, create deployment package
zip -r mkhondo-isms.zip backend/ frontend/ database.sql

# Upload to server
scp mkhondo-isms.zip root@your-server-ip:/var/www/

# On server
cd /var/www
unzip mkhondo-isms.zip
```

### Step 4: Backend Setup
```bash
cd /var/www/backend
npm install

# Create .env file
cat > .env << EOF
NODE_ENV=production
PORT=5000
DB_HOST=localhost
DB_PORT=5432
DB_NAME=mkhondo_isms
DB_USER=mkhondo_user
DB_PASSWORD=your_secure_password
JWT_SECRET=your_super_secret_key_min_32_characters
JWT_EXPIRES_IN=7d
EOF

# Run database migrations
psql -U mkhondo_user -d mkhondo_isms -f /var/www/database.sql

# Start with PM2
pm2 start src/index.js --name "mkhondo-api"
pm2 save
pm2 startup
```

### Step 5: Frontend Setup
```bash
cd /var/www/frontend
npm install

# Create .env.production
echo "REACT_APP_API_URL=http://your-server-ip:5000/api" > .env.production

# Build
npm run build

# Move build to nginx
cp -r build/* /var/www/html/
```

### Step 6: Nginx Configuration
```bash
cat > /etc/nginx/sites-available/mkhondo-isms << 'EOF'
server {
    listen 80;
    server_name your-domain.com;

    location / {
        root /var/www/html;
        try_files $uri /index.html;
    }

    location /api {
        proxy_pass http://localhost:5000;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host $host;
        proxy_cache_bypass $http_upgrade;
    }
}
EOF

ln -s /etc/nginx/sites-available/mkhondo-isms /etc/nginx/sites-enabled/
nginx -t
systemctl restart nginx
```

### Step 7: SSL (Let's Encrypt)
```bash
apt install certbot python3-certbot-nginx -y
certbot --nginx -d your-domain.com
```

---

## 📋 Deployment Checklist

### Pre-Deployment
- [ ] Code pushed to GitHub
- [ ] Environment variables configured
- [ ] Database created and migrated
- [ ] CORS origins updated
- [ ] API URLs configured in frontend

### Post-Deployment
- [ ] Backend health check: `https://your-api.com/health`
- [ ] Frontend loads without errors
- [ ] Login works with test credentials
- [ ] Database connections active
- [ ] File uploads working
- [ ] Email notifications configured (optional)

---

## 🔧 Environment Variables Template

### Backend (.env)
```env
NODE_ENV=production
PORT=5000
DB_HOST=your-db-host
DB_PORT=5432
DB_NAME=mkhondo_isms
DB_USER=your-db-user
DB_PASSWORD=your-db-password
JWT_SECRET=your-super-secret-jwt-key-min-32-chars
JWT_EXPIRES_IN=7d
SMTP_HOST=smtp.gmail.com
SMTP_PORT=587
SMTP_USER=your-email@gmail.com
SMTP_PASS=your-app-password
```

### Frontend (.env.production)
```env
REACT_APP_API_URL=https://your-backend-url.com/api
REACT_APP_NAME=Mkhondo ISMS
```

---

## 🆘 Troubleshooting

### "Cannot connect to database"
- Check DATABASE_URL format
- Verify firewall rules allow connections
- Ensure PostgreSQL is running: `sudo service postgresql status`

### "CORS errors"
- Update CORS origin in backend to match frontend URL
- Include `https://` in origin URL

### "Build fails"
- Check Node.js version (need v18+)
- Clear npm cache: `npm cache clean --force`
- Delete node_modules and reinstall

### "PM2 process stops"
- Check logs: `pm2 logs mkhondo-api`
- Ensure PORT is not in use: `lsof -i :5000`
- Restart: `pm2 restart mkhondo-api`

---

## 📞 Support

If you need help deploying:
1. Check platform documentation (Render/Railway docs)
2. Review application logs in dashboard
3. Test API endpoints with Postman/curl
4. Verify environment variables are set correctly

**Your Mkhondo ISMS is now ready for live deployment!** 🚀
