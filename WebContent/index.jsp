<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="ja">
<head>
<meta charset="UTF-8" />
<title>お問い合わせフォーム</title>
<link rel="stylesheet" href="style.css" />
</head>
<body>
<div class="container">
<h1>お問い合わせフォーム</h1>


<c:if test="${not empty errorMessage}">
<div class="error-message">${errorMessage}</div>
</c:if>


<form action="inquiry" method="post" enctype="multipart/form-data">
<p>
<label for="name">名前</label>
<input type="text" id="name" name="name" value="<c:out value='${inquiry.name}'/>" />
<c:if test="${not empty errors.name}"><span class="error-message">${errors.name}</span></c:if>
</p>


<p>
<label for="email">メールアドレス</label>
<input type="email" id="email" name="email" value="<c:out value='${inquiry.email}'/>" />
<c:if test="${not empty errors.email}"><span class="error-message">${errors.email}</span></c:if>
</p>


<p>
<label for="content">内容</label>
<textarea id="content" name="content"><c:out value='${inquiry.content}'/></textarea>
<c:if test="${not empty errors.content}"><span class="error-message">${errors.content}</span></c:if>
</p>


<p>
<label for="attachment">添付ファイル (任意)</label>
<input type="file" id="attachment" name="attachment" />
</p>


<p>
<label for="captcha">スパム対策: <strong>${captchaQuestion}</strong></label>
<input type="text" id="captcha" name="captcha" placeholder="答えを入力" />
<c:if test="${not empty errors.captcha}"><span class="error-message">${errors.captcha}</span></c:if>
</p>


<div class="button-group">
<input type="submit" value="確認へ" />
<a class="button secondary" href="inquiry?action=history">お問い合わせ履歴を見る</a>
</div>
</form>
</div>
</body>
</html>