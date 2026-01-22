<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ja">
<head>
<meta charset="UTF-8">
<title>予約変更確認</title>

<style>
/* ===== リセット ===== */
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: "Segoe UI","Hiragino Kaku Gothic ProN",sans-serif;
}

body {
    min-height: 100vh;
    background-color: #F4F7F9;
    display: flex;
    justify-content: center;
    align-items: center;
}

/* ===== メインコンテナ ===== */
.box {
    width: 100%;
    max-width: 500px;
    background-color: #FFF8F8;
    padding: 35px;
    border-radius: 15px;
    box-shadow: 0 15px 30px rgba(0,0,0,0.2);
    animation: fadeIn 0.5s ease-in;
}

@keyframes fadeIn {
    from { opacity: 0; transform: scale(0.95); }
    to   { opacity: 1; transform: scale(1); }
}

h2 {
    text-align: center;
    font-size: 28px;
    margin-bottom: 30px;
    color: #E60012;
    font-weight: bold;
    text-shadow: 1px 1px 2px rgba(0,0,0,0.2);
}

/* ===== 確認リスト ===== */
.confirm-list {
    display: flex;
    flex-direction: column;
}

/* 各行 */
.confirm-item {
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 10px 0;
    font-size: 16px;
    border-bottom: 1px solid #EEE;
}

.confirm-item:last-child {
    border-bottom: none;
}

/* ラベル */
.confirm-label {
    font-weight: bold;
    color: #E60012;
}

/* 値 */
.confirm-value {
    text-align: right;
    color: #333;
    word-break: break-word;
}

/* ===== ボタン ===== */
.button {
    width: 100%;
    padding: 15px;
    border-radius: 10px;
    border: none;
    font-size: 18px;
    font-weight: bold;
    cursor: pointer;
    transition: 0.3s;
}

/* 変更確定 */
.submit {
    background-color: #E60012;
    color: #FFF;
    margin-top: 25px;
}

.submit:hover {
    opacity: 0.9;
    box-shadow: 0 10px 20px rgba(230,0,18,0.4);
    transform: translateY(-3px);
}

/* 戻る */
.back {
   width: 100%;
   padding: 15px;
   background-color: #CCCCCC;
   color: #333;
   border: none;
   border-radius: 10px;
   font-size: 18px;
   font-weight: bold;
   cursor: pointer;
   transition: 0.3s;   /* ← 動きをなめらかに */
   margin-top: 10px;
}

.back:hover {
    background-color: #BBBBBB;
    box-shadow: 0 8px 16px rgba(0,0,0,0.25); /* ← 影 */
  transform: translateY(-2px);            /* ← 少し浮く */
}

/* ===== モバイル対応 ===== */
@media screen and (max-width: 480px) {
    .box {
        padding: 25px;
    }

    .confirm-item {
        flex-direction: column;
        align-items: flex-start;
    }

    .confirm-value {
        text-align: left;
        margin-top: 4px;
    }

    .back {
        width: 100%;
    }
}


</style>
</head>

<body>
<div class="box">
<h2>予約変更確認</h2>

<div class="confirm-list">
    <div class="confirm-item">
        <div class="confirm-label">日付</div>
        <div class="confirm-value">${date}</div>
    </div>

    <div class="confirm-item">
        <div class="confirm-label">時間</div>
        <div class="confirm-value">${time}</div>
    </div>

    <div class="confirm-item">
        <div class="confirm-label">作業内容</div>
        <div class="confirm-value">${content}</div>
    </div>

    <div class="confirm-item">
        <div class="confirm-label">その他</div>
        <div class="confirm-value">${contentText}</div>
    </div>

    <div class="confirm-item">
        <div class="confirm-label">台車</div>
        <div class="confirm-value">${trolley}</div>
    </div>
</div>


<form action="Reservation_update_Servlet" method="get">
    <input type="hidden" name="id" value="${id}">
    <input type="hidden" name="date" value="${date}">
    <input type="hidden" name="time" value="${time}">
    <input type="hidden" name="content" value="${content}">
    <input type="hidden" name="contentText" value="${contentText}">
    <input type="hidden" name="trolley" value="${trolley}">

    <button type="submit" class="button submit" onclick="this.disabled=true; this.form.submit();">この内容で変更する</button>
</form>

<button class="button back" onclick="history.back()">戻る</button>

</div>
</body>
</html>
