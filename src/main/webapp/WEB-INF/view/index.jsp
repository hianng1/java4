<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>User Management - CRUD</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #1a252f; color: white; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        .container { max-width: 1000px; }
        .card { background-color: #243447; border: 1px solid #3d4e5d; border-radius: 12px; }
        .form-control { background-color: #ffffff; border-radius: 8px; height: 45px; }
        .form-control:read-only { background-color: #e9ecef; }
        .btn-custom { border-radius: 8px; padding: 10px 20px; font-weight: 500; }
        .table-container { background-color: #d1e3f8; border-radius: 4px; padding: 0; overflow: hidden; }
        .table { margin-bottom: 0; color: #333; }
        .table thead { background-color: #cfdcf0; }
        .role-label { margin-right: 15px; }
    </style>
</head>
<body>

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-12">
            <div class="card p-4 shadow-lg mb-5">
                <h2 class="fw-bold">User Management - CRUD</h2>
                <p class="text-secondary">Fill in the data below.</p>
                
                <form action="/user/create" method="post">
                    <div class="row g-3">
                        <div class="col-12">
                            <input type="text" name="id" value="${user.id}" 
                                   class="form-control" placeholder="UserID" 
                                   ${not empty user.id ? 'readonly' : ''} required>
                        </div>
                        
                        <div class="col-12">
                            <input type="password" name="password" value="${user.password}" 
                                   class="form-control" placeholder="Password">
                        </div>
                        
                        <div class="col-12">
                            <input type="text" name="fullname" value="${user.fullname}" 
                                   class="form-control" placeholder="Full-name">
                        </div>
                        
                        <div class="col-12">
                            <input type="email" name="email" value="${user.email}" 
                                   class="form-control" placeholder="E-mail Address">
                        </div>
                        
                        <div class="col-12 mt-3">
                            <span class="role-label">Role:</span>
                            <div class="form-check form-check-inline">
                                <input class="form-check-input" type="radio" name="admin" id="roleAdmin" 
                                       value="true" ${user.admin ? 'checked' : ''}>
                                <label class="form-check-label" for="roleAdmin">Admin</label>
                            </div>
                            <div class="form-check form-check-inline">
                                <input class="form-check-input" type="radio" name="admin" id="roleUser" 
                                       value="false" ${not user.admin ? 'checked' : ''}>
                                <label class="form-check-label" for="roleUser">User</label>
                            </div>
                        </div>

                        <div class="col-12 mt-4">
                            <button type="submit" class="btn btn-primary btn-custom">Create</button>
                            <button type="submit" class="btn btn-warning btn-custom text-dark">Update</button>
                            <a href="/user/delete/${user.id}" class="btn btn-danger btn-custom ${empty user.id ? 'disabled' : ''}">Delete</a>
                            <a href="/user/index" class="btn btn-success btn-custom">Reset</a>
                        </div>
                    </div>
                </form>
            </div>

            <div class="table-container shadow">
                <table class="table table-bordered text-center">
                    <thead>
                        <tr>
                            <th>No</th>
                            <th>User ID</th>
                            <th>Password</th>
                            <th>Full-name</th>
                            <th>Email</th>
                            <th>Role</th>
                            <th>Edit</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="item" items="${items}" varStatus="loop">
                            <tr class="bg-white">
                                <td>${loop.index + 1}</td>
                                <td>${item.id}</td>
                                <td>${item.password}</td>
                                <td>${item.fullname}</td>
                                <td>${item.email}</td>
                                <td>${item.admin ? 'Admin' : 'User'}</td>
                                <td>
                                    <a href="/user/edit?id=${item.id}" class="text-decoration-none me-2">Edit</a>
                                    <a href="/user/delete/${item.id}" class="text-decoration-none text-danger" 
                                       onclick="return confirm('Do you want to delete this user?')">Remove</a>
                                </td>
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