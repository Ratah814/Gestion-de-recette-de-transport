<%-- 
    Document   : supprimerClient
    Created on : 1 mai 2024, 16:03:11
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
                String requete1 = "delete from client where matricule=?";
                                
                String matricule;
                matricule = request.getParameter("matricule");
                
               
                Class.forName("com.mysql.cj.jdbc.Driver");
                con = DriverManager.getConnection("jdbc:mysql://localhost:3306/gestion_recette", "root", "");
                pst = con.prepareStatement(requete1);
                pst.setString(1,matricule);
                pst.executeUpdate();          
%>
                    <script>
                        alert("suppression réussi");
                        window.location.href="http://localhost:8080/projetJsp/ihm/projet/gestionRecette.jsp";
                         
                    </script>

