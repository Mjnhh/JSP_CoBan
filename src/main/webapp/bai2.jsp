<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head><meta charset="UTF-8"><title>Bài 2 - Chẵn/Lẻ</title></head>
<body>
  <h2>Bài 2: Kiểm tra số chẵn hay lẻ</h2>
  <form method="post">
    Nhập số nguyên: <input type="text" name="n" />
    <button type="submit">Kiểm tra</button>
  </form>
  <%
    if ("POST".equalsIgnoreCase(request.getMethod())) {
      try {
        int n = Integer.parseInt(request.getParameter("n"));
        String msg = (n % 2 == 0) ? "Đây là số chẵn" : "Đây là số lẻ";
        out.println("<h3>" + msg + "</h3>");
      } catch (Exception e) {
        out.println("<p style='color:red'>Vui lòng nhập số nguyên hợp lệ.</p>");
      }
    }
  %>
  <p><a href="index.jsp">Về trang chủ</a></p>
</body>
</html>
