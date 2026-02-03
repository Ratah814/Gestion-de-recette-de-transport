<%-- 
    Document   : confirm_delete
    Created on : 4 mai 2024, 19:29:26
    Author     : ACER
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="java.io.*" %>
<%@ page import="java.util.*" %>
<%@ page session="true" %>
<%
   String login;
                login = request.getParameter("login");
                String password;
                password = request.getParameter("password");
   
   try{
	  Connection con; 
                PreparedStatement pst;
                ResultSet res;
                String requete = "select * from login where login=? and password=?";
	   Class.forName("com.mysql.cj.jdbc.Driver");
                con = DriverManager.getConnection("jdbc:mysql://localhost:3306/gestion_recette", "root", "");
                pst = con.prepareStatement(requete);
                pst.setString(1,login);
                pst.setString(2,password);
	  
	   res= pst.executeQuery();
	   if(res.next()){
		   
		   %>
		   <script type="text/javascript">
	     
	       window.location.href="http://localhost:8080/projetJsp/ihm/projet/histogramme.jsp"
	     </script>
		   <%
		   %>
		  <!DOCTYPE html>
		   <%
}else{
		   %>
		   <script type="text/javascript">
	      alert("verrifier votre nom ou mot de passe")
	       window.location.href="http://localhost:8080/projetJsp/ihm/projet/login.jsp"
	     </script>
		   <%
		
	   }
	   
   }catch(Exception e){
	   out.println(e);
	   
	   

   }
   
%>

 