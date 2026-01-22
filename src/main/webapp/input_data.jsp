<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<style>
/* ===== リセット ===== */
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

/* ===== 全体 ===== */
body {
    font-family: "Segoe UI", "Hiragino Kaku Gothic ProN", "Meiryo", sans-serif;
    background-color: #F4F7F6;
    color: #2C3E50;
    min-height: 100vh;
    padding: 40px 20px;
}

/* ===== タイトル ===== */
h1 {
    text-align: center;
    font-size: 40px;
    margin-bottom: 30px;
    font-weight: bold;
}

/* ===== メインフォーム ===== */
.main-form {
    max-width: 900px;
    margin: 0 auto;
    background-color: #ffffff;
    padding: 40px 50px;
    border-radius: 16px;
    box-shadow: 0 10px 30px rgba(44, 62, 80, 0.2);
    display: flex;
    flex-direction: column;
    gap: 30px;
}

/* 戻るフォームは装飾しない */
.back-form {
    background: none;
    box-shadow: none;
    padding: 0;
}


/* ===== 見出し ===== */
h2 {
    font-size: 26px;
    padding-left: 15px;
    border-left: 6px solid #3498DB;
}

h3 {
    font-size: 20px;
    margin-bottom: 10px;
}

/* ===== ラジオ ===== */
.radio-group {
    display: flex;
    flex-direction: column;
    gap: 15px;
    padding-left: 15px;
}

.radio-group label {
    display: flex;
    align-items: center;
    gap: 10px;
    cursor: pointer;
}

input[type="radio"] {
    accent-color: #3498DB;
    width: 18px;
    height: 18px;
}

/* ===== セレクト ===== */
.select-row {
    padding-left: 15px;
}

select {
    width: 100%;
    max-width: 350px;
    padding: 12px 16px;
    border: 2px solid #3498DB;
    border-radius: 8px;
    font-size: 16px;
}

select:focus {
    outline: none;
    border-color: #2C3E50;
}

/* ===== ナンバー ===== */
input[name="number"] {
    width: 120px;
    padding: 12px;
    font-size: 16px;
    border: 2px solid #3498DB;
    border-radius: 8px;
    margin-left: 15px;
}

/* ===== 個人情報 ===== */
.form-row {
    display: grid;
    grid-template-columns: 160px 1fr;
    align-items: center;
    gap: 20px;
    padding-left: 15px;
}

.form-row label {
    font-weight: bold;
    text-align: right;
}

.form-row input {
    max-width: 400px;
    padding: 12px 16px;
    border: 2px solid #3498DB;
    border-radius: 8px;
    font-size: 16px;
}

.form-row input:focus {
    outline: none;
    border-color: #2C3E50;
}

/* ===== 下部ボタン横並び ===== */
.button-row {
    display: flex;
    justify-content: center;
    gap: 30px;
    margin-top: 40px;
}

/* 戻るボタン */
.back-btn {
    padding: 16px 40px;
    font-size: 20px;
    color: #2C3E50;
    background-color: #ffffff;
    border: 2px solid #3498DB;
    border-radius: 40px;
    cursor: pointer;
    transition: 0.3s;
}

.back-btn::before {
    content: "← ";
}

.back-btn:hover {
    background-color: #EAF2FB;
}

/* 登録ボタン */
.submit-btn {
    padding: 16px 60px;
    font-size: 22px;
    font-weight: bold;
    color: #ffffff;
    background-color: #3498DB;
    border: none;
    border-radius: 40px;
    cursor: pointer;
    transition: 0.3s;
}

.submit-btn::before {
    content: none;
}

.submit-btn:hover {
    background-color: #2f89c6;
}

/* ===== レスポンシブ ===== */
@media (max-width: 768px) {
    .form-row {
        grid-template-columns: 1fr;
    }

    .form-row label {
        text-align: left;
    }

    .button-row {
        flex-direction: column;
        gap: 20px;
    }

    .back-btn,
    .submit-btn {
        width: 100%;
    }
}


</style>
<title>登録</title>
</head>
<body>

<jsp:include page="corporation_sidebar.jsp" />

<h1>登録</h1>


<form action="./Input_data_Servlet" method="get" class="main-form">

<!-- 車に関する情報 -->


<h2>契約情報</h2>
<div class="radio-group">
    <label><input type="radio" name="contract" value="リース契約">リース契約</label>
    <label><input type="radio" name="contract" value="中古車or新車を購入">中古車or新車を購入</label>
</div>

<h3>車種</h3>


<h2>車両情報</h2>

<div class="select-row">
<h3>車種</h3>
<select name="carname">
<option value="">----------------</option>
<option value="SUZUKI">SUZUKI</option>
<option value="NISSAN">NISSAN</option>
<option value="TOYOTA">TOYOTA</option>
<option value="HONDA">HONDA</option>
<option value="MAZDA">MAZDA</option>
<option value="三菱">三菱</option>
<option value="ダイハツ">ダイハツ</option>
</select>
</div>

<h2>ナンバー登録</h2>
<input type="text" name="number" value="" maxlength="4">

<!-- 個人情報に関する入力 -->


<h2>個人情報</h2>

<div class="form-row">
    <label>名前</label>
    <input type="text" name="name">
</div>

<div class="form-row">
    <label>電話番号</label>
    <input type="tel" name="tel">
</div>

<div class="form-row">
    <label>メールアドレス</label>
    <input type="email" name="email">
</div>

<div class="form-row">
<label>パスワード</label>
<input type="pass" name="password">
</div>


<div class="button-row">
    <button
        type="button"
        class="back-btn"
        onclick="location.href='<%= request.getContextPath() %>/Corporation_Start_Servlet'">
        戻る
    </button>

    <button type="submit" class="submit-btn">
        登録
    </button>
</div>
</form>



</body>
</html>