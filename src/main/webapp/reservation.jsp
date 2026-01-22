<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ page import="java.util.*" %>

<%
Map<String, List<String>> reservedMap =
    (Map<String, List<String>>)request.getAttribute("reservedMap");
%>


<!DOCTYPE html>
<html lang="ja">
<head>
<meta charset="UTF-8">

<style>
/* ===== リセット ===== */
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: "Segoe UI", "Hiragino Kaku Gothic ProN", sans-serif;
}

/* ===== 全体 ===== */
body {
    min-height: 100vh;
    background-color: #F4F7F9;
    display: flex;
    justify-content: center;
    align-items: center;
    padding: 20px;
}

/* ===== 予約カード ===== */
.reservation-container {
    width: 100%;
    max-width: 520px;
    background-color: #FFFFFF;
    padding: 40px;
    border-radius: 12px;
    box-shadow: 0 12px 25px rgba(0, 0, 0, 0.15);
}

/* ===== 見出し ===== */
.reservation-container h2 {
    text-align: center;
    margin-bottom: 32px;
    color: #1E1E1E;
    font-size: 24px;
}

/* ===== フォームグループ ===== */
.reservation-container form > p {
    margin-bottom: 20px;
}

/* ===== ラベル ===== */
.reservation-container p {
    color: #1E1E1E;
    font-size: 15px;
    font-weight: 500;
    line-height: 1.6;
}

/* ===== 入力フォーム ===== */
input[type="date"],
input[type="text"],
select {
    width: 100%;
    margin-top: 8px;
    padding: 12px 14px;
    border-radius: 6px;
    border: 1px solid #CCCCCC;
    font-size: 15px;
    transition: border-color 0.2s;
}

input[type="date"]:focus,
input[type="text"]:focus,
select:focus {
    outline: none;
    border-color: #E60012;
}

/* チェックボックス項目のグループ */
.reservation-container p:has(input[type="checkbox"]) {
    display: flex;
    align-items: center;
    padding: 10px 0;
    margin-bottom: 8px;
}

/* チェックボックス・ラジオ */
input[type="checkbox"],
input[type="radio"] {
    margin-right: 12px;
    transform: scale(1.2);
    accent-color: #E60012;
    cursor: pointer;
}

/* チェックボックス・ラジオのラベル */
input[type="checkbox"] + label,
input[type="radio"] + label {
    cursor: pointer;
}

/* 台車利用セクション */
.trolley-group {
    margin-top: 24px;
    margin-bottom: 20px;
    padding: 18px;
    background-color: #F9F9F9;
    border: 1px solid #CCCCCC;
    border-radius: 8px;
}

.trolley-group > p {
    margin-bottom: 12px;
    font-weight: 600;
}

.trolley-group div {
    display: inline-flex;
    align-items: center;
    margin-right: 24px;
    margin-bottom: 8px;
    font-size: 15px;
    color: #1E1E1E;
    cursor: pointer;
}

/* ボタングループ */
.reservation-container form > p:has(button) {
    margin-bottom: 10px;
    margin-top: 28px;
}

/* 決定ボタン */
button {
    width: 100%;
    padding: 14px;
    background-color: #E60012;
    color: #FFFFFF;
    border: none;
    border-radius: 8px;
    font-size: 16px;
    font-weight: bold;
    cursor: pointer;
    transition: all 0.3s;
}

button:hover {
    opacity: 0.9;
    box-shadow: 0 8px 16px rgba(230, 0, 18, 0.4);
    transform: translateY(-2px);
}

/* 戻るボタン */
button.back {
    width: 100%;
    padding: 14px;
    background-color: #CCCCCC;
    color: #333333;
    margin-top: 12px;
    border-radius: 8px;
    font-size: 16px;
    font-weight: bold;
}

button.back:hover {
    background-color: #BBBBBB;
    box-shadow: 0 8px 16px rgba(0, 0, 0, 0.25);
    transform: translateY(-2px);
}

/* その他入力欄 */
input[type="text"]#content_text {
    margin-top: 8px;
}

/* スマホ対応 */
@media screen and (max-width: 540px) {
    .reservation-container {
        padding: 28px 24px;
    }
    
    .reservation-container h2 {
        font-size: 22px;
        margin-bottom: 28px;
    }
    
    .trolley-group div {
        display: flex;
        margin-right: 0;
        margin-bottom: 10px;
    }
}

@media screen and (max-width: 380px) {
    body {
        padding: 10px;
    }
    
    .reservation-container {
        padding: 24px 20px;
    }
}
</style>

<script>
const reserved = {
<%
if (reservedMap != null) {
    Iterator<Map.Entry<String, List<String>>> it = reservedMap.entrySet().iterator();
    while (it.hasNext()) {
        Map.Entry<String, List<String>> entry = it.next();

        String dateKey = entry.getKey();
        if (dateKey.contains(" ")) {
            dateKey = dateKey.substring(0, 10);
        }
        dateKey = dateKey.replace("/", "-");

        out.print("\"" + dateKey + "\":[");

        List<String> times = entry.getValue();
        for (int i = 0; i < times.size(); i++) {
            out.print("\"" + times.get(i) + "\"");
            if (i < times.size() - 1) out.print(",");
        }
        out.print("]");

        if (it.hasNext()) out.print(",");
    }
}
%>
};
</script>

<title>予約フォーム</title>

</head>
<body>

<jsp:include page="sidebar.jsp" />

<div class="reservation-container">
<h2>予約フォーム</h2>

<form action="confirm.jsp" method="get" onsubmit="return validateForm()">
    <p>日付
        <input type="date" id="reservation-date" name="reservation-date" value="<%= request.getParameter("date") %>" min="">
    </p>

    <select id="reservation-time" name="reservation-time">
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

   <%
String selectedService = (String)request.getAttribute("selectedService");
%>

<p><input type="checkbox" name="content" value="オイル交換" id="cb-oil" <%= "オイル交換".equals(selectedService) ? "checked" : "" %>>オイル交換</p>
<p><input type="checkbox" name="content" value="定期点検" id="cb-inspection" <%= "定期点検".equals(selectedService) ? "checked" : "" %>>定期点検</p>
<p><input type="checkbox" name="content" value="車検" id="cb-shaken" <%= "車検".equals(selectedService) ? "checked" : "" %>>車検</p>
<p><input type="checkbox" name="content" value="修理" id="cb-repair" <%= "修理".equals(selectedService) ? "checked" : "" %>>修理</p>
<p><input type="checkbox" name="content" value="タイヤ交換" id="cb-tire" <%= "タイヤ交換".equals(selectedService) ? "checked" : "" %>>タイヤ交換</p>
    <p>その他<input type="text" id="content_text" name="content_text" placeholder="自由入力（任意）"></p>
    

    <div class="trolley-group">
        <p>台車の利用:</p>
        <div><input type="radio" name="trolley" value="はい">はい</div>
        <div><input type="radio" name="trolley" value="いいえ" checked>いいえ</div>
    </div>

    <p><button type="submit" name="btn" value="reservation-next">予約する</button></p>
    <p><button type="button" class="back" onclick="location.href='top.jsp'">戻る</button></p>
    
</form>

</div>

<script type="text/javascript">
//要素を取得
const dateInput = document.getElementById("reservation-date");
const timeSelect = document.getElementById("reservation-time");

// 予約済み時間をフィルタリングする関数
function filterReservedTimes() {
    const date = dateInput.value;
    
    console.log("選択された日付:", date);
    console.log("この日付の予約済み時間:", reserved[date]);

    // 一旦すべての選択肢を表示に戻す
    for (let opt of timeSelect.options) {
        if (opt.value !== "") {
            opt.style.display = "";
            opt.disabled = false;
            opt.textContent = opt.value;
        }
    }

    // 今日の日付を取得
    const today = new Date();
    const year = today.getFullYear();
    const month = String(today.getMonth() + 1).padStart(2, '0');
    const day = String(today.getDate()).padStart(2, '0');
    const todayStr = year + "-" + month + "-" + day;
    const isToday = (date === todayStr);
    
    // 今日の場合、過去の時間を非表示にする
    if (isToday) {
        const currentHour = today.getHours();
        const currentMinute = today.getMinutes();
        console.log("今日が選択されました。現在時刻:", currentHour + ":" + String(currentMinute).padStart(2, '0'));
        
        for (let opt of timeSelect.options) {
            if (opt.value !== "") {
                const timeParts = opt.value.split(':');
                const optHour = Number(timeParts[0]);
                const optMinute = Number(timeParts[1]);
                
                // 現在時刻以前の時間を非表示（厳密に比較）
                const optTimeInMinutes = optHour * 60 + optMinute;
                const currentTimeInMinutes = currentHour * 60 + currentMinute;
                
                if (optTimeInMinutes <= currentTimeInMinutes) {
                    opt.style.display = "none";
                    opt.disabled = true;
                    console.log("  → " + opt.value + " は過去の時間のため非表示にしました");
                }
            }
        }
    }

    // 日付が選択されている場合のみ予約済み時間をフィルタリング
    if (date && reserved[date]) {
        console.log("予約済み時間を非表示にします:", reserved[date]);
        
        reserved[date].forEach(function(t) {
            for (let opt of timeSelect.options) {
                if (opt.value === t) {
                    opt.style.display = "none";
                    opt.disabled = true;
                    console.log("  → " + t + " を非表示にしました（予約済み）");
                }
            }
        });
    }

    // 選択されている時間が非表示になった場合はリセット
    const selectedOption = timeSelect.options[timeSelect.selectedIndex];
    if (timeSelect.value && selectedOption && selectedOption.style.display === "none") {
        console.log("選択中の時間が予約済みまたは過去の時間のためリセット");
        timeSelect.value = "";
    }
}

// 初期表示時の処理
window.addEventListener("DOMContentLoaded", function() {
    console.log("ページ読み込み完了");
    
    // 今日の日付を取得してmin属性に設定
    const today = new Date();
    const year = today.getFullYear();
    const month = String(today.getMonth() + 1).padStart(2, '0');
    const day = String(today.getDate()).padStart(2, '0');
    const todayStr = year + "-" + month + "-" + day;
    
    dateInput.setAttribute('min', todayStr);
    console.log("最小選択可能日付を設定:", todayStr);
    
    if (dateInput.value) {
        console.log("初期値の日付あり:", dateInput.value);
        filterReservedTimes();
    }
});

// 日付変更時のイベント
dateInput.addEventListener("change", function () {
    const date = this.value;
    
    console.log("=== 日付が変更されました ===");
    console.log("新しい日付:", date);

    // 過去の日付チェック
    if (date) {
        const today = new Date();
        today.setHours(0, 0, 0, 0);
        const selectedDate = new Date(date + "T00:00:00");
        
        if (selectedDate < today) {
            alert("過去の日付は選択できません。");
            this.value = "";
            return;
        }
    }

    // 火曜日チェック
    if (date) {
        const selectedDate = new Date(date + "T00:00:00");
        const day = selectedDate.getDay();
        
        if (day === 2) {
            alert("火曜日は定休日のため選択できません。");
            this.value = "";
            for (let opt of timeSelect.options) {
                if (opt.value !== "") {
                    opt.style.display = "";
                    opt.disabled = false;
                }
            }
            timeSelect.value = "";
            return;
        }
    }

    // 予約済み時間をフィルタリング
    filterReservedTimes();
});

// フォーム送信時のバリデーション
function validateForm() {
    const date = dateInput.value;
    const time = timeSelect.value;
    
    if (!date) {
        alert("日付を選択してください。");
        return false;
    }
    
    if (!time) {
        alert("時間を選択してください。");
        return false;
    }
    
    // 選択された時間が非表示（予約済みまたは過去）でないか確認
    const selectedOption = timeSelect.options[timeSelect.selectedIndex];
    if (selectedOption.style.display === "none" || selectedOption.disabled) {
        alert("選択された時間は予約できません。");
        return false;
    }
    
    return true;
}

//URLパラメータからサービス名を取得してチェックを入れる
window.addEventListener("DOMContentLoaded", function() {
    const urlParams = new URLSearchParams(window.location.search);
    const service = urlParams.get('service');
    
    if (service) {
        console.log("URLパラメータから取得したサービス:", service);
        
        // すべてのチェックボックスを取得
        const checkboxes = document.querySelectorAll('input[name="content"]');
        
        checkboxes.forEach(function(checkbox) {
            if (checkbox.value === service) {
                checkbox.checked = true;
                console.log(service + " にチェックを入れました");
            }
        });
    }
});
</script>

</body>
</html>