<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<h1>お問い合わせ履歴</h1>


<c:choose>
<c:when test="${not empty inquiries}">
<c:forEach var="inq" items="${inquiries}" varStatus="status">
<div class="display-info">
    <p><strong>お問い合わせ #${status.count}</strong></p>
    <p><strong>名前:</strong> <c:out value='${inq.name}'/></p>
    <p><strong>メールアドレス:</strong> <c:out value='${inq.email}'/></p>
    <p><strong>内容:</strong></p>
    <pre><c:out value='${inq.content}'/></pre>
    <p><strong>添付ファイル:</strong>
    <c:choose>
    <c:when test='${not empty inq.attachmentFileName}'>
    <a href='${pageContext.request.contextPath}/uploads/${inq.attachmentFileName}' target="_blank">
    <c:out value='${inq.attachmentFileName}'/>
    </a>
    </c:when>
    <c:otherwise>なし</c:otherwise>
    </c:choose>
    </p>
    <p><strong>ステータス:</strong> <c:out value='${inq.status}'/></p>


    <form action="../inquiry" method="post">
        <input type="hidden" name="action" value="updateStatus" />
        <input type="hidden" name="index" value="${status.index}" />
        <label for="newStatus-${status.index}">ステータス変更:</label>
        <select id="newStatus-${status.index}" name="newStatus">
            <option value="新規" ${inq.status == '新規' ? 'selected' : ''}>新規</option>
            <option value="対応中" ${inq.status == '対応中' ? 'selected' : ''}>対応中</option>
            <option value="完了" ${inq.status == '完了' ? 'selected' : ''}>完了</option>
        </select>
        <div class="button-group" style="margin-top:12px;">
            <input type="submit" value="更新" />
        </div>
    </form>
    </div>
    <hr />
    </c:forEach>
    </c:when>
    <c:otherwise>
    <p>まだお問い合わせはありません。</p>
    </c:otherwise>
    </c:choose>
<div class="button-group">
<a class="button secondary" href="../index.jsp">お問い合わせフォームに戻る</a>
</div>
</div>
</body>
</html>