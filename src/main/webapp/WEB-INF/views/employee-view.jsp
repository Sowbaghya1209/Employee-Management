
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>

<!DOCTYPE html>
<html>
<head>
    <title>Employee Profile | Employee Portal</title>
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
            color: white;
            font-size: 21px;
            font-weight: 600;
            text-decoration: none;
        }

        .page-container {
            max-width: 1000px;
            margin: 40px auto;
        }

        .page-title {
            font-size: 26px;
            font-weight: 650;
        }

        .page-subtitle {
            color: #8491a3;
            font-size: 14px;
        }

        .profile-card {
            border: 1px solid #e9edf3;
            border-radius: 13px;
            background: white;
            box-shadow: 0 4px 15px rgba(30, 50, 80, .05);
            overflow: hidden;
        }

        .profile-header {
            background: #fff;
            padding: 28px;
            border-bottom: 1px solid #edf0f4;
        }

        .profile-avatar {
            width: 65px;
            height: 65px;
            border-radius: 14px;
            background: #e8f0ff;
            color: #2563eb;
            display: flex;
            justify-content: center;
            align-items: center;
            font-size: 28px;
        }

        .profile-name {
            font-size: 21px;
            font-weight: 650;
            margin-bottom: 5px;
        }

        .profile-content {
            padding: 28px;
        }

        .section-heading {
            font-size: 15px;
            font-weight: 650;
            margin-bottom: 20px;
        }

        .detail-box {
            background: #f8f9fc;
            border: 1px solid #edf0f4;
            border-radius: 9px;
            padding: 17px;
            height: 100%;
        }

        .detail-label {
            font-size: 12px;
            color: #8491a3;
            margin-bottom: 8px;
            text-transform: uppercase;
            letter-spacing: .4px;
        }

        .detail-value {
            font-size: 15px;
            font-weight: 600;
            color: #263247;
            overflow-wrap: anywhere;
        }

        .department-badge {
            background: #eef2ff;
            color: #4558a5;
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
        }

        .profile-footer {
            padding: 18px 28px;
            background: #fafbfc;
            border-top: 1px solid #edf0f4;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 12px;
        }

        .btn-back {
            background: #e9edf3;
            color: #344256;
            border: none;
            padding: 9px 17px;
            font-weight: 600;
        }

        .btn-edit {
            background: #2563eb;
            color: white;
            border: none;
            padding: 9px 18px;
            font-weight: 600;
        }

        .btn-edit:hover {
            background: #1d4ed8;
            color: white;
        }

        .btn-back:hover {
            background: #dce2eb;
        }
    </style>
</head>

<body>

<nav class="navbar">
    <div class="container d-flex justify-content-between align-items-center">
        <a class="navbar-brand"
           href="${pageContext.request.contextPath}/employees">
            <i class="bi bi-buildings me-2"></i>
            Employee Portal
        </a>

        <a href="${pageContext.request.contextPath}/employees"
           class="btn btn-outline-light btn-sm">
            <i class="bi bi-grid me-1"></i>
            Dashboard
        </a>
    </div>
</nav>


<div class="container page-container">

    <div class="mb-4">
        <h2 class="page-title">Employee Profile</h2>
        <p class="page-subtitle">
            View employee information and organizational details.
        </p>
    </div>


    <div class="profile-card">

        <!-- Employee Header -->
        <div class="profile-header">

            <div class="d-flex align-items-center gap-3">

                <div class="profile-avatar">
                    <i class="bi bi-person-fill"></i>
                </div>

                <div>
                    <div class="profile-name">
                        <c:out value="${employee.firstName}"/>
                        <c:out value="${employee.lastName}"/>
                    </div>

                    <div class="text-secondary small">
                        Employee ID: #<c:out value="${employee.id}"/>
                    </div>

                    <div class="mt-2">
                        <span class="department-badge">
                            <c:out value="${employee.department}"/>
                        </span>
                    </div>
                </div>

            </div>

        </div>


        <!-- Employee Information -->
        <div class="profile-content">

            <h6 class="section-heading">
                <i class="bi bi-person-lines-fill me-2 text-primary"></i>
                Personal Information
            </h6>

            <div class="row g-3">

                <div class="col-md-6">
                    <div class="detail-box">
                        <div class="detail-label">First Name</div>
                        <div class="detail-value">
                            <c:out value="${employee.firstName}"/>
                        </div>
                    </div>
                </div>

                <div class="col-md-6">
                    <div class="detail-box">
                        <div class="detail-label">Last Name</div>
                        <div class="detail-value">
                            <c:out value="${employee.lastName}"/>
                        </div>
                    </div>
                </div>

                <div class="col-md-6">
                    <div class="detail-box">
                        <div class="detail-label">Date of Birth</div>
                        <div class="detail-value">
                            <c:out value="${employee.dateOfBirth}"/>
                        </div>
                    </div>
                </div>

                <div class="col-md-6">
                    <div class="detail-box">
                        <div class="detail-label">Department</div>
                        <div class="detail-value">
                            <c:out value="${employee.department}"/>
                        </div>
                    </div>
                </div>

            </div>


            <h6 class="section-heading mt-4">
                <i class="bi bi-briefcase me-2 text-primary"></i>
                Employment Information
            </h6>

            <div class="row g-3">

                <div class="col-md-6">
                    <div class="detail-box">
                        <div class="detail-label">Salary</div>
                        <div class="detail-value">
                            <c:out value="${employee.salary}"/>
                        </div>
                    </div>
                </div>

                <div class="col-md-6">
                    <div class="detail-box">
                        <div class="detail-label">Reporting Manager</div>
                        <div class="detail-value">
                            <c:choose>
                                <c:when test="${not empty employee.manager}">
                                    <c:out value="${employee.manager.firstName}"/>
                                    <c:out value="${employee.manager.lastName}"/>
                                </c:when>
                                <c:otherwise>
                                    Not Assigned
                                </c:otherwise>
                            </c:choose>
                        </div>
                    </div>
                </div>

            </div>

        </div>


        <!-- Footer Actions -->
        <div class="profile-footer">

            <a href="${pageContext.request.contextPath}/employees"
               class="btn btn-back">
                <i class="bi bi-arrow-left me-2"></i>
                Back to Employees
            </a>

            <!-- Only ADMIN can see Edit -->
            <sec:authorize access="hasRole('ADMIN')">

                <a href="${pageContext.request.contextPath}/employees/edit/${employee.id}"
                   class="btn btn-edit">
                    <i class="bi bi-pencil-square me-2"></i>
                    Edit Employee
                </a>

            </sec:authorize>

        </div>

    </div>

</div>

</body>
</html>
