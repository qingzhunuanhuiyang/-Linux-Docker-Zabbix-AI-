from flask import Flask, request, jsonify
import requests
import os

app = Flask(__name__)

API_KEY = os.getenv("ZHIPU_API_KEY", "")
URL = "https://open.bigmodel.cn/api/paas/v4/chat/completions"
MODEL = "glm-4-flash"


@app.route("/api/hello")
def hello():
    return jsonify({"msg": "后端正常，反向代理成功"})


@app.route("/api/chat", methods=["POST"])
def chat():
    data = request.get_json()
    user_msg = data.get("message", "").strip()
    if not user_msg:
        return jsonify({"reply": "请输入消息！"}), 400

    headers = {
        "Authorization": f"Bearer {API_KEY}",
        "Content-Type": "application/json"
    }
    payload = {
        "model": MODEL,
        "messages": [
            {"role": "user", "content": user_msg}
        ]
    }

    try:
        resp = requests.post(URL, headers=headers, json=payload, timeout=30)
        res = resp.json()
        if "choices" in res:
            reply = res["choices"][0]["message"]["content"]
        else:
            reply = f"返回异常：{res}"
    except Exception as e:
        reply = f"请求失败：{str(e)}"

    return jsonify({"reply": reply})


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=8000)
