# Jenkins Disaster Recovery: Automated Backup & Restore to AWS S3

## 🎯 Project Overview
This project demonstrates a production-grade Disaster Recovery (DR) solution for Jenkins. By leveraging Bash scripting, AWS CLI, and Cron automation, we ensure that Jenkins configurations and jobs are safely backed up to Amazon S3 and can be restored in minutes following a system failure.

---

## 🏗️ Architecture & Workflow
1. **GitHub**: Source of truth for the backup script.
2. **Jenkins**: CI/CD server hosted on Amazon EC2.
3. **AWS S3**: Durable remote storage for backup archives (`.tar.gz`).
4. **IAM Role**: Secure EC2-to-S3 communication without hardcoded credentials.
5. **Cron**: Automated scheduling for daily backups.

---

## 🛠️ Implementation Steps

### Phase 1: Environment Setup
* **EC2 Instance**: Created an Amazon Linux instance to host Jenkins.
* **Swap Memory**: Configured swap space to ensure Jenkins stability on limited RAM.
* **Security**: Created an **IAM Role** with S3 access and attached it to the EC2 instance.
* **Storage**: Created a globally unique S3 bucket: `jenkins-backup-devang-lg-canada-inc`.

### Phase 2: Installation & Configuration
* **Jenkins**: Installed and configured the Dashboard with necessary plugins.
* **AWS CLI**: Installed on EC2 to facilitate data transfer to S3.
* **Credentials**: Secured the initial admin password and set up user access.

### Phase 3: Automation (The Backup)
* **Scripting**: Developed `backup.sh` to compress `/var/lib/jenkins` and upload it to S3 with a timestamp.
* **Scheduling**: Configured **Crontab** to execute the backup daily at **2:30 AM**.
  ```bash
  30 2 * * * /home/ec2-user/backup.sh >> /home/ec2-user/backup.log 2>&1
  ```

### Phase 4: Disaster Recovery (The Restore)
To simulate a disaster, Jenkins data was deleted and then restored using the following sequence:
1. **Stop Jenkins**: `sudo systemctl stop jenkins`
2. **Download Archive**: `aws s3 cp s3://[BUCKET_NAME]/[FILENAME].tar.gz .`
3. **Extract**: `sudo tar -xzvf [FILENAME].tar.gz -C /`
4. **Permissions**: `sudo chown -R jenkins:jenkins /var/lib/jenkins`
5. **Restart**: `sudo systemctl start jenkins`

---

## 🎯 Final Results
✔ **Zero Data Loss**: All jobs and configs recovered successfully.  
✔ **Automated**: No manual intervention required for daily backups.  
✔ **Secure**: No AWS keys stored in code; handled by IAM Roles.

---

## 🧰 Technologies Used

* Jenkins
* AWS EC2
* AWS S3
* IAM Roles
* Bash Scripting
* Linux
* Cron Jobs
* AWS CLI

---

## 📂 Project Structure

```bash
.
├── backup.sh
├── README.md
```

---

## 🚀 Key Features

* Automated Jenkins backup to AWS S3
* Disaster recovery restoration workflow
* Timestamp-based backup versioning
* IAM Role-based secure AWS authentication
* Scheduled backup automation using Cron
* Production-style operational workflow

---

## 🔮 Future Improvements

* Add backup retention policy
* Integrate CloudWatch monitoring
* Add email notification for backup status
* Automate restore validation testing
* Dockerize Jenkins deployment
