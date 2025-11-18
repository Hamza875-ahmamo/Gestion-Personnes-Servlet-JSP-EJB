<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Modifier une Personne</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #f5f5f5 0%, #e8f5e9 100%);
            min-height: 100vh;
            padding: 40px 20px;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .container {
            width: 100%;
            max-width: 500px;
        }

        h1 {
            text-align: center;
            color: #1b5e20;
            margin-bottom: 30px;
            font-size: 2em;
            text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.05);
        }

        .form-card {
            background: white;
            padding: 40px;
            border-radius: 12px;
            box-shadow: 0 8px 30px rgba(46, 125, 50, 0.1);
            border: 2px solid #e8f5e9;
        }

        .form-group {
            margin-bottom: 25px;
        }

        label {
            display: block;
            margin-bottom: 10px;
            font-weight: 600;
            color: #1b5e20;
            font-size: 0.95em;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        input[type="text"],
        input[type="number"] {
            width: 100%;
            padding: 12px 15px;
            border: 2px solid #e8f5e9;
            border-radius: 8px;
            font-size: 1em;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            transition: all 0.3s ease;
            color: #424242;
        }

        input[type="text"]:focus,
        input[type="number"]:focus {
            outline: none;
            border-color: #2e7d32;
            box-shadow: 0 0 0 3px rgba(46, 125, 50, 0.1);
            background-color: #f1f8f6;
        }

        input[type="text"]:hover,
        input[type="number"]:hover {
            border-color: #43a047;
        }

        .button-group {
            display: flex;
            gap: 12px;
            margin-top: 30px;
        }

        button[type="submit"] {
            flex: 1;
            background: linear-gradient(135deg, #2e7d32 0%, #43a047 100%);
            color: white;
            padding: 14px 24px;
            border: none;
            border-radius: 8px;
            font-weight: 600;
            font-size: 1em;
            cursor: pointer;
            transition: all 0.3s ease;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            box-shadow: 0 4px 15px rgba(46, 125, 50, 0.2);
        }

        button[type="submit"]:hover {
            background: linear-gradient(135deg, #1b5e20 0%, #2e7d32 100%);
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(46, 125, 50, 0.3);
        }

        button[type="submit"]:active {
            transform: translateY(0);
        }

        .btn-retour {
            flex: 1;
            display: flex;
            align-items: center;
            justify-content: center;
            background-color: #e8f5e9;
            color: #2e7d32;
            padding: 14px 24px;
            border: 2px solid #2e7d32;
            border-radius: 8px;
            text-decoration: none;
            font-weight: 600;
            font-size: 1em;
            cursor: pointer;
            transition: all 0.3s ease;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            gap: 8px;
        }

        .btn-retour:hover {
            background-color: #2e7d32;
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(46, 125, 50, 0.3);
        }

        @media (max-width: 600px) {
            h1 {
                font-size: 1.5em;
            }

            .form-card {
                padding: 25px;
            }

            .button-group {
                flex-direction: column;
            }

            button[type="submit"],
            .btn-retour {
                width: 100%;
            }
        }
    </style>
</head>
<body>
<div class="container">
    <h1><i class="fas fa-user-edit"></i> Modifier la Personne</h1>

    <div class="form-card">
        <form action="${pageContext.request.contextPath}/personnes" method="post">
            <input type="hidden" name="action" value="update">
            <input type="hidden" name="id" value="${personne.id}">

            <div class="form-group">
                <label for="nom"><i class="fas fa-id-card"></i> Nom :</label>
                <input type="text" id="nom" name="nom" value="${personne.nom}" required placeholder="Entrez le nom">
            </div>

            <div class="form-group">
                <label for="prenom"><i class="fas fa-user"></i> Prénom :</label>
                <input type="text" id="prenom" name="prenom" value="${personne.prenom}" required placeholder="Entrez le prénom">
            </div>

            <div class="form-group">
                <label for="age"><i class="fas fa-birthday-cake"></i> Âge :</label>
                <input type="number" id="age" name="age" value="${personne.age}" min="0" required placeholder="Entrez l'âge">
            </div>

            <div class="button-group">
                <button type="submit">
                    <i class="fas fa-save"></i> Mettre à jour
                </button>
                <a href="${pageContext.request.contextPath}/personnes" class="btn-retour">
                    <i class="fas fa-arrow-left"></i> Retour
                </a>
            </div>
        </form>
    </div>
</div>
</body>
</html>