<%-- 
    Document   : ajoutBillet
    Created on : 8 mai 2024, 12:03:29
    Author     : ACER
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="java.io.*" %>
<%@ page import="java.util.*" %>
<%@ page session="true" %>
<%
            if(request.getParameter("bouton")!= null){
                Connection con; 
                PreparedStatement pst;
                ResultSet res;
                String requete1 = "INSERT INTO `billet`(`num_billet`, `prix`) VALUES (?,?)";
                                
                String num_billet;
                num_billet = request.getParameter("num_billet");
                String prix;
                prix = request.getParameter("prix");
               
               
                Class.forName("com.mysql.cj.jdbc.Driver");
                con = DriverManager.getConnection("jdbc:mysql://localhost:3306/gestion_recette", "root", "");
                pst = con.prepareStatement(requete1);
                pst.setString(1,num_billet);
                pst.setString(2,prix);
                
                pst.executeUpdate();          
%>
                    <script>
                         alert("ajout réussi");
                         window.location.href="http://localhost:8080/projetJsp/ihm/projet/billet.jsp";
                    </script>
               <%
                }
                   
        %>

