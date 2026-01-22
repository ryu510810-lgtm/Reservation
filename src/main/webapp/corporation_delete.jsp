<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ja">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>削除</title>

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

/* ===== ラッパー ===== */
.wrapper {
    width: 100%;
    max-width: 560px;
}

/* ===== 見出し ===== */
h1 {
    text-align: center;
    margin-bottom: 28px;
    padding: 14px 0;
    background-color: #2C3E50;
    color: #FFFFFF;
    border-radius: 8px;
    font-size: 26px;
    box-shadow: 0 6px 14px rgba(0,0,0,.2);
}

/* ===== カード ===== */
.card {
    background-color: #FFFFFF;
    padding: 40px;
    border-radius: 14px;
    box-shadow: 0 10px 20px rgba(0,0,0,.15);
}

/* ===== フォーム ===== */
.card form {
    display: flex;
    flex-direction: column;
    gap: 18px;
}

/* ===== ボタン共通 ===== */
button {
    width: 100%;
    padding: 16px 0;
    font-size: 17px;
    font-weight: bold;
    border-radius: 8px;
    border: none;
    cursor: pointer;
    transition: .25s;
}

/* 削除ボタン */
button[value="user"],
button[value="visitday"] {
    background-color: #2C3E50;
    color: #FFFFFF;
    margin-bottom:10px;
}

button[value="user"]:hover,
button[value="visitday"]:hover {
    background-color: #1F2E3A;
    box-shadow: 0 6px 12px rgba(0,0,0,.2);
    transform: translateY(-2px);
}

/* 戻るボタン */
button.back {
    margin-top: 10px;
    background-color: #E0E0E0;
    color: #333;
}

button.back:hover {
    background-color: #CCCCCC;
}

/* ===== スマホ対応 ===== */
@media (max-width: 480px) {
    h1 {
        font-size: 22px;
    }
    .card {
        padding: 28px 22px;
    }
    button {
        font-size: 16px;
        padding: 14px 0;
    }
}
</style>
</head>

<body>

<div class="wrapper">
    <h1>削除項目を選択</h1>

    <div class="card">
        <form action="<%= request.getContextPath() %>/Corporation_data_delete_Servlet" method="get">
        <button type="submit" value="user">解約者削除</button>
        </form>   
          
        <form action="<%= request.getContextPath() %>/Corporation_data_reservation_delete_Servlet" method="get">
        <button type="submit" value="visitday">予約削除</button>
        </form>
        
        <form action="<%= request.getContextPath() %>/Corporation_Start_Servlet" method="get">
        <button type="submit" class="btn btn-back">戻る</button>
        </form>
    </div>
</div>

</body>
</html>
