<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head><meta charset="UTF-8"><title>Bài 1 - Tính tổng</title></head>
<body>
  <h2>Bài 1: Tính tổng hai số</h2>
  <form method="post">
    Số a: <input type="text" name="a" /> <br/><br/>
    Số b: <input type="text" name="b" /> <br/><br/>
    <button type="submit">Tính tổng</button>
  </form>
  <%
    if ("POST".equalsIgnoreCase(request.getMethod())) {
      try {
        int a = Integer.parseInt(request.getParameter("a"));
        int b = Integer.parseInt(request.getParameter("b"));
        int sum = a + b;
        out.println("<h3>Kết quả: " + a + " + " + b + " = " + sum + "</h3>");
      } catch (Exception e) {
        out.println("<p style='color:red'>Vui lòng nhập số nguyên hợp lệ.</p>");
      }
    }
  %>
  <p><a href="index.jsp">Về trang chủ</a></p>
</body>
</html>
