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
