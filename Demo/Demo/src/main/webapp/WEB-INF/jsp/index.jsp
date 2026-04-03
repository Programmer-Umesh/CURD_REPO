<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Student CRUD Application</title>

    <!-- Bootstrap 5 CSS CDN -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.4.3/dist/css/bootstrap.min.css" rel="stylesheet" />

    <style>
        /* Full screen flex container */
        html, body {
            height: 100%;
            margin: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            display: flex;
            justify-content: center;
            align-items: center;
        }

        /* Card container for form + table */
        .card-container {
            background: #fff;
            border-radius: 15px;
            box-shadow: 0 12px 30px rgba(0,0,0,0.25);
            max-width: 1000px;
            width: 95vw;
            max-height: 90vh;
            padding: 30px 40px;
            overflow-y: auto;
            display: flex;
            flex-direction: column;
        }

        /* Heading style */
        h2 {
            color: #4b0082;
            font-weight: 700;
            margin-bottom: 25px;
            letter-spacing: 1px;
        }

        /* Form styles */
        form label {
            font-weight: 600;
            color: #4b0082;
        }
        form input[type="text"],
        form input[type="number"] {
            border-radius: 8px;
            border: 1.8px solid #764ba2;
            padding: 10px 12px;
            transition: border-color 0.3s ease;
        }
        form input[type="text"]:focus,
        form input[type="number"]:focus {
            border-color: #667eea;
            outline: none;
            box-shadow: 0 0 6px #667eea;
        }

        .btn-primary {
            background: #764ba2;
            border: none;
            font-weight: 700;
            padding: 12px 25px;
            border-radius: 10px;
            transition: background-color 0.3s ease;
        }
        .btn-primary:hover {
            background: #5a3680;
        }

        /* Table styling */
        .table thead {
            background-color: #764ba2;
            color: white;
        }
        .table-striped > tbody > tr:nth-of-type(odd) {
            background-color: #f2e9ff;
        }
        .table-hover > tbody > tr:hover {
            background-color: #d7c9ff;
        }
        .table td, .table th {
            vertical-align: middle;
        }

        /* Action links */
        a.action-link {
            color: #764ba2;
            font-weight: 600;
            text-decoration: none;
            margin-right: 12px;
            transition: color 0.3s ease;
        }
        a.action-link:hover {
            color: #4b0082;
            text-decoration: underline;
        }
        a.action-link.text-danger:hover {
            color: #a8324b;
        }

        /* Responsive adjustments */
        @media (max-width: 768px) {
            .card-container {
                padding: 20px 25px;
                width: 98vw;
            }
            form .col-md-3, form .col-md-6, form .col-md-9 {
                flex: 1 1 100% !important;
                max-width: 100% !important;
            }
        }
    </style>
</head>
<body>

    <div class="card-container">
        <h2>Student Form</h2>

        <form action="save" method="post" class="row g-3">
            <div class="col-md-3">
                <label for="id" class="form-label">ID</label>
                <input type="text" id="id" name="id" value="${student.id}" class="form-control" required />
            </div>

            <div class="col-md-9">
                <label for="name" class="form-label">Name</label>
                <input type="text" id="name" name="name" value="${student.name}" class="form-control" required />
            </div>

            <div class="col-md-6">
                <label for="addr" class="form-label">Address</label>
                <input type="text" id="addr" name="addr" value="${student.addr}" class="form-control" required />
            </div>

            <div class="col-md-6">
                <label for="mark" class="form-label">Mark</label>
                <input type="number" id="mark" name="mark" value="${student.mark}" class="form-control" min="0" max="100" required />
            </div>

            <div class="col-12 mt-3">
                <button type="submit" class="btn btn-primary">Save / Update</button>
            </div>
        </form>

        <hr class="my-5" />

        <h2>Student List</h2>

        <div class="table-responsive">
            <table class="table table-striped table-hover align-middle">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Name</th>
                        <th>Address</th>
                        <th>Mark</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="s" items="${students}">
                        <tr>
                            <td>${s.id}</td>
                            <td>${s.name}</td>
                            <td>${s.addr}</td>
                            <td>${s.mark}</td>
                            <td>
                                <a href="edit?id=${s.id}" class="action-link">Edit</a>
                                <a href="delete?id=${s.id}" class="action-link text-danger">Delete</a>
                            </td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty students}">
                        <tr>
                            <td colspan="5" class="text-center fst-italic text-muted">No students found</td>
                        </tr>
                    </c:if>
                </tbody>
            </table>
        </div>
    </div>

    <!-- Bootstrap 5 JS Bundle -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.4.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>