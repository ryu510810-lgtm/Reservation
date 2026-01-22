<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
/* ===== null対策（直アクセス防止）===== */
String contract = (String)request.getAttribute("contract");
if (contract == null) {
    response.sendRedirect("login.jsp");
    return;
}
%>

<!DOCTYPE html>
<html lang="ja">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>契約内容</title>

<style>
/* ===== 全体 ===== */
body {
    background-color: #F4F7F9;
    font-family: "Segoe UI","Hiragino Kaku Gothic ProN",sans-serif;
    margin: 0;
    padding: 40px 20px;
}

/* ===== コンテナ ===== */
.container {
    max-width: 900px;
    margin: 0 auto;
    background: #FFFFFF;
    padding: 40px;
    border-radius: 12px;
    box-shadow: 0 12px 25px rgba(0,0,0,0.15);
}

/* ===== タイトル ===== */
h1 {
    text-align: center;
    color: #E60012;
    font-size: 36px;
    margin-bottom: 30px;
}

/* ===== セクション見出し ===== */
h2 {
    font-size: 22px;
    color: #E60012;
    border-left: 6px solid #E60012;
    padding-left: 12px;
    margin: 30px 0 20px;
}

/* ===== 情報行 ===== */
.info-row {
    display: grid;
    grid-template-columns: 160px 1fr;
    padding: 12px 0;
    border-bottom: 1px solid #CCCCCC;
    align-items: center;
}

.info-row label {
    font-weight: bold;
    color: #555;
    text-align: right;
    padding-right: 20px;
}

.info-row span {
    font-size: 16px;
    color: #333;
}

/* ===== ボタン ===== */
.button-area {
    text-align: center;
    margin-top: 40px;
}

.button-area a {
    display: inline-block;
    padding: 12px 40px;
    border-radius: 30px;
    background-color: #E60012;
    color: #FFFFFF;
    text-decoration: none;
    font-weight: bold;
    transition: 0.3s;
}

.button-area a:hover {
    opacity: 0.85;
}

/* ===== レスポンシブ ===== */
@media (max-width: 768px) {
    .info-row {
        grid-template-columns: 1fr;
    }

    .info-row label {
        text-align: left;
        padding-bottom: 6px;
    }
}

</style>
</head>

<body>

<jsp:include page="sidebar.jsp" />

<div class="container">
    <h1>契約内容</h1>

    <h2>契約情報</h2>
    <div class="info-row">
        <label>契約形態</label>
        <span>${contract}</span>
    </div>

    <h2>車両情報</h2>
    <div class="info-row">
        <label>車種</label>
        <span>${carname}</span>
    </div>
    <div class="info-row">
        <label>ナンバー</label>
        <span>${number}</span>
    </div>

    <h2>個人情報</h2>
    <div class="info-row">
        <label>名前</label>
        <span>${name}</span>
    </div>
    <div class="info-row">
        <label>電話番号</label>
        <span>${tel}</span>
    </div>
    <div class="info-row">
        <label>メール</label>
        <span>${email}</span>
    </div>

    <div class="button-area">
        <a href="top.jsp">戻る</a>
    </div>
</div>

</body>
</html>
