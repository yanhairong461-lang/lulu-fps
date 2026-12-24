@echo off
cd /d "%~dp0"
start "" "http://127.0.0.1:8080/index.html"
where python >nul 2>nul
if %errorlevel%==0 (
  python -m http.server 8080
  goto :eof
)
where py >nul 2>nul
if %errorlevel%==0 (
  py -m http.server 8080
  goto :eof
)
where node >nul 2>nul
if %errorlevel%==0 (
  node -e "const http=require('http'),fs=require('fs'),path=require('path'),r=process.cwd(),m={'.html':'text/html; charset=utf-8','.js':'application/javascript','.glb':'model/gltf-binary'};http.createServer((q,s)=>{let u=decodeURIComponent((q.url||'/').split('?')[0]);if(u==='/')u='/index.html';const f=path.normalize(path.join(r,u));fs.readFile(f,(e,d)=>{if(e){s.writeHead(404);s.end();return;}s.writeHead(200,{'Content-Type':m[path.extname(f).toLowerCase()]||'application/octet-stream'});s.end(d);});}).listen(8080,'127.0.0.1',()=>console.log('Server running on http://127.0.0.1:8080/index.html'));"
  goto :eof
)
echo Please install Python or Node.js to run the local server.
pause
