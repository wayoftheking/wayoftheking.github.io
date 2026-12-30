import http.server,re
class H(http.server.SimpleHTTPRequestHandler):
    def do_POST(s):
        n=re.sub(r'[^a-z0-9.]','',s.path.split('/')[-1]);open(n,'wb').write(s.rfile.read(int(s.headers['content-length'])));s.send_response(204);s.end_headers()
    def log_message(s,*a):pass
http.server.ThreadingHTTPServer(('127.0.0.1',4555),H).serve_forever()
