<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*" %>

<%
Map<String, List<String>> reservedMap =
    (Map<String, List<String>>)request.getAttribute("reservedMap");
%>

<!DOCTYPE html>
<html lang="ja">
<head>
<meta charset="UTF-8">
<title>予約変更</title>

<style>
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

.reservation-container {
    width: 100%;
    max-width: 480px;
    background: #FFFFFF;
    padding: 30px;
    border-radius: 12px;
    box-shadow: 0 12px 25px rgba(0,0,0,0.15);
}

h2 {
    text-align: center;
    margin-bottom: 24px;
}

p {
    margin-bottom: 14px;
    font-size: 14px;
}

input[type="date"],
input[type="text"],
select {
    width: 100%;
    margin-top: 6px;
    padding: 10px;
    border-radius: 6px;
    border: 1px solid #CCCCCC;
}

input[type="checkbox"],
input[type="radio"] {
    margin-right: 8px;
    accent-color: #E60012;
}

.trolley-group {
    margin-top: 14px;
    padding: 12px;
    background: #F9F9F9;
    border: 1px solid #CCCCCC;
    border-radius: 6px;
}

button {
    width: 100%;
    margin-top: 20px;
    padding: 13px;
    background-color: #E60012;
    color: #FFFFFF;
    border: none;
    border-radius: 8px;
    font-size: 16px;
    font-weight: bold;
    cursor: pointer;
}

button.back {
    background-color: #CCCCCC;
    color: #333;
}

/* ===== ボタン共通アニメーション ===== */
.button {
    transition:
        transform 0.15s ease,
        box-shadow 0.15s ease,
        opacity 0.15s ease;
}

/* hover：少し浮く */
.button:hover {
    opacity: 0.95;
    box-shadow: 0 8px 16px rgba(0,0,0,0.15);
    transform: translateY(-2px);
}

/* active：押した感触 */
.button:active {
    transform: translateY(1px);
    box-shadow: 0 4px 8px rgba(0,0,0,0.2);
}

/* focus：キーボード操作 */
.button:focus-visible {
    outline: none;
    box-shadow: 0 0 0 3px rgba(230,0,18,0.3);
}

.submit:active {
    background-color: #c40010;
}

.back:hover {
    background-color: #bbb;
}


</style>

<script>
const reserved = {
<%
if (reservedMap != null) {
    Iterator<Map.Entry<String, List<String>>> it = reservedMap.entrySet().iterator();
    while (it.hasNext()) {
        Map.Entry<String, List<String>> e = it.next();
        String d = e.getKey().substring(0, 10);
        out.print("\"" + d + "\":[");
        List<String> t = e.getValue();
        for (int i = 0; i < t.size(); i++) {
            out.print("\"" + t.get(i) + "\"");
            if (i < t.size() - 1) out.print(",");
        }
        out.print("]");
        if (it.hasNext()) out.print(",");
    }
}
%>
};
</script>

</head>
<body>

<jsp:include page="sidebar.jsp" />

<div class="reservation-container">
<h2>予約変更</h2>

<form action="Reservation_update_confirm_Servlet" method="get">

    <input type="hidden" name="id" value="${id}">

    <p>日付
        <input type="date" id="reservation-date" name="date" required>
    </p>

    <p>時間
        <select id="reservation-time" name="time" required>
            <option value="">選択してください</option>
            <option value="10:00">10:00</option>
            <option value="11:00">11:00</option>
            <option value="12:00">12:00</option>
            <option value="13:00">13:00</option>
            <option value="14:00">14:00</option>
            <option value="15:00">15:00</option>
            <option value="16:00">16:00</option>
            <option value="17:00">17:00</option>
            <option value="18:00">18:00</option>
        </select>
    </p>

    <p><input type="checkbox" name="content" value="オイル交換">オイル交換</p>
    <p><input type="checkbox" name="content" value="定期点検">定期点検</p>
    <p><input type="checkbox" name="content" value="車検">車検</p>
    <p><input type="checkbox" name="content" value="修理">修理</p>
    <p><input type="checkbox" name="content" value="タイヤ交換">タイヤ交換</p>

    <p>その他
        <input type="text" name="contentText" value="${contentText}">
    </p>

    <div class="trolley-group">
        <p>台車の利用</p>
        <p><input type="radio" name="trolley" value="はい">はい</p>
        <p><input type="radio" name="trolley" value="いいえ" checked>いいえ</p>
    </div>

    <button type="submit" class="button submit"
        onclick="this.disabled=true; this.form.submit();">
        更新する
    </button>

    <button type="button" class="button back"
        onclick="location.href='History_Servlet'">
        戻る
    </button>
  
</form>
</div>

<script>
document.addEventListener("DOMContentLoaded", function () {

    const dateInput = document.getElementById("reservation-date");
    const timeSelect = document.getElementById("reservation-time");

    dateInput.addEventListener("change", function () {
        const date = this.value;

        // 火曜定休
        if (new Date(date).getDay() === 2) {
            alert("火曜日は定休日です。");
            this.value = "";
            return;
        }

        // いったん全時間を表示
        for (let opt of timeSelect.options) {
            opt.style.display = "block";
        }

        // 予約済み時間を非表示
        if (reserved[date]) {
            reserved[date].forEach(t => {
                for (let opt of timeSelect.options) {
                    if (opt.value === t) {
                        opt.style.display = "none";
                    }
                }
            });
        }

        // 未選択状態にする
        timeSelect.value = "";
    });
});
</script>


</body>
</html>
