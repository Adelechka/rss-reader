<!DOCTYPE html>
<html>
<head>
    <title>Profile</title>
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

        .profile-page {
            width: 100%;
            max-width: 860px;
            margin: 0 auto;
        }

        .profile-card,
        .rss-list-card {
            background: #ffffff;
            border-radius: 16px;
            box-shadow: 0 20px 50px rgba(28, 39, 76, 0.12);
            padding: 32px;
        }

        .rss-list-card {
            margin-top: 24px;
        }

        .profile-header {
            display: flex;
            align-items: flex-start;
            justify-content: space-between;
            gap: 16px;
            margin-bottom: 28px;
        }

        .profile-title {
            margin: 0 0 8px;
            font-size: 28px;
            font-weight: 700;
            line-height: 1.2;
            color: #1f2a44;
        }

        .profile-subtitle {
            margin: 0;
            font-size: 14px;
            line-height: 1.5;
            color: #6b7280;
        }

        .logout-form {
            margin: 0;
            flex-shrink: 0;
        }

        .logout-form input[type="submit"] {
            height: 44px;
            padding: 0 18px;
            border: 1px solid #d6dbe6;
            border-radius: 10px;
            background: #ffffff;
            color: #374151;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            transition: background 0.2s ease, border-color 0.2s ease, color 0.2s ease;
        }

        .logout-form input[type="submit"]:hover {
            background: #f9fafb;
            border-color: #c7d0e0;
            color: #111827;
        }

        .section-title {
            margin: 0 0 18px;
            font-size: 20px;
            font-weight: 700;
            line-height: 1.3;
            color: #1f2a44;
        }

        .rss-form {
            display: flex;
            flex-direction: column;
            gap: 16px;
        }

        .field-group {
            display: flex;
            flex-direction: column;
            gap: 6px;
        }

        input[type="text"] {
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

        input[type="text"]:focus {
            border-color: #4f46e5;
            box-shadow: 0 0 0 4px rgba(79, 70, 229, 0.12);
        }

        .input-error {
            border-color: #dc2626 !important;
        }

        .field-hint {
            font-size: 12px;
            color: #6b7280;
        }

        .field-error {
            font-size: 12px;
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
        }

        .rss-form input[type="submit"] {
            width: 100%;
            height: 48px;
            border: none;
            border-radius: 10px;
            background: #4f46e5;
            color: #ffffff;
            font-size: 15px;
            font-weight: 600;
            cursor: pointer;
            transition: background 0.2s ease;
        }

        .rss-list {
            list-style: none;
            padding: 0;
            margin: 0;
            display: flex;
            flex-direction: column;
            gap: 16px;
        }

        .rss-post {
            padding: 18px;
            border: 1px solid #e5e7eb;
            border-radius: 12px;
            background: #f9fafb;
        }

        .rss-source-badge {
            display: inline-block;
            padding: 4px 10px;
            background: #eef2ff;
            color: #4f46e5;
            font-size: 11px;
            font-weight: 700;
            border-radius: 20px;
            margin-bottom: 8px;
            text-transform: uppercase;
            border: 1px solid #e0e7ff;
        }

        .rss-post-title {
            margin: 0 0 10px;
            font-size: 16px;
            line-height: 1.4;
            font-weight: 700;
            color: #1f2a44;
        }

        .rss-post-link {
            font-size: 14px;
            word-break: break-all;
        }

        .rss-post-link a {
            color: #4f46e5;
            text-decoration: none;
        }

        .rss-post-link a:hover {
            text-decoration: underline;
        }

        .pagination {
            display: flex;
            justify-content: center;
            gap: 8px;
            margin-top: 24px;
            padding: 0;
            list-style: none;
        }

        .pagination-link {
            display: flex;
            align-items: center;
            justify-content: center;
            min-width: 40px;
            height: 40px;
            border: 1px solid #d6dbe6;
            border-radius: 10px;
            background: #ffffff;
            color: #374151;
            text-decoration: none;
            font-weight: 600;
            transition: 0.2s;
        }

        .pagination-link.active {
            background: #4f46e5;
            border-color: #4f46e5;
            color: #ffffff;
        }

        .pagination-link.disabled {
            color: #9ca3af;
            background: #f9fafb;
            cursor: not-allowed;
        }

        .empty-state {
            padding: 18px;
            border: 1px dashed #d6dbe6;
            border-radius: 12px;
            text-align: center;
            color: #6b7280;
        }
    </style>
</head>
<body>
<div class="profile-page">
    <div class="profile-card">
        <div class="profile-header">
            <div>
                <h1 class="profile-title">Profile</h1>
                <p class="profile-subtitle">Manage your RSS sources and account settings</p>
            </div>
            <form action="/logout" method="post" class="logout-form">
                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}">
                <input type="submit" value="Logout">
            </form>
        </div>

        <h2 class="section-title">Add rss source</h2>

        <#if error??>
            <div class="form-error">${error}</div>
        </#if>

        <form action="/add_rss_source" method="post" class="rss-form">
            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}">
            <div class="field-group">
                <input name="name" type="text" placeholder="name" value="${(rssSourceForm.name)!}" class="<#if nameError??>input-error</#if>">
                <div class="field-hint">Name: from 2 to 32 symbols</div>
                <#if nameError??><div class="field-error">${nameError}</div></#if>
            </div>
            <div class="field-group">
                <input name="link" type="text" placeholder="link" value="${(rssSourceForm.link)!}" class="<#if linkError??>input-error</#if>">
                <div class="field-hint">Enter a valid website URL</div>
                <#if linkError??><div class="field-error">${linkError}</div></#if>
            </div>
            <input type="submit" value="submit">
        </form>
    </div>

    <div class="rss-list-card">
        <h2 class="section-title">Your feed</h2>
        <#if posts?? && (posts?size > 0)>
            <ul class="rss-list">
                <#list posts as post>
                    <li class="rss-post">
                        <div class="rss-source-badge">${post.rssSourceName}</div>
                        <h3 class="rss-post-title"><a href="/post/${post.id}">${post.title}</a></h3>
                        <div class="rss-post-link">
                            <a href="${post.link}" target="_blank">${post.link}</a>
                        </div>
                    </li>
                </#list>
            </ul>

            <#if totalPages?? && (totalPages > 1)>
                <ul class="pagination">
                    <li>
                        <a href="/profile?page=${currentPage - 1}" class="pagination-link <#if currentPage == 0>disabled</#if>" <#if currentPage == 0>onclick="return false;"</#if>>&laquo;</a>
                    </li>
                    <#list 0..(totalPages - 1) as i>
                        <li>
                            <a href="/profile?page=${i}" class="pagination-link <#if currentPage == i>active</#if>">${i + 1}</a>
                        </li>
                    </#list>
                    <li>
                        <a href="/profile?page=${currentPage + 1}" class="pagination-link <#if (currentPage + 1) == totalPages>disabled</#if>" <#if (currentPage + 1) == totalPages>onclick="return false;"</#if>>&raquo;</a>
                    </li>
                </ul>
            </#if>
        <#else>
            <div class="empty-state">Your feed is empty.</div>
        </#if>
    </div>
</div>
</body>
</html>
