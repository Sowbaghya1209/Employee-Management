
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<!DOCTYPE html>
<html>
<head>

    <title>Employee Form | Employee Portal</title>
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

        .form-container {
            max-width: 950px;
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

        .form-card {
            background: white;
            border: 1px solid #e9edf3;
            border-radius: 13px;
            box-shadow: 0 4px 15px rgba(30, 50, 80, .05);
            overflow: hidden;
        }

        .form-card-header {
            padding: 23px 28px;
            border-bottom: 1px solid #edf0f4;
        }

        .form-card-body {
            padding: 28px;
        }

        .section-heading {
            font-size: 15px;
            font-weight: 650;
            margin-bottom: 20px;
        }

        .form-label {
            font-size: 13px;
            font-weight: 600;
            color: #475569;
            margin-bottom: 8px;
        }

        .form-control,
        .form-select {
            min-height: 44px;
            border: 1px solid #dce2eb;
            border-radius: 7px;
            font-size: 14px;
        }

        .form-control:focus,
        .form-select:focus {
            border-color: #6595f5;
            box-shadow: 0 0 0 3px rgba(37, 99, 235, .1);
        }

        .field-error {
            color: #dc3545;
            font-size: 12px;
            margin-top: 5px;
            display: block;
        }

        .form-footer {
            padding: 20px 28px;
            background: #fafbfc;
            border-top: 1px solid #edf0f4;
            display: flex;
            justify-content: flex-end;
            gap: 10px;
        }

        .btn-save {
            background: #2563eb;
            color: white;
            padding: 10px 22px;
            font-size: 14px;
            font-weight: 600;
            border: none;
        }

        .btn-save:hover {
            background: #1d4ed8;
            color: white;
        }

        .btn-cancel {
            background: #e9edf3;
            color: #344256;
            padding: 10px 22px;
            font-size: 14px;
            font-weight: 600;
            border: none;
        }

        .btn-cancel:hover {
            background: #dce2eb;
        }

        .required {
            color: #dc3545;
        }

        @media(max-width: 576px) {
            .form-card-body {
                padding: 20px;
            }

            .form-card-header {
                padding: 20px;
            }

            .form-footer {
                padding: 18px 20px;
            }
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


<div class="container form-container">

    <div class="mb-4">

        <h2 class="page-title">
            <c:choose>
                <c:when test="${editMode}">
                    Edit Employee
                </c:when>
                <c:otherwise>
                    Add New Employee
                </c:otherwise>
            </c:choose>
        </h2>

        <p class="page-subtitle">
            Enter employee details and organizational information.
        </p>

    </div>


    <div class="form-card">

        <div class="form-card-header">

            <h5 class="fw-bold mb-1">
                <i class="bi bi-person-badge text-primary me-2"></i>

                <c:choose>
                    <c:when test="${editMode}">
                        Update Employee Information
                    </c:when>
                    <c:otherwise>
                        Employee Information
                    </c:otherwise>
                </c:choose>
            </h5>

            <p class="text-secondary small mb-0">
                Fields marked with <span class="required">*</span> are required.
            </p>

        </div>


        <form:form method="post"
                   modelAttribute="employeeForm"
                   action="${pageContext.request.contextPath}/employees/${formAction}">

            <div class="form-card-body">

                <c:if test="${editMode}">
                    <form:hidden path="id"/>
                </c:if>

                <c:if test="${not empty businessError}">
                    <div class="alert alert-danger">
                        <i class="bi bi-exclamation-circle me-2"></i>
                        <c:out value="${businessError}"/>
                    </div>
                </c:if>


                <!-- Personal Details -->
                <h6 class="section-heading">
                    <i class="bi bi-person me-2 text-primary"></i>
                    Personal Details
                </h6>

                <div class="row g-3">

                    <div class="col-md-6">
                        <label class="form-label">
                            First Name <span class="required">*</span>
                        </label>

                        <form:input path="firstName"
                                    cssClass="form-control"
                                    placeholder="Enter first name"/>

                        <form:errors path="firstName"
                                     cssClass="field-error"/>
                    </div>


                    <div class="col-md-6">
                        <label class="form-label">
                            Last Name <span class="required">*</span>
                        </label>

                        <form:input path="lastName"
                                    cssClass="form-control"
                                    placeholder="Enter last name"/>

                        <form:errors path="lastName"
                                     cssClass="field-error"/>
                    </div>


                    <div class="col-md-6">
                        <label for="dateOfBirth" class="form-label">
                            Date of Birth <span class="required">*</span>
                        </label>

                        <form:input path="dateOfBirth"
                                    id="dateOfBirth"
                                    type="date"
                                    cssClass="form-control"/>

                        <form:errors path="dateOfBirth"
                                     cssClass="field-error"/>
                    </div>

                </div>


                <hr class="my-4">


                <!-- Employment Details -->
                <h6 class="section-heading">
                    <i class="bi bi-briefcase me-2 text-primary"></i>
                    Employment Details
                </h6>

                <div class="row g-3">

                    <div class="col-md-6">
                        <label class="form-label">
                            Department <span class="required">*</span>
                        </label>

                        <form:select path="department"
                                     cssClass="form-select">

                            <form:option value="">
                                Select Department
                            </form:option>

                            <c:forEach var="dept" items="${departments}">
                                <form:option value="${dept}">
                                    ${dept}
                                </form:option>
                            </c:forEach>

                        </form:select>

                        <form:errors path="department"
                                     cssClass="field-error"/>
                    </div>


                    <div class="col-md-6">
                        <label class="form-label">
                            Salary <span class="required">*</span>
                        </label>

                        <form:input path="salary"
                                    type="number"
                                    step="0.01"
                                    min="0.01"
                                    cssClass="form-control"
                                    placeholder="Enter salary"/>

                        <form:errors path="salary"
                                     cssClass="field-error"/>
                    </div>


                    <div class="col-md-6">
                        <label class="form-label">
                            Reporting Manager
                        </label>

                        <form:select path="managerId"
                                     cssClass="form-select">

                            <form:option value="">
                                No Manager
                            </form:option>

                            <c:forEach var="manager" items="${employees}">
                                <form:option value="${manager.id}">
                                    ${manager.firstName} ${manager.lastName}
                                </form:option>
                            </c:forEach>

                        </form:select>

                        <div class="form-text">
                            Select the employee's reporting manager, if applicable.
                        </div>
                    </div>

                </div>

            </div>


            <!-- Form Actions -->
            <div class="form-footer">

                <a href="${pageContext.request.contextPath}/employees"
                   class="btn btn-cancel">
                    <i class="bi bi-x-lg me-1"></i>
                    Cancel
                </a>

                <button type="submit" class="btn btn-save">
                    <i class="bi bi-check-lg me-1"></i>

                    <c:choose>
                        <c:when test="${editMode}">
                            Update Employee
                        </c:when>
                        <c:otherwise>
                            Save Employee
                        </c:otherwise>
                    </c:choose>
                </button>

            </div>

            <input type="hidden"
                   name="${_csrf.parameterName}"
                   value="${_csrf.token}"/>

        </form:form>

    </div>

</div>

</body>
</html>
