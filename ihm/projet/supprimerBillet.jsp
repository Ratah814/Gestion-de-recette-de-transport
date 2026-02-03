<%-- 
    Document   : supprimerBillet
    Created on : 12 mai 2024, 12:40:27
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
    String sql = "delete from billet where num_billet=?";
    String num_billet = request.getParameter("num_billet");
    
    Class.forName("com.mysql.cj.jdbc.Driver");
    con = DriverManager.getConnection("jdbc:mysql://localhost:3306/gestion_recette", "root", "");
    pst = con.prepareStatement(sql);
    pst.setString(1, num_billet);
    pst.executeUpdate();
%>
<script>
    alert("suppression reussi");
    window.location.href="http://localhost:8080/projetJsp/ihm/projet/billet.jsp";
    
</script>

