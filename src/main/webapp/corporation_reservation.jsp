<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ja">
<head>
<meta charset="UTF-8">
<title>予約フォーム</title>
<style>
/* ===== リセット ===== */
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: "Segoe UI","Hiragino Kaku Gothic ProN","Meiryo",sans-serif;
}

/* ===== 全体 ===== */
body {
    min-height: 100vh;
    background-color: #F4F7F6;
    display: flex;
    justify-content: center;
    align-items: center;
    color: #2C3E50;
}

/* ===== 予約カード ===== */
.reservation-container {
    width: 100%;
    max-width: 480px;
    background-color: #FFFFFF;
    padding: 30px;
    border-radius: 12px;
    box-shadow: 0 10px 22px rgba(0,0,0,0.12);
}

/* ===== 見出し ===== */
.reservation-container h2 {
    text-align: center;
    margin-bottom: 24px;
    color: #2C3E50;
}

/* ===== 入力行 ===== */
.reservation-container p {
    margin-bottom: 14px;
    font-size: 14px;
}

/* ===== 入力フォーム ===== */
input[type="date"],
input[type="text"],
select {
    width: 100%;
    margin-top: 6px;
    padding: 10px;
    border-radius: 6px;
    border: 1px solid #CCCCCC;
    font-size: 14px;
}

/* チェックボックス・ラジオ */
input[type="checkbox"],
input[type="radio"] {
    margin-right: 8px;
    transform: scale(1.1);
    accent-color: #3498DB;
}

/* ===== 決定ボタン ===== */
button {
    width: 100%;
    margin-top: 20px;
    padding: 13px;
    background-color: #3498DB;
    color: #FFFFFF;
    border: none;
    border-radius: 8px;
    font-size: 16px;
    font-weight: bold;
    cursor: pointer;
    transition: background-color 0.3s ease, box-shadow 0.3s ease;
}

button:hover {
    background-color: #2f89c6;
    box-shadow: 0 8px 16px rgba(52,152,219,0.35);
    transform: translateY(-2px);
}

/* ===== 台車利用 ===== */
.trolley-group {
    margin-top: 14px;
    padding: 12px;
    background-color: #F4F7F6;
    border: 1px solid #CCCCCC;
    border-radius: 6px;
}

.trolley-group div {
    margin-top: 6px;
    font-size: 14px;
    cursor: pointer;
}

/* ===== 戻るボタン ===== */
.buttons {
    display: flex;
    justify-content: center;
    margin-top: 20px;
}

/* ===== 戻るボタン ===== */
button.back {
    width: 100%;                    /* ← 追加（予約ボタンと同じ） */
    margin-top: 20px;               /* ← 見た目を揃える */
    padding: 13px;                  /* ← 予約ボタンと同じ */
    background-color: #FFFFFF;      /* 背景：白 */
    color: #3498DB;                 /* 文字色：水色 */
    border: 2px solid #3498DB;      /* 枠線：水色 */
    border-radius: 8px;             /* ← 角丸も揃える */
    font-size: 16px;                /* ← フォントサイズ統一 */
    font-weight: bold;
    cursor: pointer;
    transition: background-color 0.3s ease, color 0.3s ease;
}
.buttons p {
    width: 100%;
}

.buttons p button.back {
    width: 100%;
}


/* ホバー時 */
button.back:hover {
    background-color: #EAF2FB;      /* 薄い水色 */
}


/* ===== スマホ対応 ===== */
@media screen and (max-width:480px) {
    .reservation-container { padding: 24px; }
    button.back { width: 100%; }
}

</style>
</head>
<body>

<jsp:include page="corporation_sidebar.jsp" />

<div class="reservation-container">
<h2>予約フォーム</h2>

<form action="corporation_confirm.jsp" method="get" onsubmit="return validateForm()">
    <p>日付
        <input type="date" name="reservation-date" value="<%= request.getParameter("date") %>">
    </p>

    <script>
    document.getElementById("reservation-date").addEventListener("change", function () {
        const selectedDate = new Date(this.value);
        const day = selectedDate.getDay();
        if (day === 2) { alert("火曜日は定休日のため選択できません。"); this.value = ""; }
    });

    function validateForm() {
        const date = document.getElementById("reservation-date").value;
        const time = document.getElementById("reservation-time").value;
        const contents = document.getElementsByName("content");
        let contentChecked = false;
        for (let i=0;i<contents.length;i++){if(contents[i].checked){contentChecked=true;break;}}
        const trolley = document.getElementsByName("trolley");
        let trolleyChecked = false;
        for (let i=0;i<trolley.length;i++){if(trolley[i].checked){trolleyChecked=true;break;}}
        if(!date){alert("日付を選択してください。"); return false;}
        if(!time){alert("時間を選択してください。"); return false;}
        if(!contentChecked && !document.getElementsByName("content_text")[0].value){alert("作業内容を1つ以上選択するか、その他に入力してください。"); return false;}
        if(!trolleyChecked){alert("台車利用を選択してください。"); return false;}
        return true;
    }
    </script>

    <select name="reservation-time">
    <option value="">選択してください</option>
    <option value="10:00" <%= "10:00".equals(request.getParameter("time")) ? "selected" : "" %>>10:00</option>
    <option value="11:00" <%= "11:00".equals(request.getParameter("time")) ? "selected" : "" %>>11:00</option>
    <option value="12:00" <%= "12:00".equals(request.getParameter("time")) ? "selected" : "" %>>12:00</option>
    <option value="13:00" <%= "13:00".equals(request.getParameter("time")) ? "selected" : "" %>>13:00</option>
    <option value="14:00" <%= "14:00".equals(request.getParameter("time")) ? "selected" : "" %>>14:00</option>
    <option value="15:00" <%= "15:00".equals(request.getParameter("time")) ? "selected" : "" %>>15:00</option>
    <option value="16:00" <%= "16:00".equals(request.getParameter("time")) ? "selected" : "" %>>16:00</option>
    <option value="17:00" <%= "17:00".equals(request.getParameter("time")) ? "selected" : "" %>>17:00</option>
    <option value="18:00" <%= "18:00".equals(request.getParameter("time")) ? "selected" : "" %>>18:00</option>
</select>

	<p>名前<input type="text" name="name" value="" placeholder="名前を記入"></p>

    <p><input type="checkbox" name="content" value="新規">新規</p>
    <p><input type="checkbox" name="content" value="オイル交換">オイル交換</p>
    <p><input type="checkbox" name="content" value="定期点検">定期点検</p>
    <p><input type="checkbox" name="content" value="車検">車検</p>
    <p><input type="checkbox" name="content" value="修理">修理</p>
    <p><input type="checkbox" name="content" value="タイヤ交換">タイヤ交換</p>
    <p>その他<input type="text" name="content_text" placeholder="自由入力（任意）"></p>

    <div class="trolley-group">
        <p>台車の利用:</p>
        <div><input type="radio" name="trolley" value="はい">はい</div>
        <div><input type="radio" name="trolley" value="いいえ" checked>いいえ</div>
    </div>

    <p><button type="submit" name="btn" value="reservation-next">予約する</button></p>
    <div class="buttons"> 
    <p><button type="button" name="btn" value="reservation-back" class="back"onclick="location.href='Corporation_Midway_Servlet'">戻る</button>
    </p>
    </div>
    
</form>

</div>
</body>
</html>
