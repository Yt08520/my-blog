@echo off
chcp 65001 >nul
cd /d D:\my-blog
hugo
if %errorlevel% neq 0 (
  echo 构建失败，请检查文章格式！
  pause
  exit /b
)
git add .
git commit -m "update blog"
git pull --rebase origin main
git push origin main
pause