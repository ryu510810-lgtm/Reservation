<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ja">
<head>
<meta charset="UTF-8">
<title>予約削除確認</title>

<style>
body {
    background-color: #F4F7F9;
    font-family: "Segoe UI","Hiragino Kaku Gothic ProN",sans-serif;
    display: flex;
    justify-content: center;
    align-items: center;
    min-height: 100vh;
}
.box {
    width: 100%;
    max-width: 480px;
    background: #fff;
    padding: 30px;
    border-radius: 12px;
    box-shadow: 0 12px 25px rgba(0,0,0,0.15);
}
h2 {
    text-align: center;
    margin-bottom: 20px;
    color: #E60012;
}
p {
    text-align: center;
    margin-bottom: 20px;
}
.button {
    width: 100%;
    margin-top: 10px;
    padding: 12px;
    border-radius: 8px;
    border: none;
    font-size: 16px;
    font-weight: bold;
    cursor: pointer;
}
.delete {
    background-color: #E60012;
    color: #fff;
}
.back {
    background-color: #ccc;
    color: #333;
}
</style>
</head>

<body>
<div class="box">
<h2>予約削除確認</h2>

<p>この予約を削除してもよろしいですか？</p>

<form action="Reservation_Edit_Servlet" method="get">
    <input type="hidden" name="mode" value="delete">
    <input type="hidden" name="id" value="${id}">
    <button type="submit" class="button delete">削除する</button>
</form>

<button class="button back" onclick="history.back()">キャンセル</button>

</div>
</body>
</html>
