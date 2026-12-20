
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>ExamOra - Fees Management</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <style>
        body {
            background: #f4f6f9;
            font-family: Arial, sans-serif;
        }

        .sidebar {
            min-height: 100vh;
            background: #172554;
            color: white;
            padding: 25px 15px;
        }

        .sidebar h3 {
            font-weight: bold;
            margin-bottom: 30px;
        }

        .sidebar a {
            display: block;
            color: white;
            text-decoration: none;
            padding: 12px;
            margin-bottom: 8px;
            border-radius: 6px;
        }

        .sidebar a:hover,
        .sidebar a.active {
            background: #2563eb;
        }

        .main-content {
            padding: 30px;
        }

        .stat-card {
            border: none;
            border-radius: 12px;
            padding: 20px;
            box-shadow: 0 3px 12px rgba(0,0,0,.06);
        }

        .stat-card h6 {
            color: #64748b;
        }

        .stat-card h3 {
            font-weight: bold;
        }

        .content-card {
            background: white;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 3px 12px rgba(0,0,0,.05);
            margin-bottom: 25px;
        }

        .form-label {
            font-weight: 600;
        }

        .table th {
            background: #172554;
            color: white;
            white-space: nowrap;
        }

        .table td {
            vertical-align: middle;
        }

        @media(max-width: 768px) {
            .sidebar {
                min-height: auto;
            }

            .main-content {
                padding: 15px;
            }
        }
    </style>
</head>

<body>

<div class="container-fluid">
    <div class="row">

        <!-- SIDEBAR -->
        <div class="col-md-2 sidebar">
            <h3>ExamOra</h3>

            <a href="${pageContext.request.contextPath}/dashboard">
                Dashboard
            </a>

            <a href="${pageContext.request.contextPath}/student/dashboard">
                Students
            </a>

            <a href="${pageContext.request.contextPath}/fees" class="active">
                Fees Management
            </a>

            <a href="${pageContext.request.contextPath}/exams">
                Exams
            </a>

            <a href="${pageContext.request.contextPath}/login">
                Logout
            </a>
        </div>

        <!-- MAIN CONTENT -->
        <div class="col-md-10 main-content">

            <div class="d-flex justify-content-between align-items-center mb-4">
                <div>
                    <h2>Fees Management</h2>
                    <p class="text-muted">Manage student fees and payments</p>
                </div>
            </div>

            <!-- MESSAGE -->
            <div id="message"></div>

            <!-- STATISTICS -->
            <div class="row g-3 mb-4">

                <div class="col-md-3">
                    <div class="stat-card bg-white">
                        <h6>Total Fees</h6>
                        <h3 id="totalFees">₹0</h3>
                    </div>
                </div>

                <div class="col-md-3">
                    <div class="stat-card bg-white">
                        <h6>Total Collection</h6>
                        <h3 class="text-success" id="totalCollection">₹0</h3>
                    </div>
                </div>

                <div class="col-md-3">
                    <div class="stat-card bg-white">
                        <h6>Pending Collection</h6>
                        <h3 class="text-danger" id="pendingCollection">₹0</h3>
                    </div>
                </div>

                <div class="col-md-3">
                    <div class="stat-card bg-white">
                        <h6>Total Records</h6>
                        <h3 id="totalRecords">0</h3>
                    </div>
                </div>

            </div>

            <!-- ADD FEE FORM -->
            <div class="content-card">

                <h4 class="mb-4" id="formTitle">Add Student Fees</h4>

                <form id="feeForm">

                    <input type="hidden" id="feeId">

                    <div class="row g-3">

                        <div class="col-md-6">
                            <label class="form-label">Student Name</label>
                            <input type="text"
                                   class="form-control"
                                   id="studentName"
                                   placeholder="Enter student name"
                                   required>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Course</label>
                            <input type="text"
                                   class="form-control"
                                   id="course"
                                   placeholder="Enter course"
                                   required>
                        </div>

                        <div class="col-md-4">
                            <label class="form-label">Total Fees (₹)</label>
                            <input type="number"
                                   class="form-control"
                                   id="totalFeesInput"
                                   min="0.01"
                                   step="0.01"
                                   placeholder="Enter total fees"
                                   required>
                        </div>

                        <div class="col-md-4">
                            <label class="form-label">Paid Amount (₹)</label>
                            <input type="number"
                                   class="form-control"
                                   id="paidAmount"
                                   min="0"
                                   step="0.01"
                                   placeholder="Enter paid amount"
                                   required>
                        </div>

                        <div class="col-md-4">
                            <label class="form-label">Payment Date</label>
                            <input type="date"
                                   class="form-control"
                                   id="paymentDate"
                                   required>
                        </div>

                        <div class="col-md-12">
                            <label class="form-label">Remarks</label>
                            <textarea class="form-control"
                                      id="remarks"
                                      rows="2"
                                      placeholder="Enter remarks"></textarea>
                        </div>

                        <div class="col-md-12">
                            <button type="submit"
                                    class="btn btn-primary"
                                    id="submitBtn">
                                Add Fee
                            </button>

                            <button type="button"
                                    class="btn btn-secondary"
                                    onclick="resetForm()">
                                Reset
                            </button>
                        </div>

                    </div>

                </form>
            </div>

            <!-- FEE RECORDS -->
            <div class="content-card">

                <div class="d-flex justify-content-between align-items-center mb-3">
                    <h4>Student Fee Records</h4>

                    <input type="text"
                           class="form-control"
                           id="search"
                           placeholder="Search student or course..."
                           style="max-width:280px;">
                </div>

                <div class="table-responsive">

                    <table class="table table-bordered table-hover">

                        <thead>
                        <tr>
                            <th>ID</th>
                            <th>Student</th>
                            <th>Course</th>
                            <th>Total Fees</th>
                            <th>Paid</th>
                            <th>Pending</th>
                            <th>Date</th>
                            <th>Status</th>
                            <th>Remarks</th>
                            <th>Action</th>
                        </tr>
                        </thead>

                        <tbody id="feeTable">
                        </tbody>

                    </table>

                </div>

            </div>

        </div>
    </div>
</div>

<script>

    // LOAD DATA FROM BROWSER STORAGE
    let fees = JSON.parse(localStorage.getItem("examoraFees") || "[]");

    // SAVE DATA
    function storeFees() {
        localStorage.setItem("examoraFees", JSON.stringify(fees));
    }

    // FORMAT CURRENCY
    function money(amount) {
        return "₹" + Number(amount || 0).toLocaleString("en-IN", {
            minimumFractionDigits: 2,
            maximumFractionDigits: 2
        });
    }

    // PREVENT HTML INJECTION
    function escapeHTML(value) {
        return String(value == null ? "" : value).replace(/[&<>"']/g, function(char) {
            return {
                "&": "&amp;",
                "<": "&lt;",
                ">": "&gt;",
                '"': "&quot;",
                "'": "&#39;"
            }[char];
        });
    }

    // PAYMENT STATUS
    function statusOf(fee) {
        let total = Number(fee.total);
        let paid = Number(fee.paid);

        if (paid >= total) {
            return "Paid";
        }

        if (paid === 0) {
            return "Pending";
        }

        return "Partial";
    }

    // SHOW MESSAGE
    function showMessage(message, type) {
        document.getElementById("message").innerHTML =
            "<div class='alert alert-" + type + "'>" +
            escapeHTML(message) +
            "</div>";
    }

    // DISPLAY FEE RECORDS
    function displayFees() {

        let tbody = document.getElementById("feeTable");
        let keyword = document.getElementById("search").value.toLowerCase();

        tbody.innerHTML = "";

        let filtered = fees.filter(function(f) {
            return String(f.student).toLowerCase().includes(keyword) ||
                   String(f.course).toLowerCase().includes(keyword);
        });

        filtered.forEach(function(f) {

            let total = Number(f.total);
            let paid = Number(f.paid);
            let pending = total - paid;

            let status = statusOf(f);

            let badgeClass = "bg-danger";

            if (status === "Paid") {
                badgeClass = "bg-success";
            } else if (status === "Partial") {
                badgeClass = "bg-warning text-dark";
            }

            let row =
                "<tr>" +

                "<td>" + f.id + "</td>" +

                "<td>" + escapeHTML(f.student) + "</td>" +

                "<td>" + escapeHTML(f.course) + "</td>" +

                "<td>" + money(total) + "</td>" +

                "<td class='text-success'>" + money(paid) + "</td>" +

                "<td class='text-danger'>" + money(pending) + "</td>" +

                "<td>" + escapeHTML(f.date) + "</td>" +

                "<td><span class='badge " + badgeClass + "'>" +
                status +
                "</span></td>" +

                "<td>" + escapeHTML(f.remarks) + "</td>" +

                "<td>" +

                "<button type='button' class='btn btn-warning btn-sm mb-1' onclick='editFee(" +
                f.id + ")'>Edit</button> " +

                "<button type='button' class='btn btn-danger btn-sm mb-1' onclick='deleteFee(" +
                f.id + ")'>Delete</button>" +

                "</td>" +

                "</tr>";

            tbody.innerHTML += row;

        });

        if (filtered.length === 0) {
            tbody.innerHTML =
                "<tr><td colspan='10' class='text-center text-muted'>" +
                "No fee records found." +
                "</td></tr>";
        }

        updateStatistics();
    }

    // UPDATE DASHBOARD STATISTICS
    function updateStatistics() {

        let total = 0;
        let collection = 0;

        fees.forEach(function(f) {
            total += Number(f.total);
            collection += Number(f.paid);
        });

        document.getElementById("totalFees").innerText = money(total);

        document.getElementById("totalCollection").innerText =
            money(collection);

        document.getElementById("pendingCollection").innerText =
            money(total - collection);

        document.getElementById("totalRecords").innerText = fees.length;
    }

    // ADD OR UPDATE FEE
    document.getElementById("feeForm").addEventListener("submit", function(event) {

        event.preventDefault();

        let id = document.getElementById("feeId").value;

        let student = document.getElementById("studentName").value.trim();
        let course = document.getElementById("course").value.trim();

        let total = Number(document.getElementById("totalFeesInput").value);
        let paid = Number(document.getElementById("paidAmount").value);

        let date = document.getElementById("paymentDate").value;
        let remarks = document.getElementById("remarks").value.trim();

        if (!student || !course || !date ||
            !Number.isFinite(total) || !Number.isFinite(paid) ||
            total <= 0 || paid < 0 || paid > total) {

            showMessage("Please enter valid fee details. Paid amount cannot exceed total fees.", "danger");
            return;
        }

        let fee = {
            id: id ? Number(id) : Date.now(),
            student: student,
            course: course,
            total: total,
            paid: paid,
            date: date,
            remarks: remarks
        };

        if (id) {

            let index = fees.findIndex(function(f) {
                return f.id === Number(id);
            });

            if (index !== -1) {
                fees[index] = fee;
            }

            showMessage("Fee record updated successfully!", "success");

        } else {

            fees.push(fee);

            showMessage("Fee record added successfully!", "success");
        }

        storeFees();
        resetForm();
        displayFees();

    });

    // EDIT FEE
    function editFee(id) {

        let fee = fees.find(function(f) {
            return f.id === id;
        });

        if (!fee) {
            return;
        }

        document.getElementById("feeId").value = fee.id;
        document.getElementById("studentName").value = fee.student;
        document.getElementById("course").value = fee.course;
        document.getElementById("totalFeesInput").value = fee.total;
        document.getElementById("paidAmount").value = fee.paid;
        document.getElementById("paymentDate").value = fee.date;
        document.getElementById("remarks").value = fee.remarks;

        document.getElementById("formTitle").innerText = "Update Student Fees";
        document.getElementById("submitBtn").innerText = "Update Fee";

        window.scrollTo({
            top: 0,
            behavior: "smooth"
        });
    }

    // DELETE FEE
    function deleteFee(id) {

        if (confirm("Are you sure you want to delete this fee record?")) {

            fees = fees.filter(function(f) {
                return f.id !== id;
            });

            storeFees();
            displayFees();

            showMessage("Fee record deleted successfully!", "success");
        }
    }

    // RESET FORM
    function resetForm() {

        document.getElementById("feeForm").reset();

        document.getElementById("feeId").value = "";

        document.getElementById("formTitle").innerText = "Add Student Fees";

        document.getElementById("submitBtn").innerText = "Add Fee";
    }

    // SEARCH
    document.getElementById("search").addEventListener("input", function() {
        displayFees();
    });

    // INITIAL DISPLAY
    displayFees();

</script>

</body>
</html>
