<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${post.title}</title>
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
            line-height: 1.6;
        }

        .post-container {
            width: 100%;
            max-width: 860px;
            margin: 0 auto;
        }

        .post-card {
            background: #ffffff;
            border-radius: 16px;
            box-shadow: 0 20px 50px rgba(28, 39, 76, 0.12);
            padding: 40px;
        }

        .post-title {
            margin: 0 0 20px;
            font-size: 32px;
            font-weight: 700;
            line-height: 1.2;
            color: #1f2a44;
        }

        .post-description {
            margin-bottom: 32px;
            font-size: 16px;
            color: #4b5563;
        }

        .post-link {
            display: inline-block;
            margin-bottom: 40px;
            word-break: break-all;
            font-size: 14px;
        }

        .post-link a {
            color: #4f46e5;
            text-decoration: none;
            font-weight: 600;
        }

        .post-link a:hover {
            text-decoration: underline;
        }

        .back-link {
            display: inline-flex;
            align-items: center;
            height: 44px;
            padding: 0 24px;
            border: 1px solid #d6dbe6;
            border-radius: 10px;
            background: #ffffff;
            color: #374151;
            font-size: 14px;
            font-weight: 600;
            text-decoration: none;
            transition: all 0.2s ease;
        }

        .back-link:hover {
            background: #f9fafb;
            border-color: #c7d0e0;
            color: #111827;
        }

        @media (max-width: 640px) {
            body {
                padding: 20px 14px;
            }
            .post-card {
                padding: 24px;
            }
            .post-title {
                font-size: 24px;
            }
        }
    </style>
</head>
<body>

<div class="post-container">
    <article class="post-card">
        <h1 class="post-title">${post.title}</h1>

        <div class="post-description">
            ${post.description}
        </div>

        <div class="post-link">
            <a href="${post.link}" target="_blank">${post.link}</a>
        </div>

        <div class="post-footer">
            <a href="/profile" class="back-link">Назад</a>
        </div>
    </article>
</div>

</body>
</html>
