<%-- 
    Document   : exemple
    Created on : 8 mai 2024, 15:39:55
    Author     : ACER
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="java.io.*" %>
<%@ page import="java.util.*" %>
<%@ page session="true" %>
<%
public class PDFGenerator {
        public static void main(String[] args) throws Exception {
        String url = "http://localhost:8080/projetJsp/ihm/templates/rapport1.jsp";
        String outputFile = "rapport1.pdf";
        OutputStream os = new FileOutputStream(outputFile);
        ITextRenderer renderer = new ITextRenderer();
        renderer.setDocument(url); renderer.layout();
        renderer.createPDF(os); os.close();
        } }
%>
<%}%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    
    <style> /* Styles pour la boîte modale */ 
      .modal { 
          display: none; /* Masquer par défaut */ 
          position: fixed;
          z-index: 1;
          left: 0;
          top: 0;
          width: 100%;
          height: 100%;
          overflow: auto;
          background-color: rgba(0, 0, 0, 0.4); }
      .modal-content {
          background-color: #fefefe;
          margin: 15% auto;
          padding: 20px;
          border: 1px solid #888;
          width: 80%;
          max-width: 400px;
          text-align: center; }
      .close {
          color: #aaa;
          float: right;
          font-size: 28px;
          font-weight: bold; }
      .close:hover, .close:focus { 
          color: black; 
          text-decoration: none;
          cursor: pointer; }
    </style>
        </head>
        <body> 
            <h1>Confirmer la suppression</h1>
            <p>Voulez-vous vraiment supprimer ce billet ?</p> 
            <% String num_billet = request.getParameter("num_billet"); 
            Connection con = null; 
            PreparedStatement statement = null;
            ResultSet res = null; 
            try { Class.forName("com.mysql.cj.jdbc.Driver"); 
                con = DriverManager.getConnection("jdbc:mysql://localhost:3306/gestion_recette", "root", ""); 
                statement = con.prepareStatement("select * from billet where num_billet = ?"); statement.setString(1, num_billet);
                res = statement.executeQuery();
                if (res.next()) {
                String prix = res.getString("prix"); %>
                <p>N° billet : <%=num_billet%></p> 
                <p>Prix : <%=prix%></p>
                <button onclick="openModal()">Confirmer</button> 
                <a href="billet.jsp">Annuler</a> 
                <div id="myModal" class="modal"> 
                    <div class="modal-content"> 
                        <span class="close" onclick="closeModal()">&times;</span>
                        <p>Voulez-vous vraiment supprimer ce billet ?</p>
                         <form action="" method="post">
                         <input type="hidden" name="num_billet" value="<%=num_billet%>"> 
                        <button type="submit">Confirmer</button> </form>
                    </div>
                </div>
<script> 
    function openModal() { 
    document.getElementById("myModal").style.display = "block"; }
// Fonction pour fermer la boîte modale 
    function closeModal() { document.getElementById("myModal").style.display = "none"; } 
</script> 
<% 
    }
} catch (Exception e) { 
    e.printStackTrace(); 
} finally { 
    try { if (res != null) res.close();
    if (statement != null) statement.close();
    if (con != null) con.close(); 
} catch (SQLException e) { e.printStackTrace(); 
} 
}
%> 
   
    </body>
</html>
    
                            <label id="bouton" name="btn" onclick="openModal('<%=num_billet%>')"><a data-toggle="tooltip" title="Modifier" ><img src="../dist/img/ed1.png" alt=""/></a></label>
                                  <div id="myModal<%=num_billet%>" class="modal">
  
                                <form class="modal-content animate "  action="modifierBillet.jsp?num_billet=<%=num_billet%>" method="post" >
                                    <div class="imgcontainer">
                                        <span onclick="closeModal('<%=num_billet%>')" class="close" title="Close Modal">&times;</span>
                                        <h3>Modification billet</h3>
                                    </div>
                                        
                                <div class="add-product">
                                    <div class="card-body card-center">
                                        <form method="POST" action="#" class="needs-validation" novalidate="">
                                            
                                            <div class="form-group">
                                                
                                                <label for="prix">Prix</label>
                                                <%
                                            num_billet= request.getParameter("num_billet");
                                           Class.forName("com.mysql.jdbc.Driver");
                                           con= DriverManager.getConnection("jdbc:mysql://localhost:3306/gestion_recette", "root", "");

                                           PreparedStatement pst= con.prepareStatement("Select prix from billet where num_billet=?");
                                           pst.setString( 1,num_billet); 
                                           ResultSet  resu= pst.executeQuery();
                                           while( resu.next()){


                                            %>
                                                <input id="prix" type="text" class="form-control" name="prix" value="<%=resu.getString("prix")%>" tabindex="1"  required autofocus>
          
                                                <div class="invalid-feedback">
                                                     Veuillez remplir le prix! 
                                                </div>
                                                  <%
                }
                   
    %>
                                            </div>            
           
                                        <div class="row">
                                            <div class="form-group col-4">
                                                <button type="submit" class="btn btn-primary btn-block p-1" name="bouton" tabindex="4">
                                                Enregistrer</button>
                                            </div>
                                        <div class="form-group col-4">
                                            <div class="container" style="background-color:#f1f1f1 ; width:100%">
                                                <button type="button" class="btn btn-secondary btn-block p-1" onclick="closeModal('<%=num_billet%>')" class="cancelbtn">Annuler</button>
                                            </div></div></div></form></div></div></form></div>
                      
                            
