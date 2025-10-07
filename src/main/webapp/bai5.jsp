<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head><meta charset="UTF-8"><title>Bài 5 - Điểm TB & Xếp loại</title></head>
<body>
  <h2>Bài 5: Tính điểm trung bình và xếp loại</h2>
  <form method="post">
    Toán: <input type="text" name="toan" /> <br/><br/>
    Lý: <input type="text" name="ly" /> <br/><br/>
    Hóa: <input type="text" name="hoa" /> <br/><br/>
    <button type="submit">Tính</button>
  </form>
  <%
    if ("POST".equalsIgnoreCase(request.getMethod())) {
      try {
        double toan = Double.parseDouble(request.getParameter("toan"));
        double ly = Double.parseDouble(request.getParameter("ly"));
        double hoa = Double.parseDouble(request.getParameter("hoa"));
        if (toan < 0 || toan > 10 || ly < 0 || ly > 10 || hoa < 0 || hoa > 10) {
          out.println("<p style='color:red'>Điểm phải trong khoảng 0 đến 10.</p>");
        } else {
          double tb = (toan + ly + hoa) / 3.0;
          String xl;
          if (tb >= 8) xl = "Giỏi";
          else if (tb >= 6.5) xl = "Khá";
          else if (tb >= 5) xl = "Trung bình";
          else xl = "Yếu";
          out.println("<h3>Điểm trung bình: " + String.format("%.2f", tb) + "</h3>");
          out.println("<h3>Xếp loại: " + xl + "</h3>");
        }
      } catch (Exception e) {
        out.println("<p style='color:red'>Vui lòng nhập điểm hợp lệ (số).</p>");
      }
    }
  %>
  <p><a href="index.jsp">Về trang chủ</a></p>
</body>
</html>
