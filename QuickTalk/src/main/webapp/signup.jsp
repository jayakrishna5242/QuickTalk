<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>QuickTalk · Sign Up</title>
    
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    
    <!-- Google Fonts - Inter (cleaner than Poppins) -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600&display=swap" rel="stylesheet">
    
    <style>
        body {
            font-family: 'Inter', sans-serif;
            height: 100vh;
            background: #f5f5f5;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0;
        }

        .auth-card {
            background: white;
            border-radius: 24px;
            padding: 40px;
            width: 380px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.05);
        }

        .logo {
            font-size: 28px;
            font-weight: 600;
            color: #1a1a1a;
            letter-spacing: -0.5px;
        }

        .logo span {
            color: #2563eb;
        }

        .subtitle {
            color: #666;
            font-size: 15px;
            margin-top: 8px;
        }

        .form-control {
            height: 48px;
            border: 1.5px solid #eaeaea;
            border-radius: 12px;
            padding: 0 16px;
            font-size: 14px;
            transition: all 0.2s;
        }

        .form-control:focus {
            border-color: #2563eb;
            box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.1);
            outline: none;
        }

        .form-control::placeholder {
            color: #aaa;
            font-weight: 300;
        }

        .btn-primary {
            background: #2563eb;
            border: none;
            height: 48px;
            border-radius: 12px;
            font-weight: 500;
            font-size: 15px;
            transition: all 0.2s;
            margin-top: 8px;
        }

        .btn-primary:hover {
            background: #1d4ed8;
        }

        .btn-primary:active {
            transform: scale(0.98);
        }

        .login-link {
            color: #666;
            font-size: 14px;
        }

        .login-link a {
            color: #2563eb;
            text-decoration: none;
            font-weight: 500;
            margin-left: 4px;
        }

        .login-link a:hover {
            text-decoration: underline;
        }

        /* Remove Bootstrap's default focus glow */
        .btn:focus, .form-control:focus {
            box-shadow: none;
        }
    </style>
</head>
<body>

    <div class="auth-card">
        <div class="text-center mb-4">
            <div class="logo">Quick<span>Talk</span></div>
            <p class="subtitle">Create your account</p>
        </div>

        <form action="RegisterServlet" method="post">
            <div class="mb-3">
                <input type="text" 
                       class="form-control" 
                       name="username"
                       placeholder="Username" 
                       required>
            </div>

            <div class="mb-3">
                <input type="email" 
                       class="form-control" 
                       name="email"
                       placeholder="Email address" 
                       required>
            </div>

            <div class="mb-3">
                <input type="password" 
                       class="form-control" 
                       name="password"
                       placeholder="Password" 
                       required>
            </div>

            <button class="btn btn-primary w-100">Create Account</button>
        </form>

        <div class="text-center mt-4 login-link">
            Already have an account? <a href="login.jsp">Sign in</a>
        </div>
    </div>

</body>
</html>