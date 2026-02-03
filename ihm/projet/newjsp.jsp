<%-- 
    Document   : newjsp
    Created on : 8 mai 2024, 15:27:41
    Author     : ACER
--%>

<%@page import="org.w3c.dom.Document"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="java.io.*" %>
<%@ page import="java.util.*" %>
<%@ page session="true" %> 

<%
    // Données de la liste (exemple)
    List<String[]> dataList = new ArrayList<>();
    dataList.add(new String[]{"Nom", "Age", "Ville"});
    dataList.add(new String[]{"Alice", "25", "Paris"});
    dataList.add(new String[]{"Bob", "30", "New York"});
    dataList.add(new String[]{"Charlie", "35", "Londres"});
    
    // Création du document PDF
    Document document = new Document();
    ByteArrayOutputStream baos = new ByteArrayOutputStream();
    PdfWriter.getInstance(document, baos);
    document.open();
    
    // Création de la table
    PdfPTable table = new PdfPTable(3); // 3 colonnes pour nom, age et ville
    
    // Ajout des en-têtes de colonnes
    for (String header : dataList.get(0)) {
        table.addCell(header);
    }
    
    // Ajout des données de la liste à la table
    for (int i = 1; i < dataList.size(); i++) {
        String[] rowData = dataList.get(i);
        for (String cellData : rowData) {
            table.addCell(cellData);
        }
    }
    
    // Ajout de la table au document
    document.add(table);
    
    // Fermeture du document
    document.close();
    
    // Envoi du contenu au navigateur en tant que PDF
    response.setContentType("application/pdf");
    response.setHeader("Content-Disposition", "inline; filename=\"liste.pdf\"");
    response.setContentLength(baos.size());
    OutputStream output = response.getOutputStream();
    baos.writeTo(output);
    out.flush();
    out.close();
%>


<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>

    </head>
            <div class="pdf-viewer-area mg-b-15">
            <div class="container-fluid">
                <div class="row">
                    <div class="col-lg-2 col-md-2 col-sm-2 col-xs-2">
                    </div>
                    <div class="col-lg-8 col-md-8 col-sm-8 col-xs-8">
                        <div class="pdf-single-pro">
                            <a class="media" href="#"></a>
                        </div>
                    </div>
                    <div class="col-lg-2 col-md-2 col-sm-2 col-xs-2">
                    </div>
                </div>
            </div>
        </div> 

    <body>

<script src="../pdf/pdf-active.js" type="text/javascript"></script>
<script src="../pdf/jquery.media.js" type="text/javascript"></script>
Ajoutez la dépendance Flying Saucer dans votre projet :

xml

Copy code

 

Utilisez le code suivant pour générer un PDF à partir de votre page JSP :

java

Copy code

import java.io.*; import org.xhtmlrenderer.pdf.ITextRenderer; public class PDFGenerator { public static void main(String[] args) throws Exception { String url = "http://localhost:8080/yourapp/rapport1.jsp"; String outputFile = "rapport1.pdf"; OutputStream os = new FileOutputStream(outputFile); ITextRenderer renderer = new ITextRenderer(); renderer.setDocument(url); renderer.layout(); renderer.createPDF(os); os.close(); } } 

Assurez-vous de remplacer "http://localhost:8080/yourapp/rapport1.jsp" par l'URL de votre page JSP et de configurer correctement votre classepath avec les bibliothèques nécessaires.

By sending a message, you agree to our Terms. Read our Privacy Policy. Don't share sensitive info. Chats may be reviewed and used to train our models. Learn about your choices.