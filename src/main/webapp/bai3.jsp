<%@ page import="java.time.LocalDateTime,java.time.format.DateTimeFormatter" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head><meta charset="UTF-8"><title>Bài 3 - Ngày giờ</title></head>
<body>
  <h2>Bài 3: Hiển thị ngày giờ hiện tại</h2>
  <%
    LocalDateTime now = LocalDateTime.now();
    String ts = now.format(DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm:ss"));
  %>
  <h3><%= ts %></h3>
  <p>F5 (reload) để cập nhật thời gian.</p>
  <p><a href="index.jsp">Về trang chủ</a></p>
</body>
</html>
