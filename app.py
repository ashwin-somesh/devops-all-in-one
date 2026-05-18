from flask import Flask
import random
import time

app = Flask(__name__)

# Track metrics using standard Prometheus format
REQUEST_COUNT = 0

@app.route('/')
def home():
    global REQUEST_COUNT
    REQUEST_COUNT += 1
    return {
        "status": "healthy",
        "environment": "production-kubernetes",
        "uptime": f"{int(time.time())} timestamp"
    }

@app.route('/metrics')
def metrics():
    global REQUEST_COUNT
    # Exposing raw text data format required by Prometheus
    return f"# HELP app_requests_total Total number of requests handled\n# TYPE app_requests_total counter\napp_requests_total {REQUEST_COUNT}\n", 200, {'Content-Type': 'text/plain'}

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000)