from flask import Flask

app = Flask(__name__)

@app.route("/")
def home():
    return "hello, py!"  # Use return, not print

if __name__ == "__main__":
    app.run(debug=True)  # Corrected 'name' to '__name__'
