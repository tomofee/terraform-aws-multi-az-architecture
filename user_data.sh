#!/bin/bash
yum update -y
amazon-linux-extras enable nginx1
yum install -y nginx
yum install -y amazon-cloudwatch-agent

cat <<EOF > /opt/aws/amazon-cloudwatch-agent/etc/amazon-cloudwatch-agent.json
{
  "logs": {
    "logs_collected": {
      "files": {
        "collect_list": [
          {
            "file_path": "/var/log/nginx/access.log",
            "log_group_name": "/${project}/nginx/access",
            "log_stream_name": "{instance_id}-nginx-access"
          },
          {
            "file_path": "/var/log/nginx/error.log",
            "log_group_name": "/${project}/nginx/error",
            "log_stream_name": "{instance_id}-nginx-error"
          },
          {
            "file_path": "/var/log/messages",
            "log_group_name": "/${project}/system",
            "log_stream_name": "{instance_id}-system"
          }
        ]
      }
    }
  }
}
EOF

systemctl enable amazon-cloudwatch-agent
systemctl start amazon-cloudwatch-agent

# Simple Web Page
echo "<h1>Welcome to the App Server</h1>" > /usr/share/nginx/html/index.html

systemctl enable nginx
systemctl start nginx
