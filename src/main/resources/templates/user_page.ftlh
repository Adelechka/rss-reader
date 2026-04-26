<!doctype html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, user-scalable=no, initial-scale=1.0, maximum-scale=1.0, minimum-scale=1.0">
    <meta http-equiv="X-UA-Compatible" content="ie=edge">
    <title>Users</title>

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            min-height: 100vh;
            padding: 32px 20px;
            font-family: Arial, sans-serif;
            background: linear-gradient(135deg, #f4f7fb 0%, #e9eef7 100%);
            color: #1f2937;
        }

        .users-page {
            width: 100%;
            max-width: 860px;
            margin: 0 auto;
        }

        .users-card {
            background: #ffffff;
            border-radius: 16px;
            box-shadow: 0 20px 50px rgba(28, 39, 76, 0.12);
            padding: 32px;
        }

        .users-title {
            margin: 0 0 8px;
            font-size: 28px;
            font-weight: 700;
            line-height: 1.2;
            color: #1f2a44;
        }

        .users-subtitle {
            margin: 0 0 24px;
            font-size: 14px;
            line-height: 1.5;
            color: #6b7280;
        }

        .users-list {
            list-style: none;
            padding: 0;
            margin: 0;
            display: flex;
            flex-direction: column;
            gap: 12px;
        }

        .users-list li {
            padding: 14px 16px;
            border: 1px solid #e5e7eb;
            border-radius: 12px;
            background: #f9fafb;
            font-size: 14px;
            line-height: 1.5;
            color: #374151;
            word-break: break-word;
        }

        .empty-state {
            padding: 18px;
            border: 1px dashed #d6dbe6;
            border-radius: 12px;
            background: #f9fafb;
            font-size: 14px;
            line-height: 1.5;
            color: #6b7280;
            text-align: center;
        }

        @media (max-width: 640px) {
            body {
                padding: 20px 14px;
            }

            .users-card {
                padding: 24px 18px;
                border-radius: 14px;
            }

            .users-title {
                font-size: 24px;
            }
        }
    </style>
</head>
<body>
<div class="users-page">
    <div class="users-card">
        <h1 class="users-title">User page ! =)</h1>
        <p class="users-subtitle">List of registered users</p>

        <#if userList?? && (userList?size > 0)>
            <ul class="users-list">
                <#list userList as user>
                    <li>${user}</li>
                </#list>
            </ul>
        <#else>
            <div class="empty-state">No users found.</div>
        </#if>

        <br/>
    </div>
</div>
</body>
</html>