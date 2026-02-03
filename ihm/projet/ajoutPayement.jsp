<%-- 
    Document   : ajoutPayement
    Created on : 1 mai 2024, 17:27:34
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
                 if (request.getParameter("bouton") != null) {
                String code_payement;
                code_payement = request.getParameter("code_payement");
               String date = request.getParameter("date_payement");
                String matricule;
                matricule = request.getParameter("matricule");
                String num_billet;
                num_billet = request.getParameter("num_billet");
               
                String montant_paye;
                montant_paye = request.getParameter("montant_paye");
                double prix;
    
                String prixBilletQuery = "SELECT prix FROM billet WHERE num_billet = ?";
                Class.forName("com.mysql.cj.jdbc.Driver");
                con = DriverManager.getConnection("jdbc:mysql://localhost:3306/gestion_recette", "root", "");
                pst = con.prepareStatement(prixBilletQuery);
                pst.setString(1, num_billet);
                //pst.setDouble(2,prix);
                res = pst.executeQuery();
                 while (res.next()) {
                    prix = res.getDouble("prix");
                    double Reste = prix;
                

   
                double reste = prix - Double.parseDouble(montant_paye);


    
                 String requete1 = "INSERT INTO payement(code_payement, matricule, montant_paye,reste, num_billet, date_payement) VALUES (?,?,?,?,?,?)";
                pst = con.prepareStatement(requete1);
                pst.setString(1, code_payement);
                pst.setString(2, matricule);
                pst.setString(3, montant_paye);
                pst.setDouble(4, reste);
                pst.setString(5, num_billet);
                pst.setString(6, date);
                
                pst.executeUpdate();
}
    
    %>
    <script>
        alert("Ajout réussi");
        window.location.href = "http://localhost:8080/projetJsp/ihm/projet/payement.jsp";
    </script>
    
    <%
      
}
%>





