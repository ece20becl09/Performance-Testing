# Performance Testing

This repository contains JMeter test plans and helper scripts for performance testing.

How to run a test (non-GUI):

```powershell
$env:JAVA_HOME = "d:\\Performanxe Testing Praticse\\jdk-11.0.1"
$env:PATH = "$env:JAVA_HOME\\bin;$env:PATH"
& "d:\\Performanxe Testing Praticse\\apache-jmeter-5.6.3\\bin\\jmeter.bat" -n -t "d:\\Performanxe Testing Praticse\\real_test_starter.jmx" -l results.jtl
```

Notes:
- Large binaries (JDK, full JMeter distribution) are intentionally excluded from the git history.
- Use Git LFS if you need to track large artifacts.
