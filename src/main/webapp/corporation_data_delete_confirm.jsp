<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>削除確認</title>
<style type="text/css">
@charset "UTF-8";

/* ===== 全体 ===== */
body {
    font-family: "Segoe UI", "Hiragino Kaku Gothic ProN", Meiryo, sans-serif;
    background-color: #f4f6f8;
    color: #333;
    margin: 0;
    padding: 40px;
}

/* ===== コンテナ ===== */
.container {
    max-width: 500px;
    margin: 0 auto;
    background-color: #ffffff;
    padding: 30px;
    border-radius: 8px;
    box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
}

/* ===== 見出し ===== */
h2 {
    margin-top: 0;
    color: #2c3e50;
    text-align: center;
}

/* ===== メッセージ ===== */
p {
    font-size: 15px;
    line-height: 1.6;
    margin-bottom: 25px;
}

/* ===== 強調 ===== */
b {
    color: #c0392b;
}

/* ===== ボタン共通 ===== */
button {
    padding: 10px 20px;
    border-radius: 4px;
    border: none;
    font-size: 14px;
    cursor: pointer;
}

/* ===== 削除ボタン ===== */
.btn-delete {
    background-color: #e74c3c;
    color: #fff;
}

.btn-delete:hover {
    background-color: #c0392b;
}

/* ===== キャンセルボタン ===== */
.btn-cancel {
    background-color: #bdc3c7;
    color: #2c3e50;
}

.btn-cancel:hover {
    background-color: #95a5a6;
}

/* ===== ボタン配置 ===== */
.button-area {
    display: flex;
    justify-content: space-between;
}

</style>
</head>
<body>

<div class="container">

<h2>削除確認</h2>

<p>
このユーザーには <b><%= request.getAttribute("count") %></b> 件の予約があります。<br>
予約も含めて削除しますか？
</p>

<div class="button-area">
    <form action="<%= request.getContextPath() %>/User_Data_Delete_Servlet" method="get">
        <input type="hidden" name="user_id"
               value="<%= request.getAttribute("user_id") %>">
        <input type="hidden" name="confirm" value="yes">
        <button type="submit" class="btn-delete">
            はい、削除する
        </button>
    </form>

    <form action="<%= request.getContextPath() %>/Corporation_data_delete_Servlet" method="get">
        <button type="submit" class="btn-cancel">
            キャンセル
        </button>
    </form>
</div>

</div>

</body>
</html>
