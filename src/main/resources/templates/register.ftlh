<html>
<head>
    <title>Register</title>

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

        .register-page {
            width: 100%;
            max-width: 420px;
        }

        .register-card {
            background: #ffffff;
            border-radius: 16px;
            box-shadow: 0 20px 50px rgba(28, 39, 76, 0.12);
            padding: 32px;
        }

        .register-title {
            margin: 0 0 8px;
            font-size: 28px;
            font-weight: 700;
            line-height: 1.2;
            color: #1f2a44;
            text-align: center;
        }

        .register-subtitle {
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

        .field-group {
            display: flex;
            flex-direction: column;
            gap: 6px;
        }

        input[type="text"],
        input[type="email"],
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
        input[type="email"]::placeholder,
        input[type="password"]::placeholder {
            color: #9ca3af;
        }

        input[type="text"]:focus,
        input[type="email"]:focus,
        input[type="password"]:focus {
            border-color: #4f46e5;
            box-shadow: 0 0 0 4px rgba(79, 70, 229, 0.12);
        }

        .input-error {
            border-color: #dc2626 !important;
            box-shadow: 0 0 0 4px rgba(220, 38, 38, 0.08) !important;
        }

        .field-error {
            font-size: 12px;
            line-height: 1.4;
            color: #dc2626;
        }

        .form-error {
            margin-bottom: 4px;
            padding: 12px 14px;
            border: 1px solid #fecaca;
            border-radius: 10px;
            background: #fef2f2;
            color: #b91c1c;
            font-size: 13px;
            line-height: 1.5;
        }

        .field-hint {
            font-size: 12px;
            line-height: 1.4;
            color: #6b7280;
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
            .register-card {
                padding: 24px 18px;
                border-radius: 14px;
            }

            .register-title {
                font-size: 24px;
            }
        }
    </style>
</head>
<body>
<div class="register-page">
    <div class="register-card">
        <h1 class="register-title">Create account</h1>
        <p class="register-subtitle">Fill in the form to sign up</p>

        <#if error??>
            <div class="form-error">${error}</div>
        </#if>

        <form action="/register" method="post" >
            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}">

            <div class="field-group">
                <input
                        name="name"
                        type="text"
                        placeholder="name"
                        value="${(userForm.name)!}"
                        class="<#if nameError??>input-error</#if>"
                >
                <div class="field-hint">Nickname: from 2 to 32 symbols</div>
                <#if nameError??>
                    <div class="field-error">${nameError}</div>
                </#if>
            </div>

            <div class="field-group">
                <input
                        name="email"
                        type="email"
                        placeholder="email"
                        value="${(userForm.email)!}"
                        class="<#if emailError??>input-error</#if>"
                >
                <div class="field-hint">Enter a valid and unique email address</div>
                <#if emailError??>
                    <div class="field-error">${emailError}</div>
                </#if>
            </div>

            <div class="field-group">
                <input
                        name="password"
                        type="password"
                        placeholder="password"
                        class="<#if passwordError??>input-error</#if>"
                >
                <div class="field-hint">Password: from 6 to 32 symbols</div>
                <#if passwordError??>
                    <div class="field-error">${passwordError}</div>
                </#if>
            </div>

            <input type="submit" value="sign up">
        </form>

        <div class="auth-link">
            Already have an account? <a href="/login">Sign in</a>
        </div>
    </div>
</div>
</body>
</html>