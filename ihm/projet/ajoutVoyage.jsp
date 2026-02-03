<%-- 
    Document   : ajoutVoyage
    Created on : 1 mai 2024, 18:06:07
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
                String requete1 = "INSERT INTO `voyage`(`code_voyage`, `date_voyage`,`lieu_voyage`, `matricule`, `num_transport`) VALUES (?,?,?,?,?)";
                                
                String code_voyage;
                code_voyage = request.getParameter("code_voyage");
                String lieu_voyage;
                lieu_voyage = request.getParameter("lieu_voyage");
                String date_voyage=request.getParameter("date_voyage");
                String matricule;
                matricule = request.getParameter("matricule");
                String num_transport;
                num_transport = request.getParameter("num_transport");
               
                Class.forName("com.mysql.cj.jdbc.Driver");
                con = DriverManager.getConnection("jdbc:mysql://localhost:3306/gestion_recette", "root", "");
                pst = con.prepareStatement(requete1);
                pst.setString(1,code_voyage);
                pst.setString(2,date_voyage);
                pst.setString(3,lieu_voyage);
                pst.setString(4,matricule);
                pst.setString(5,num_transport);
                pst.executeUpdate();          
%>
                    <script>
                         alert("ajout réussi");
                         window.location.href="http://localhost:8080/projetJsp/ihm/projet/voyage.jsp";
                    </script>
               <%
                }
                   
        %>

