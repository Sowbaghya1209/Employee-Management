
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>

<!DOCTYPE html>
<html>
<head>
    <title>Employee Management | Dashboard</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
          rel="stylesheet">

    <style>
        body {
            background: #f4f6fa;
            font-family: 'Segoe UI', sans-serif;
            color: #263247;
        }

        .navbar {
            background: #172b4d;
            padding: 16px 0;
        }

        .navbar-brand {
            color: #fff;
            font-size: 21px;
            font-weight: 600;
        }

        .dashboard {
            padding-top: 35px;
            padding-bottom: 45px;
        }

        .page-title {
            font-weight: 650;
            font-size: 27px;
            margin-bottom: 5px;
        }

        .page-subtitle {
            color: #7b8798;
            font-size: 14px;
        }

        .stat-card {
            background: #fff;
            border: 1px solid #e9edf3;
            border-radius: 12px;
            padding: 20px;
            height: 100%;
            box-shadow: 0 3px 12px rgba(30, 50, 80, 0.04);
        }

        .stat-label {
            color: #7b8798;
            font-size: 13px;
            margin-bottom: 8px;
        }

        .stat-value {
            font-size: 25px;
            font-weight: 700;
            color: #263247;
        }

        .stat-icon {
            width: 43px;
            height: 43px;
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 21px;
        }

        .icon-blue {
            background: #e8f0ff;
            color: #2563eb;
        }

        .employee-card {
            border: 1px solid #e9edf3;
            border-radius: 12px;
            background: #fff;
            box-shadow: 0 3px 12px rgba(30, 50, 80, 0.04);
        }

        .employee-card-header {
            padding: 20px 24px;
            border-bottom: 1px solid #edf0f4;
        }

        .table {
            margin-bottom: 0;
            vertical-align: middle;
        }

        .table thead th {
            background: #f8f9fc;
            color: #64748b;
            font-size: 12px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: .5px;
            padding: 15px 18px;
            border-bottom: 1px solid #e9edf3;
            white-space: nowrap;
        }

        .table tbody td {
            padding: 15px 18px;
            font-size: 14px;
            border-bottom: 1px solid #f0f2f5;
        }

        .table tbody tr:last-child td {
            border-bottom: none;
        }

        .table tbody tr:hover {
            background: #fafcff;
        }

        .employee-name {
            font-weight: 600;
            color: #263247;
        }

        .employee-id {
            color: #8290a3;
            font-size: 13px;
        }

        .department-badge {
            background: #eef2ff;
            color: #4558a5;
            padding: 6px 10px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
        }

        .action-btn {
            min-width: 68px;
            font-size: 12px;
            font-weight: 600;
            border-radius: 6px;
            padding: 6px 10px;
        }

        .btn-view {
            background: #eaf2ff;
            color: #2563eb;
            border: none;
        }

        .btn-view:hover {
            background: #d8e7ff;
            color: #1749a7;
        }

        .btn-edit {
            background: #fff4df;
            color: #b7791f;
            border: none;
        }

        .btn-edit:hover {
            background: #ffe8bd;
            color: #8c5a0c;
        }

        .btn-add {
            background: #2563eb;
            color: #fff;
            border-radius: 7px;
            padding: 10px 17px;
            font-size: 14px;
            font-weight: 600;
        }

        .btn-add:hover {
            background: #1d4ed8;
            color: #fff;
        }

        .logout-btn {
            border: 1px solid rgba(255,255,255,.5);
            color: #fff;
            font-size: 13px;
            padding: 7px 14px;
        }

        .logout-btn:hover {
            background: #fff;
            color: #172b4d;
        }

        .empty-state {
            padding: 45px 15px !important;
            color: #8491a3;
        }

        @media (max-width: 768px) {
            .dashboard {
                padding-top: 22px;
            }

            .employee-card-header {
                padding: 16px;
            }

            .table thead th,
            .table tbody td {
                padding: 12px;
            }
        }
    </style>
</head>

<body>

<!-- Top Navigation -->
<nav class="navbar">
    <div class="container d-flex justify-content-between align-items-center">

        <a class="navbar-brand text-decoration-none"
           href="${pageContext.request.contextPath}/employees">
            <i class="bi bi-buildings me-2"></i>
            Employee Portal
        </a>

        <div class="d-flex align-items-center gap-3">

            <span class="text-white small d-none d-sm-inline">
                <i class="bi bi-person-circle me-1"></i>
                Welcome
            </span>

            <form action="${pageContext.request.contextPath}/logout"
                  method="post" class="m-0">

                <input type="hidden"
                       name="${_csrf.parameterName}"
                       value="${_csrf.token}"/>

                <button type="submit" class="btn logout-btn">
                    <i class="bi bi-box-arrow-right me-1"></i>
                    Logout
                </button>
            </form>

        </div>
    </div>
</nav>


<div class="container dashboard">

    <!-- Page Heading -->
    <div class="d-flex flex-wrap justify-content-between align-items-center gap-3 mb-4">

        <div>
            <h2 class="page-title">Employee Management</h2>
            <p class="page-subtitle mb-0">
                Manage and view your organization's employee information.
            </p>
        </div>

        <sec:authorize access="hasRole('ADMIN')">
            <a href="${pageContext.request.contextPath}/employees/add"
               class="btn btn-add">
                <i class="bi bi-plus-lg me-2"></i>
                Add Employee
            </a>
        </sec:authorize>

    </div>


    <!-- Summary Card -->
    <div class="row g-3 mb-4">

        <div class="col-md-4 col-sm-6">
            <div class="stat-card d-flex justify-content-between align-items-center">

                <div>
                    <div class="stat-label">Total Employees</div>
                    <div class="stat-value">
                        <c:out value="${employees.size()}"/>
                    </div>
                </div>

                <div class="stat-icon icon-blue">
                    <i class="bi bi-people"></i>
                </div>

            </div>
        </div>

    </div>


    <!-- Employee Table -->
    <div class="employee-card">

        <div class="employee-card-header d-flex flex-wrap justify-content-between align-items-center gap-2">

            <div>
                <h5 class="fw-bold mb-1">Employee Directory</h5>
                <p class="text-secondary small mb-0">
                    Employee records and organizational details
                </p>
            </div>

            <span class="badge text-bg-light border px-3 py-2">
                <i class="bi bi-list-ul me-1"></i>
                Employee Records
            </span>

        </div>


        <div class="table-responsive">

            <table class="table">

                <thead>
                    <tr>
                        <th>Employee ID</th>
                        <th>Employee Name</th>
                        <th>Department</th>
                        <th>Salary</th>
                        <th>Manager</th>
                        <th class="text-center">Actions</th>
                    </tr>
                </thead>

                <tbody>

                    <c:forEach var="employee" items="${employees}">

                        <tr>

                            <td>
                                <span class="employee-id">
                                    #<c:out value="${employee.id}"/>
                                </span>
                            </td>

                            <td>
                                <div class="employee-name">
                                    <c:out value="${employee.firstName}"/>
                                    <c:out value="${employee.lastName}"/>
                                </div>
                            </td>

                            <td>
                                <span class="department-badge">
                                    <c:out value="${employee.department}"/>
                                </span>
                            </td>

                            <td class="fw-semibold">
                                <c:out value="${employee.salary}"/>
                            </td>

                            <td>
                                <c:choose>
                                    <c:when test="${not empty employee.manager}">
                                        <c:out value="${employee.manager.firstName}"/>
                                        <c:out value="${employee.manager.lastName}"/>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="text-secondary">Not assigned</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>

                            <td>
                                <div class="d-flex justify-content-center align-items-center gap-2">

                                    <a href="${pageContext.request.contextPath}/employees/view/${employee.id}"
                                       class="btn btn-view action-btn">
                                        <i class="bi bi-eye me-1"></i>
                                        View
                                    </a>

                                    <sec:authorize access="hasRole('ADMIN')">
                                        <a href="${pageContext.request.contextPath}/employees/edit/${employee.id}"
                                           class="btn btn-edit action-btn">
                                            <i class="bi bi-pencil me-1"></i>
                                            Edit
                                        </a>
                                    </sec:authorize>

                                </div>
                            </td>

                        </tr>

                    </c:forEach>


                    <c:if test="${empty employees}">
                        <tr>
                            <td colspan="6" class="text-center empty-state">
                                <i class="bi bi-people fs-1 d-block mb-3"></i>
                                <h6 class="fw-semibold">No employees found</h6>
                                <p class="small mb-0">
                                    Employee records will appear here once added.
                                </p>
                            </td>
                        </tr>
                    </c:if>

                </tbody>

            </table>

        </div>

    </div>

    <div class="text-center text-secondary small mt-4">
        Employee Management System
    </div>

</div>

</body>
</html>
