from flask import Flask
app = Flask(__name__)

@app.route("/api/hello")
def hello():
    return "✅ Python后端：反向代理成功！\n"

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=8000)
