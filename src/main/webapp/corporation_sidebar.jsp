<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ja">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<style>
    /* サイドバー本体 */
    .sidebar {
        width: 220px;
        height: 100vh;
        background-color: #2C3E50; /* メインカラー */
        padding: 20px;
        box-sizing: border-box;
        position: fixed;
        top: 0;
        left: 0;
    }

    /* サイドバー内の段落 */
    .sidebar p {
        margin: 0 0 15px 0;
    }

    /* サイドバーのボタン */
    .sidebar button {
        width: 100%;
        padding: 12px 0;
        background-color: #3498DB; /* プライマリーカラー */
        color: #ffffff;
        border: none;
        border-radius: 4px;
        font-size: 16px;
        cursor: pointer;
        transition: background-color 0.3s ease;
    }

    /* ホバー時 */
    .sidebar button:hover {
        background-color: #2f89c6;
    }

    /* スマホ対応 */
    @media screen and (max-width: 768px) {
        .sidebar {
            width: 180px;
            padding: 15px;
        }

        .sidebar button {
            font-size: 14px;
            padding: 10px 0;
        }
    }
</style>

<title>予約</title>
</head>
<body>

<form action="./Corporation_Midway_Servlet" method="get">
    <div class="sidebar">
        <p><button type="submit" name="btn" value="home">ホーム</button></p>
        <p><button type="submit" name="btn" value="date">登録</button></p>
        <p><button type="submit" name="btn" value="ReservationStatus">予約状況</button></p>
        <p><button type="submit" name="btn" value="history">予約履歴</button></p>
        <p><button type="submit" name="btn" value="serch">ユーザー検索</button></p>
        <p><button type="submit" name="btn" value="delete">削除</button></p>
    </div>
</form>

</body>
</html>
