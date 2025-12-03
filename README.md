# Takib's Blog - Django Blog Application

A simple Django blog application with posts and comments functionality.

## Features

- Create and view blog posts
- Comment system
- Admin interface
- Responsive design

## Local Development

1. Clone the repository
2. Create a virtual environment:
   ```
   python -m venv env
   ```
3. Activate the virtual environment:
   ```
   # Windows
   env\Scripts\activate
   
   # Linux/Mac
   source env/bin/activate
   ```
4. Install dependencies:
   ```
   pip install -r requirements.txt
   ```
5. Navigate to the project directory:
   ```
   cd blogged
   ```
6. Run migrations:
   ```
   python manage.py migrate
   ```
7. Create a superuser (optional):
   ```
   python manage.py createsuperuser
   ```
8. Run the development server:
   ```
   python manage.py runserver
   ```

## Deployment to Render.com

### Prerequisites
- A GitHub account
- A Render.com account (free tier available)

### Steps

1. **Push your code to GitHub:**
   ```bash
   git init
   git add .
   git commit -m "Initial commit"
   git branch -M main
   git remote add origin https://github.com/yourusername/your-repo-name.git
   git push -u origin main
   ```

2. **Create a new Web Service on Render:**
   - Go to [Render.com](https://render.com) and sign up/login
   - Click "New +" and select "Web Service"
   - Connect your GitHub repository
   - Choose the repository containing your Django project

3. **Configure the service:**
   - **Name:** Choose a name for your service
   - **Environment:** Python 3
   - **Build Command:** `./build.sh`
   - **Start Command:** `cd blogged && gunicorn blogged.wsgi:application`
   - **Instance Type:** Free (or paid if you prefer)

4. **Add Environment Variables:**
   In the Render dashboard, go to your service settings and add:
   - `SECRET_KEY`: Generate a new secret key for production
   - `DEBUG`: Set to `False`
   - `DATABASE_URL`: (Will be automatically set if you add a database)

5. **Optional - Add PostgreSQL Database:**
   - In Render dashboard, create a new PostgreSQL database
   - Copy the database URL and add it as `DATABASE_URL` environment variable

6. **Deploy:**
   - Click "Create Web Service"
   - Render will automatically deploy your application

### Alternative Deployment Options

#### Heroku
1. Install Heroku CLI
2. Login to Heroku: `heroku login`
3. Create app: `heroku create your-app-name`
4. Add PostgreSQL: `heroku addons:create heroku-postgresql:hobby-dev`
5. Set environment variables:
   ```
   heroku config:set SECRET_KEY=your-secret-key
   heroku config:set DEBUG=False
   ```
6. Deploy: `git push heroku main`

#### Railway
1. Connect your GitHub repository to Railway
2. Add environment variables in Railway dashboard
3. Railway will auto-deploy on git pushes

## Environment Variables

For production deployment, set these environment variables:

- `SECRET_KEY`: Django secret key (generate a new one for production)
- `DEBUG`: Set to `False` for production
- `DATABASE_URL`: Database connection string (if using external database)

## Project Structure

```
blogged/
├── blog/                 # Main blog application
│   ├── models.py        # Database models (Post, Comments)
│   ├── views.py         # View functions
│   ├── forms.py         # Django forms
│   ├── urls.py          # URL patterns
│   └── templates/       # HTML templates
├── blogged/             # Project settings
│   ├── settings.py      # Django settings
│   ├── urls.py          # Main URL configuration
│   └── wsgi.py          # WSGI configuration
└── manage.py            # Django management script
```

## Security Notes

- Never commit your actual `SECRET_KEY` to version control
- Always set `DEBUG = False` in production
- Use environment variables for sensitive configuration
- Consider using a proper database (PostgreSQL) for production instead of SQLite

## Support

For issues or questions, please create an issue in the GitHub repository.