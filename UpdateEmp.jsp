<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.sql.*" %>
<%@ page import="java.math.BigDecimal" %>

<%
    request.setCharacterEncoding("UTF-8");

    String eno = request.getParameter("txtEno");
    String name = request.getParameter("txtName");
    String ageStr = request.getParameter("txtAge");
    String desg = request.getParameter("txtDesg");
    String salStr = request.getParameter("txtSal");

    if (eno == null || name == null || ageStr == null ||
        desg == null || salStr == null ||
        eno.trim().isEmpty() || name.trim().isEmpty() ||
        ageStr.trim().isEmpty() || desg.trim().isEmpty() ||
        salStr.trim().isEmpty()) {

        out.println("<h3>Please fill in all fields.</h3>");
    } else {

        try {
            int age = Integer.parseInt(ageStr);
            BigDecimal salary = new BigDecimal(salStr);

            if (age < 18 || salary.compareTo(BigDecimal.ZERO) < 0) {
                out.println("<h3>Invalid age or salary.</h3>");
            } else {

                Class.forName("com.mysql.cj.jdbc.Driver");

                String url = "jdbc:mysql://localhost:3306/empdb?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";

                try (
                    Connection con = DriverManager.getConnection(
                        url, "root", "YOUR_PASSWORD"
                    );

                    PreparedStatement pst = con.prepareStatement(
                        "UPDATE emp SET ename=?, age=?, desg=?, salary=? WHERE empid=?"
                    )
                ) {

                    pst.setString(1, name.trim());
                    pst.setInt(2, age);
                    pst.setString(3, desg.trim());
                    pst.setBigDecimal(4, salary);
                    pst.setString(5, eno.trim());

                    int rows = pst.executeUpdate();

                    if (rows > 0) {
                        out.println("<h2>Employee record updated successfully!</h2>");
                    } else {
                        out.println("<h2>Employee record does not exist!</h2>");
                    }
                }
            }

        } catch (NumberFormatException e) {
            out.println("<h3>Please enter valid numeric values.</h3>");

        } catch (Exception e) {
            out.println("<h3>Error: " + e.getMessage() + "</h3>");
        }
    }
%>

<br>
<a href="index.html">Go Back</a>
