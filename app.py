"""CS 140 - Study Session Planner (premade starter app).

The `recommend()` function is the exact function students warm up with.
Routes read the form value, cast it, call the function, and render the
template — that is the whole lesson.
"""

from flask import Flask, render_template, request

app = Flask(__name__)


def recommend(minutes):
    """Return a study recommendation for a given number of minutes."""
    if minutes >= 25:
        return "Focused study block"
    return "Review one concept"


@app.route("/")
def index():
    minutes = request.args.get("minutes")
    result = recommend(int(minutes)) if minutes and minutes.isdigit() else None
    return render_template("index.html", recommendation=result)


if __name__ == "__main__":
    # host="0.0.0.0" so the container binds outside localhost;
    # use_reloader=False avoids the reloader misbehaving in containers.
    app.run(host="0.0.0.0", port=5000, debug=True, use_reloader=False)