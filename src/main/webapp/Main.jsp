<%
    String hal = request.getParameter("halaman");
    String url = "home.jsp"; // Default ke home

    if (hal != null) {
        if (hal.equals("home")) url = "home.jsp";
        else if (hal.equals("about")) url = "About.jsp";
        else if (hal.equals("lapor")) url = "Form_Aspirasi.jsp";
        else if (hal.equals("aspirasi")) url = "Aspirasi_Masuk.jsp";
    }
%>
<jsp:include page="<%= url %>" />