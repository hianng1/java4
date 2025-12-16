<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Login</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #1a252f; display: flex; align-items: center; height: 100vh; }
        .login-card { background: #2c3e50; color: white; padding: 30px; border-radius: 10px; width: 400px; margin: auto; }
    </style>
</head>
<body>
    <div class="login-card shadow">
        <h3 class="text-center">ĐĂNG NHẬP</h3>
        <p class="text-danger text-center">${message}</p>
        <form action="/user/login" method="post">
            <div class="mb-3">
                <label>UserID:</label>
                <input type="text" name="id" class="form-control" required>
            </div>
            <div class="mb-3">
                <label>Password:</label>
                <input type="password" name="password" class="form-control" required>
            </div>
            <button class="btn btn-primary w-100">Login</button>
        </form>
    </div>
</body>
</html>