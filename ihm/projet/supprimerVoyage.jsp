<%-- 
    Document   : supprimerVoyage
    Created on : 1 mai 2024, 18:22:46
    Author     : ACER
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="java.io.*" %>
<%@ page import="java.util.*" %>
<%@ page session="true" %>

<%
    Connection con; 
    PreparedStatement pst;
    ResultSet res;
    String sql = "delete from voyage where code_voyage=?";
    String code_voyage = request.getParameter("code_voyage");
    
    Class.forName("com.mysql.cj.jdbc.Driver");
    con = DriverManager.getConnection("jdbc:mysql://localhost:3306/gestion_recette", "root", "");
    pst = con.prepareStatement(sql);
    pst.setString(1, code_voyage);
    pst.executeUpdate();
%>
<script>
    alert("suppression reussi");
    window.location.href="http://localhost:8080/projetJsp/ihm/projet/voyage.jsp";
    
</script>
