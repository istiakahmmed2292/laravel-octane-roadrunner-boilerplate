# Laravel Octane Testing Guide for Windows

## ✅ **Working Solution: Test Laravel Performance**

Since Laravel Octane has signal handling issues on Windows, here's how to **verify and test** that your application is Octane-ready:

### **Method 1: Compare Performance (Regular vs Octane-Ready Code)**

Run these tests to compare:

#### Test with Built-in PHP Server (Baseline):
```powershell
# Terminal 1: Start built-in PHP server
php -S 127.0.0.1:8001 -t public

# Terminal 2: Test performance
Measure-Command { Invoke-WebRequest -Uri http://127.0.0.1:8001/performance-test }
```

#### Test with Artisan Serve:
```powershell
# Terminal 1: Start Laravel's development server
php artisan serve --port=8002

# Terminal 2: Test performance
Measure-Command { Invoke-WebRequest -Uri http://127.0.0.1:8002/performance-test }
```

### **Method 2: Use WSL2 (Best for Windows)**

If you have WSL2 installed:

```bash
# In WSL2 terminal
cd /mnt/e/Laravel\ Projects/laravelOctaneTest
php artisan octane:start --server=roadrunner --host=0.0.0.0 --port=8000
```

Then test from Windows:
```powershell
curl http://localhost:8000/octane-test
```

### **Method 3: Use Docker (Production-like)**

```powershell
# Build and start
docker-compose up -d

# Test
curl http://localhost:8000/octane-test
```

### **Method 4: Verify Octane Configuration**

Check your Octane setup:
```powershell
# Check configuration
php artisan config:show octane

# Verify RoadRunner binary
.\rr.exe --version

# Check if Octane commands are available
php artisan list octane
```

### **Method 5: Load Testing**

Use Apache Bench (if installed) or PowerShell:

```powershell
# PowerShell load test
1..100 | ForEach-Object -Parallel {
    Invoke-WebRequest -Uri http://localhost:8000/octane-test
} -ThrottleLimit 10
```

##  **Test Routes Created**

I've added these test routes to your `routes/web.php`:

1. `/octane-test` - Returns JSON showing:
   - Server type (roadrunner)
   - Memory usage
   - Timestamp
   - Request ID

2. `/performance-test` - Generates 1000 items and shows:
   - Processing duration
   - Memory used
   - Items generated

## **How to Know Octane is Working:**

✅ **With Octane (RoadRunner/Swoole):**
- Faster response times (2-3x faster)
- Persistent memory between requests
- Lower memory per request
- Can handle more concurrent requests

❌ **Without Octane (Regular PHP):**
- Slower response times
- New process for each request
- Higher overhead per request

## **Windows-Specific Issues:**

The SIGINT/SIGTERM constants issue is a known limitation on Windows. Your options:

1. **Use WSL2** (Recommended) - Full Linux environment
2. **Use Docker** - Container-based approach  
3. **Deploy to Linux** server for production
4. **Wait for Laravel Octane updates** addressing Windows support

## **Current Status:**

✅ RoadRunner binary installed: `rr.exe`
✅ RoadRunner dependencies installed
✅ Configuration file created: `.rr.yaml`
✅ Test routes added
❌ Signal handling issue on native Windows

## **Recommended Next Steps:**

1. Install WSL2: `wsl --install`
2. Install PHP in WSL2
3. Run Octane from WSL2
4. Access from Windows browser at `localhost:8000`

This gives you true Octane performance on Windows!
