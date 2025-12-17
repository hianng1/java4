<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Document</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #1a252f; color: white; font-family: 'Segoe UI', sans-serif; }
        .card { background-color: #243447; border: 1px solid #3d4e5d; border-radius: 12px; }
        .form-control { background-color: #ffffff; border-radius: 8px; }
        .form-control:read-only { background-color: #bdc3c7; }
        .table-container { background-color: #d1e3f8; border-radius: 8px; overflow: hidden; color: #333; }
        .btn-custom { font-weight: 500; border-radius: 8px; padding: 8px 20px; }
    </style>
</head>
<body>
	<div class="card p-3 mb-3 shadow-sm" style="background-color: #34495e;">
	    <form action="/user/search" method="get" class="row g-2">
	        <div class="col-md-10">
	            <input type="text" name="keywords" class="form-control" 
	                   placeholder="Nhập tên người dùng cần tìm..." value="${param.keywords}">
	        </div>
	        <div class="col-md-2">
	            <button type="submit" class="btn btn-info w-100 text-white fw-bold">Tìm kiếm</button>
	        </div>
	    </form>
	</div>

	

<div class="container mt-4">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2 class="fw-bold">User Management - CRUD</h2>
        <div class="text-end">
            <span class="badge ${user_logged.admin ? 'bg-danger' : 'bg-success'} mb-1">
                Role: ${user_logged.admin ? 'ADMIN' : 'USER'}
            </span>
            <div class="d-flex align-items-center">
                <h5 class="mb-0 me-3">Chào, ${user_logged.fullname}</h5>
                <a href="/user/logout" class="btn btn-outline-warning btn-sm">Logout</a>
            </div>
        </div>
    </div>

    <c:if test="${param.error == 'NoPermission'}">
        <div class="alert alert-danger alert-dismissible fade show" role="alert">
            <strong>Cảnh báo!</strong> Bạn không có quyền thực hiện thao tác này.
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>

    <div class="row">
        <div class="col-md-12 mb-5">
            <div class="card p-4">
                <p class="text-secondary">Fill in the data below.</p>
                <form action="/user/create" method="post">
                    <div class="row g-3">
                        <div class="col-md-6">
                            <label class="form-label text-white">User ID</label>
                            <input type="text" name="id" value="${user.id}" class="form-control" 
                                   ${not empty user.id ? 'readonly' : ''} required>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label text-white">Password</label>
                            <input type="password" name="password" value="${user.password}" class="form-control">
                        </div>
                        <div class="col-md-6">
                            <label class="form-label text-white">Full Name</label>
                            <input type="text" name="fullname" value="${user.fullname}" class="form-control">
                        </div>
                        <div class="col-md-6">
                            <label class="form-label text-white">Email Address</label>
                            <input type="email" name="email" value="${user.email}" class="form-control">
                        </div>
                        <div class="col-12">
                            <label class="me-3 text-white">Role:</label>
                            <div class="form-check form-check-inline">
                                <input class="form-check-input" type="radio" name="admin" id="rAdmin" value="true" ${user.admin ? 'checked' : ''}>
                                <label class="form-check-label text-white" for="rAdmin">Admin</label>
                            </div>
                            <div class="form-check form-check-inline">
                                <input class="form-check-input" type="radio" name="admin" id="rUser" value="false" ${not user.admin ? 'checked' : ''}>
                                <label class="form-check-label text-white" for="rUser">User</label>
                            </div>
                        </div>
                        
                        <div class="col-12 mt-4 text-center">
                            <c:choose>
                                <c:when test="${user_logged.admin}">
                                    <button type="submit" class="btn btn-primary btn-custom me-2">Create</button>
                                    <button type="submit" class="btn btn-warning btn-custom me-2">Update</button>
                                    <a href="/user/delete/${user.id}" class="btn btn-danger btn-custom me-2 ${empty user.id ? 'disabled' : ''}">Delete</a>
                                </c:when>
                                <c:otherwise>
                                    <button type="button" class="btn btn-secondary btn-custom me-2" disabled title="Chỉ Admin mới có quyền">Create</button>
                                    <button type="button" class="btn btn-secondary btn-custom me-2" disabled>Update</button>
                                </c:otherwise>
                            </c:choose>
                            <a href="/user/index" class="btn btn-success btn-custom">Reset</a>
                        </div>
                    </div>
                </form>
            </div>
        </div>

        <div class="col-md-12">
            <div class="table-container shadow">
                <table class="table table-hover table-bordered text-center mb-0">
                    <thead class="table-light">
                        <tr>
                            <th>No</th>
                            <th>User ID</th>
                            <th>Password</th>
                            <th>Full-name</th>
                            <th>Email</th>
                            <th>Role</th>
                            <c:if test="${user_logged.admin}">
                                <th>Edit</th>
                            </c:if>
                        </tr>
                    </thead>
                    <tbody class="bg-white">
                        <c:forEach var="item" items="${items}" varStatus="loop">
                            <tr>
                                <td>${loop.index + 1}</td>
                                <td>${item.id}</td>
                                <td>******</td> <td>${item.fullname}</td>
                                <td>${item.email}</td>
                                <td>${item.admin ? 'Admin' : 'User'}</td>
                                <c:if test="${user_logged.admin}">
                                    <td>
                                        <a href="/user/edit?id=${item.id}" class="text-primary fw-bold me-2">Edit</a>
                                        <a href="/user/delete/${item.id}" class="text-danger fw-bold" 
                                           onclick="return confirm('Bạn chắc chắn muốn xóa user này?')">Remove</a>
                                    </td>
                                </c:if>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>