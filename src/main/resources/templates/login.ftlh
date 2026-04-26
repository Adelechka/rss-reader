<html>
<head>
    <title>Login</title>

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 24px;
            font-family: Arial, sans-serif;
            background: linear-gradient(135deg, #f4f7fb 0%, #e9eef7 100%);
        }

        .login-page {
            width: 100%;
            max-width: 420px;
        }

        .login-card {
            background: #ffffff;
            border-radius: 16px;
            box-shadow: 0 20px 50px rgba(28, 39, 76, 0.12);
            padding: 32px;
        }

        .login-title {
            margin: 0 0 8px;
            font-size: 28px;
            font-weight: 700;
            line-height: 1.2;
            color: #1f2a44;
            text-align: center;
        }

        .login-subtitle {
            margin: 0 0 24px;
            font-size: 14px;
            line-height: 1.5;
            color: #6b7280;
            text-align: center;
        }

        form {
            display: flex;
            flex-direction: column;
            gap: 16px;
        }

        input[type="text"],
        input[type="password"] {
            width: 100%;
            height: 48px;
            padding: 0 14px;
            border: 1px solid #d6dbe6;
            border-radius: 10px;
            background: #ffffff;
            font-size: 14px;
            color: #1f2937;
            outline: none;
            transition: border-color 0.2s ease, box-shadow 0.2s ease;
        }

        input[type="text"]::placeholder,
        input[type="password"]::placeholder {
            color: #9ca3af;
        }

        input[type="text"]:focus,
        input[type="password"]:focus {
            border-color: #4f46e5;
            box-shadow: 0 0 0 4px rgba(79, 70, 229, 0.12);
        }

        .remember-row {
            display: flex;
            align-items: center;
            gap: 10px;
            font-size: 14px;
            color: #374151;
        }

        .remember-row input[type="checkbox"] {
            width: 16px;
            height: 16px;
            margin: 0;
            accent-color: #4f46e5;
        }

        input[type="submit"] {
            width: 100%;
            height: 48px;
            border: none;
            border-radius: 10px;
            background: #4f46e5;
            color: #ffffff;
            font-size: 15px;
            font-weight: 600;
            cursor: pointer;
            transition: background 0.2s ease, transform 0.2s ease;
        }

        input[type="submit"]:hover {
            background: #4338ca;
        }

        input[type="submit"]:active {
            transform: translateY(1px);
        }

        .auth-link {
            margin-top: 18px;
            text-align: center;
            font-size: 14px;
            color: #6b7280;
        }

        .auth-link a {
            color: #4f46e5;
            text-decoration: none;
            font-weight: 600;
        }

        .auth-link a:hover {
            text-decoration: underline;
        }

        @media (max-width: 480px) {
            .login-card {
                padding: 24px 18px;
                border-radius: 14px;
            }

            .login-title {
                font-size: 24px;
            }
        }
    </style>
</head>
<body>
<div class="login-page">
    <div class="login-card">
        <h1 class="login-title">Welcome back</h1>
        <p class="login-subtitle">Sign in to continue</p>

        <form action="/login" method="post">
            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}">
            <input name="email" type="text" placeholder="email">
            <input name="password" type="password" placeholder="password">
            <label class="remember-row">
                <input type="checkbox" name="remember-me">Remember me
            </label>
            <input type="submit" value="login">
        </form>

        <div class="auth-link">
            Don’t have an account? <a href="/register">Sign up</a>
        </div>
    </div>
</div>
</body>
</html>