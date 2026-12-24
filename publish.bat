@echo off
chcp 65001 >nul
cd /d D:\my-blog
git add .
git commit -m "new post"
git pull --rebase origin main
git push origin main
pause