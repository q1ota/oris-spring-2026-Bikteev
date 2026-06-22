<!DOCTYPE html>
<html>
<head>
    <title>Joke Page</title>
    <style>
        body { font-family: sans-serif; background: #f0f2f5; text-align: center; padding-top: 50px; }
        .card { background: white; padding: 20px; border-radius: 10px; display: inline-block; box-shadow: 0 4px 8px rgba(0,0,0,0.1); }
        h1 { color: #2c3e50; }
        p { font-style: italic; color: #34495e; max-width: 400px; }
    </style>
</head>
<body>
    <div class="card">
        <h1>Привет, ${name}!</h1>
        <hr>
        <p>${joke}</p>
    </div>
</body>
</html>