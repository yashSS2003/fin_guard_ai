# 1. Start from the official lightweight Python 3.11 image (matches runtime.txt)
FROM python:3.11-slim

# 2. All following commands run inside /app in the container
WORKDIR /app

# 3. Copy only requirements first, so Docker can cache the installed packages
#    and skip reinstalling them when only the app code changes
COPY requirements.txt .

# 4. Install the Python dependencies (--no-cache-dir keeps the image smaller)
RUN pip install --no-cache-dir -r requirements.txt

# 5. Copy the rest of the project (files listed in .dockerignore are skipped)
COPY . .

# 6. Document that the Streamlit app listens on port 8501
EXPOSE 8501

# 7. Start the Streamlit app. 0.0.0.0 makes it reachable from outside the container
CMD ["streamlit", "run", "app.py", "--server.port=8501", "--server.address=0.0.0.0", "--server.headless=true"]
