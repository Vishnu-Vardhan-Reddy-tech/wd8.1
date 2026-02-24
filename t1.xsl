<?xml version="1.0" encoding="UTF-8"?>

<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">

<xsl:template match="/">

<html>
<head>
<title>User Information</title>

<style>
table{
border-collapse:collapse;
width:80%;
}

th,td{
border:1px solid black;
padding:8px;
text-align:center;
}

th{
background-color:lightblue;
}
</style>

</head>

<body>

<h2>User Information Table</h2>

<table>

<tr>
<th>Type</th>
<th>Name</th>
<th>Roll No</th>
<th>Department</th>
<th>Semester</th>
<th>Email</th>
</tr>

<xsl:for-each select="user_information/student">
<tr>
<td>Student</td>
<td><xsl:value-of select="name"/></td>
<td><xsl:value-of select="rollno"/></td>
<td><xsl:value-of select="department"/></td>
<td><xsl:value-of select="sem"/></td>
<td><xsl:value-of select="email"/></td>
</tr>
</xsl:for-each>

<xsl:for-each select="user_information/faculty">
<tr>
<td>Faculty</td>
<td><xsl:value-of select="name"/></td>
<td><xsl:value-of select="rollno"/></td>
<td><xsl:value-of select="department"/></td>
<td><xsl:value-of select="sem"/></td>
<td><xsl:value-of select="email"/></td>
</tr>
</xsl:for-each>

</table>

</body>
</html>

</xsl:template>

</xsl:stylesheet>