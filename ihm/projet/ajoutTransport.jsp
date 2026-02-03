<%-- 
    Document   : ajoutTransport
    Created on : 1 mai 2024, 17:49:42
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
                String requete1 = "INSERT INTO `transport`(`num_transport`, `nom_transport`, `design_transport`) VALUES (?,?,?)";
                                
                String num_transport;
                num_transport = request.getParameter("num_transport");
                String nom_transport;
                nom_transport = request.getParameter("nom_transport");
                String design_transport;
                design_transport = request.getParameter("design_transport");
                
               
                Class.forName("com.mysql.cj.jdbc.Driver");
                con = DriverManager.getConnection("jdbc:mysql://localhost:3306/gestion_recette", "root", "");
                pst = con.prepareStatement(requete1);
                pst.setString(1,num_transport);
                pst.setString(2,nom_transport);
                pst.setString(3,design_transport);
                pst.executeUpdate();          
%>
                    <script>
                        alert("ajout réussi");
                        window.location.href="http://localhost:8080/projetJsp/ihm/projet/transport.jsp";
                         
                    </script>
               <%
                }
                   
        %>
       