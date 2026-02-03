<%-- 
    Document   : supprimerPayement
    Created on : 2 mai 2024, 17:13:02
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
                String requete1 = "delete from payement where id=?";
                                
                String id;
                id = request.getParameter("id");
                
               
                Class.forName("com.mysql.cj.jdbc.Driver");
                con = DriverManager.getConnection("jdbc:mysql://localhost:3306/gestion_recette", "root", "");
                pst = con.prepareStatement(requete1);
                pst.setString(1,id);
                pst.executeUpdate();          
%>
                    <script>
                        alert("suppression réussi");
                        window.location.href="http://localhost:8080/projetJsp/ihm/projet/payement.jsp";
                         
                    </script>

