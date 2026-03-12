# Nginx Log Analyzer

A simple Bash script that analyzes an Nginx access log and prints:

- Top 5 IP addresses by request count
- Top 5 requested paths
- Top 5 HTTP status codes
- Top 5 user agents

## Usage

1. Place your log file as `nginx-access.log` in the project root.
2. Make the script executable:

```bash
chmod +x log_analyzer.sh
```

3. Run the analyzer:

```bash
./log_analyzer.sh
```
## Project

Part of the [DevOps roadmap](https://roadmap.sh/projects/nginx-log-analyser) Nginx log analyzer project.