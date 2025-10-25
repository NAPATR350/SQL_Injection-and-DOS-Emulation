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
