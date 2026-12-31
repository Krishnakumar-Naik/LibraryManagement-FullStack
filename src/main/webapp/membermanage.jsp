
<%@ page import="com.library.dto.Member" %>
<%@ page import="java.util.List" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Member Management | Royal Library</title>

<link rel="stylesheet" href="css/membermanage.css">

</head>
<body>

<%List<Member> list = (List)request.getAttribute("list"); %>

<div class="container">

    <div class="page-header">

        <div class="header-content">
            <h1>Member Management</h1>
            <p>Manage your library community and member records.</p>
        </div>

        <nav>
            <a href="#addMemberModal">+ Add Member</a>
            <a href="dashboard.jsp" class="back-btn">
            ← Dashboard
        </a>
        </nav>

    </div>

    <div class="members-panel">

        <div class="panel-heading">
            <h2>Registered Members</h2>
            <span>Library Records</span>
        </div>

        <div class="search-section">

            <form action="searchmember">
                <input type="search" name="name" placeholder="Search members by name">
                <input type="submit" value="Search">
            </form>

        </div>

        <div class="table-wrapper">

            <table>

                <thead>
                    <tr>
                        <th>Member ID</th>
                        <th>Name</th>
                        <th>Email</th>
                        <th>Phone</th>
                        <th>Address</th>
                        <th>Registration Date</th>
                        <th>Remove</th>
                        <th>Update</th>
                    </tr>
                </thead>

                <tbody>

                    <%for(Member m:list){ %>

                    <tr>
                        <td><%=m.getMemberId() %></td>
                        <td><%=m.getName() %></td>
                        <td><%=m.getEmail() %></td>
                        <td><%=m.getPhone() %></td>
                        <td><%=m.getAddress() %></td>
                        <td><%=m.getDate() %></td>

                        <td>
                            <a href="deletemember?id=<%=m.getMemberId()%>">Remove</a>
                        </td>

                        <td>
                            <a href="updatemember?id=<%=m.getMemberId()%>">Update</a>
                        </td>
                    </tr>

                    <%} %>

                </tbody>

            </table>

        </div>

    </div>

</div>

<!-- \\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\ -->


<%
Member selectedMember = (Member)session.getAttribute("member");
%>

<div class="modal-overlay" id="addMemberModal">
    <div class="modal-card">

        <div class="modal-header">
            <div>
                <h2>Enroll New Member</h2>
                <p>Add a new reader to your library community.</p>
            </div>
            <a href="#" class="close-btn">&times;</a>
        </div>

        <%if(request.getAttribute("fail")!=null){ %>
            <div class="error-message"><%=request.getAttribute("fail") %></div>
        <%} %>

        <form action="addmember" method="post">

            <div class="form-group">
                <label>Member Name</label>
                <input type="text" name="name" placeholder="Enter Member Name">
            </div>

            <div class="form-group">
                <label>Email</label>
                <input type="email" name="email" placeholder="Enter Member Email">
            </div>

            <div class="form-group">
                <label>Phone</label>
                <input type="tel" name="phone" placeholder="Enter Phone Number" minlength="10" maxlength="10" pattern="[0-9]{10}">
            </div>

            <div class="form-group">
                <label>Address</label>
                <input type="text" name="address" placeholder="Enter Member Address">
            </div>

            <div class="modal-actions">
                <a href="#" class="cancel-btn">Cancel</a>
                <input type="submit" value="Add Member">
            </div>

        </form>

    </div>
</div>

<%if(selectedMember!=null){ %>

<div class="modal-overlay update-modal">
    <div class="modal-card">

        <div class="modal-header">
            <div>
                <h2>Update Member Details</h2>
                <p>Revise the information in this member's record.</p>
            </div>
            <a href="cancelupdate?type=member" class="close-btn">&times;</a>
        </div>

        <%if(request.getAttribute("fail")!=null) {%>
            <div class="error-message"><%=request.getAttribute("fail") %></div>
        <%} %>

        <form action="updatemember" method="post">

            <div class="form-group">
                <label>Name</label>
                <input type="text" name="name" value="<%=selectedMember.getName()%>">
            </div>

            <div class="form-group">
                <label>Email</label>
                <input type="email" name="email" value="<%=selectedMember.getEmail()%>">
            </div>

            <div class="form-group">
                <label>Phone</label>
                <input type="tel" name="phone" value="<%=selectedMember.getPhone()%>" minlength="10" maxlength="10" pattern="[0-9]{10}">
            </div>

            <div class="form-group">
                <label>Address</label>
                <input type="text" name="address" value="<%=selectedMember.getAddress()%>">
            </div>

            <div class="modal-actions">
                <a href="cancelupdate?type=member" class="cancel-btn">Cancel</a>
                <input type="submit" value="Save Changes">
            </div>

        </form>

    </div>
</div>

<%} %>

<script>
document.querySelectorAll('.modal-overlay').forEach(function(modal) {

    modal.addEventListener('click', function(e) {

        if(e.target === modal) {

            if(modal.classList.contains('update-modal')) {
                window.location.href = 'cancelupdate?type=member';
            } else {
                window.location.hash = '';
            }

        }

    });

});

document.addEventListener('keydown', function(e) {

    if(e.key === 'Escape') {

        const updateModal = document.querySelector('.update-modal');

        if(updateModal) {
            window.location.href = 'cancelupdate?type=member';
        } else {
            window.location.hash = '';
        }

    }

});
</script>


</body>
</html>
