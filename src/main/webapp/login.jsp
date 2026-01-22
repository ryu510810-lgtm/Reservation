<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <style type="text/css">
    /* ===== リセット ===== */
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: "Segoe UI", "Hiragino Kaku Gothic ProN", sans-serif;
}

/* ===== 背景（ベース） ===== */
body {
    height: 100vh;
    background-color: #F4F7F9;
    display: flex;
    align-items: center;
    justify-content: center;
}

/* ===== ログインカード ===== */
.login-container {
    width: 100%;
    max-width: 380px;
    background-color: #FFFFFF;
    border-radius: 12px;
    padding: 30px;
    box-shadow: 0 12px 25px rgba(0, 0, 0, 0.15);
}

/* ===== ヘッダー ===== */
.login-header h1 {
    text-align: center;
    margin-bottom: 24px;
    color: #333333;
}

/* ===== フォーム ===== */
.form-group {
    margin-bottom: 18px;
}

.form-label {
    display: block;
    margin-bottom: 6px;
    font-size: 14px;
    color: #555555;
}

/* ===== 入力欄 ===== */
.form-input {
    width: 100%;
    padding: 12px;
    border-radius: 8px;
    border: 1px solid #CCCCCC;
    font-size: 14px;
    transition: 0.3s;
}

/* フォーカス時 */
.form-input:focus {
    outline: none;
    border-color: #E60012;
    box-shadow: 0 0 6px rgba(230, 0, 18, 0.4);
}

/* ===== ログインボタン ===== */
.login-button {
    width: 100%;
    padding: 13px;
    background-color: #E60012;
    color: #FFFFFF;
    border: none;
    border-radius: 8px;
    font-size: 16px;
    font-weight: bold;
    cursor: pointer;
    transition: 0.3s;
}

/* hover */
.login-button:hover {
    opacity: 0.9;
    transform: translateY(-2px);
    box-shadow: 0 8px 16px rgba(230, 0, 18, 0.4);
}

/* active */
.login-button:active {
    transform: translateY(0);
    box-shadow: none;
}

/* ===== スマホ対応 ===== */
@media screen and (max-width: 480px) {
    .login-container {
        margin: 0 15px;
        padding: 24px;
    }
}
    
    
    </style>
    <title>ログインフォーム</title>
</head>
<body>
    <div class="login-container">
        <div class="login-header">
            <h1>ログイン</h1>
        </div>

        <form action="./Login_Servlet" method="get">
            <div class="form-group">
                <label class="form-label" for="email">メールアドレス</label>
                <input type="email" id="email" class="form-input" name="email" value="">
            </div>

            <div class="form-group">
                <label class="form-label" for="password">パスワード</label>
                <input type="password" id="password" class="form-input" name="pass" value="">
            </div>

            <p><button type="submit" class="login-button" name="btn" value="login">ログイン</button></p>
        </form>
    </div>

</body>
</html>