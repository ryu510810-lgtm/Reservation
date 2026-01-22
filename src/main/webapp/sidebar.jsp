<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ja">
<head>
<meta charset="UTF-8">
<style>
/* ===== サイドバー ===== */
.sidebar {
    width: 200px;
    min-height: 100vh;
    padding: 20px;
    background-color: #ececec; /* 薄いグレー */
    box-sizing: border-box;
    position: fixed;
    top: 0;
    left: 0;
    font-family: "Segoe UI", "Hiragino Kaku Gothic ProN", sans-serif;
    overflow-y: auto;
}

/* ボタン共通 */
.nav-button {
    width: 100%;
    padding: 12px 0;
    font-size: 16px;
    border: none;
    border-radius: 8px;
    cursor: pointer;
    margin-bottom: 16px;
    transition: all 0.3s;
    font-weight: bold;
}

.nav-button:hover {
    opacity: 0.9;
    box-shadow: 0 8px 16px rgba(0, 0, 0, 0.2);
    transform: translateY(-2px);
}

/* ボタンカラー */
.btn-booking,
.btn-home {
    background-color: #E60012;
    color: #FFFFFF;
}

.btn-booking:hover,
.btn-home:hover {
    box-shadow: 0 8px 16px rgba(230, 0, 18, 0.4);
}

.btn-history,
.btn-contract,
.btn-logout {
    background-color: #CCCCCC;
    color: #333333;
}

.btn-history:hover,
.btn-contract:hover,
.btn-logout:hover {
    background-color: #BBBBBB;
    box-shadow: 0 8px 16px rgba(0, 0, 0, 0.25);
}

/* スマホ対応 */
@media screen and (max-width: 480px) {
    .sidebar {
        width: 100%;
        position: relative;
        height: auto;
    }
    
    .nav-button {
        display: inline-block;
        width: auto;
        margin-right: 10px;
        margin-bottom: 12px;
    }
}
</style>
<title>サイドバー</title>
</head>
<body>

<div class="sidebar">

    <form action="top.jsp" method="get">
        <button class="nav-button btn-home">ホーム</button>
    </form>

    <form action="./Top_Servlet" method="get">
        <button class="nav-button btn-booking">予約</button>
    </form>

    <form action="History_Servlet" method="get">
        <button class="nav-button btn-history">履歴</button>
    </form>

    <form action="Contract_details_Servlet" method="get">
        <button class="nav-button btn-contract">契約内容</button>
    </form>

    <form action="Logout_Servlet" method="get">
        <button class="nav-button btn-logout">ログアウト</button>
    </form>

</div>

</body>
</html>
