<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Liste des Personnes</title>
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
        }

        .container {
            max-width: 1000px;
            margin: 0 auto;
        }

        h1 {
            text-align: center;
            color: #1b5e20;
            margin-bottom: 40px;
            font-size: 2.5em;
            text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.05);
        }

        .header-controls {
            display: flex;
            justify-content: flex-end;
            margin-bottom: 20px;
        }

        .btn-create {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            background: linear-gradient(135deg, #2e7d32 0%, #43a047 100%);
            color: white;
            padding: 12px 24px;
            border-radius: 8px;
            text-decoration: none;
            font-weight: 600;
            transition: all 0.3s ease;
            border: 2px solid #2e7d32;
            box-shadow: 0 4px 15px rgba(46, 125, 50, 0.2);
        }

        .btn-create:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(46, 125, 50, 0.3);
            background: linear-gradient(135deg, #1b5e20 0%, #2e7d32 100%);
        }

        table {
            width: 100%;
            border-collapse: collapse;
            background: white;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 8px 30px rgba(46, 125, 50, 0.1);
            border: 2px solid #e8f5e9;
        }

        thead {
            background: linear-gradient(135deg, #2e7d32 0%, #43a047 100%);
        }

        th {
            padding: 18px;
            text-align: left;
            color: white;
            font-weight: 600;
            font-size: 0.95em;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        td {
            padding: 16px 18px;
            border-bottom: 1px solid #e8f5e9;
            color: #424242;
        }

        tbody tr {
            transition: all 0.3s ease;
        }

        tbody tr:hover {
            background-color: #f1f8f6;
            transform: scale(1.01);
        }

        tbody tr:last-child td {
            border-bottom: none;
        }

        .actions {
            display: flex;
            gap: 12px;
            align-items: center;
        }

        .btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            width: 36px;
            height: 36px;
            border-radius: 6px;
            text-decoration: none;
            font-size: 0.9em;
            transition: all 0.3s ease;
            font-weight: 600;
            border: none;
            cursor: pointer;
        }

        .btn-edit {
            background-color: #43a047;
            color: white;
        }

        .btn-edit:hover {
            background-color: #2e7d32;
            transform: scale(1.1);
            box-shadow: 0 4px 12px rgba(67, 160, 71, 0.3);
        }

        .btn-delete {
            background-color: #e53935;
            color: white;
        }

        .btn-delete:hover {
            background-color: #c62828;
            transform: scale(1.1);
            box-shadow: 0 4px 12px rgba(229, 57, 53, 0.3);
        }

        .empty-state {
            text-align: center;
            padding: 60px 20px;
            background: white;
            border-radius: 12px;
            box-shadow: 0 8px 30px rgba(46, 125, 50, 0.1);
            border: 2px solid #e8f5e9;
        }

        .empty-state i {
            font-size: 3em;
            color: #c8e6c9;
            margin-bottom: 20px;
        }

        .empty-state p {
            color: #66bb6a;
            font-size: 1.1em;
            margin-bottom: 20px;
        }

        .badge-age {
            background: #e8f5e9;
            color: #2e7d32;
            padding: 4px 10px;
            border-radius: 20px;
            font-weight: 600;
            font-size: 0.9em;
        }

        strong {
            color: #1b5e20;
        }

        @media (max-width: 768px) {
            h1 {
                font-size: 1.8em;
            }

            table {
                font-size: 0.9em;
            }

            th, td {
                padding: 12px 10px;
            }

            .actions {
                flex-direction: column;
                width: 100%;
            }

            .btn {
                width: 100%;
                justify-content: center;
            }

            .header-controls {
                justify-content: center;
            }
        }
    </style>
</head>
<body>
<div class="container">
    <h1><i class="fas fa-users"></i> Liste des Personnes</h1>

    <div class="header-controls">
        <a href="${pageContext.request.contextPath}/personnes?action=create" class="btn-create">
            <i class="fas fa-plus"></i> Créer une personne
        </a>
    </div>

    <c:choose>
        <c:when test="${not empty personnes}">
            <table>
                <thead>
                <tr>
                    <th><i class="fas fa-id-card"></i> Nom</th>
                    <th><i class="fas fa-user"></i> Prénom</th>
                    <th><i class="fas fa-birthday-cake"></i> Âge</th>
                    <th><i class="fas fa-cog"></i> Actions</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach var="personne" items="${personnes}">
                    <tr>
                        <td><strong>${personne.nom}</strong></td>
                        <td>${personne.prenom}</td>
                        <td><span class="badge-age">${personne.age} ans</span></td>
                        <td class="actions">
                            <a class="btn btn-edit" title="Modifier"
                               href="${pageContext.request.contextPath}/personnes?action=edit&id=${personne.id}">
                                <i class="fas fa-edit"></i>
                            </a>
                            <a class="btn btn-delete" title="Supprimer"
                               href="${pageContext.request.contextPath}/personnes?action=delete&id=${personne.id}"
                               onclick="return confirm('Êtes-vous sûr de vouloir supprimer cette personne ?');">
                                <i class="fas fa-trash"></i>
                            </a>
                        </td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
        </c:when>
        <c:otherwise>
            <div class="empty-state">
                <i class="fas fa-inbox"></i>
                <p>Aucune personne trouvée</p>
            </div>
        </c:otherwise>
    </c:choose>
</div>
</body>
</html>