<%-- 
    Document   : ajoutClient
    Created on : 1 mai 2024, 16:36:50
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
                String requete1 = "INSERT INTO `client`(`matricule`, `nom_client`, `prenom_client`, `cin`, `adresse`, `mail`, `tel`) VALUES (?,?,?,?,?,?,?)";
                                
                String matricule;
                matricule = request.getParameter("matricule");
                String nom_client;
                nom_client = request.getParameter("nom_client");
                String prenom_client;
                prenom_client = request.getParameter("prenom_client");
                String cin;
                cin = request.getParameter("cin");
                String adresse;
                adresse = request.getParameter("adresse");
                String mail;
                mail = request.getParameter("mail");
                String tel;
                tel = request.getParameter("tel");
 
                Class.forName("com.mysql.cj.jdbc.Driver");
                con = DriverManager.getConnection("jdbc:mysql://localhost:3306/gestion_recette", "root", "");
                pst = con.prepareStatement(requete1);
                pst.setString(1,matricule);
                pst.setString(2,nom_client);
                pst.setString(3,prenom_client);
                pst.setString(4,cin);
                pst.setString(5,adresse);
                pst.setString(6,mail);
                pst.setString(7,tel);
                pst.executeUpdate();          
%>
 <script>
     alert("modification réussi");
                        window.location.href="http://localhost:8080/projetJsp/ihm/projet/gestionRecette.jsp";
                         
                    </script>
               <%
                }
                   
        %>
