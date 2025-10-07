<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head><meta charset="UTF-8"><title>Bài 4 - Đăng nhập</title></head>
<body>
  <h2>Bài 4: Đăng nhập đơn giản</h2>
  <form method="post">
    Tên đăng nhập: <input type="text" name="username" /> <br/><br/>
    Mật khẩu: <input type="password" name="password" /> <br/><br/>
    <button type="submit">Đăng nhập</button>
  </form>
  <%
    if ("POST".equalsIgnoreCase(request.getMethod())) {
      String u = request.getParameter("username");
      String p = request.getParameter("password");
      if ("admin".equals(u) && "123".equals(p)) {
        out.println("<h3 style='color:green'>Đăng nhập thành công</h3>");
      } else {
        out.println("<h3 style='color:red'>Tên đăng nhập hoặc mật khẩu không đúng</h3>");
      }
    }
  %>
  <p><a href="index.jsp">Về trang chủ</a></p>
</body>
</html>
