<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Identification User</title>
</head>
<body>
    <h2>User</h2>
    <form action="controleur" method="post">
        <label for="user">User :</label>
        <input type="text" id="user" name="user" required />
        <br/><br/>
        <input type="submit" value="Valider" />
    </form>
</body>
</html>