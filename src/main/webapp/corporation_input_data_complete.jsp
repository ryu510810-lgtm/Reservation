<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ja">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>登録完了</title>

<style>
/* ===== リセット ===== */
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: "Segoe UI","Hiragino Kaku Gothic ProN","Meiryo",sans-serif;
}

/* ===== 背景 ===== */
body {
    min-height: 100vh;
    background-color: #F4F7F6;
    display: flex;
    justify-content: center;
    align-items: center;
    color: #2C3E50;
}

/* ===== カード ===== */
.complete-card {
    background-color: #FFFFFF;
    padding: 50px 60px;
    border-radius: 12px;
    box-shadow: 0 10px 20px rgba(0,0,0,0.15);
    text-align: center;
    max-width: 480px;
    width: 100%;
}

/* ===== 見出し ===== */
.complete-card h2 {
    display: inline-block;
    margin-bottom: 20px;
    padding: 10px 26px;
    background-color: #2C3E50;
    color: #FFFFFF;
    border-radius: 6px;
    font-size: 24px;
    box-shadow: 0 6px 14px rgba(0,0,0,0.2);
}

/* ===== テキスト ===== */
.complete-card p {
    font-size: 16px;
    margin: 20px 0 30px;
}

/* ===== ボタン ===== */
.complete-card input[type="submit"] {
    width: 100%;
    padding: 16px 0;
    font-size: 16px;
    font-weight: bold;
    background-color: #3498DB;
    color: #FFFFFF;
    border: none;
    border-radius: 6px;
    cursor: pointer;
    transition: 0.25s;
}

.complete-card input[type="submit"]:hover {
    background-color: #2f89c6;
    box-shadow: 0 6px 12px rgba(0,0,0,0.2);
    transform: translateY(-2px);
}

/* ===== スマホ対応 ===== */
@media screen and (max-width: 480px) {
    .complete-card {
        padding: 35px 25px;
    }

    .complete-card h2 {
        font-size: 20px;
    }
}
</style>

</head>
<body>

<div class="complete-card">
    <h2>登録が完了しました</h2>
    <p>ご登録ありがとうございました。</p>

    <form action="<%= request.getContextPath() %>/Corporation_Start_Servlet" method="get">
        <input type="submit" value="トップへ戻る">
    </form>
</div>

</body>
</html>
