package com.entity;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.time.LocalDate;

import jakarta.persistence.*;

@Entity
@Table(name = "fee")
public class Fee {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String studentName;
    private String course;

    @Column(precision = 12, scale = 2)
    private BigDecimal totalFees = BigDecimal.ZERO;

    @Column(precision = 12, scale = 2)
    private BigDecimal paidAmount = BigDecimal.ZERO;

    private LocalDate paymentDate;
    private String paymentMode;

    private String status;

    @Column(length = 500)
    private String remarks;

    public Fee() {
    }

    @PrePersist
    @PreUpdate
    public void calculateStatus() {

        if (totalFees == null) {
            totalFees = BigDecimal.ZERO;
        }

        if (paidAmount == null) {
            paidAmount = BigDecimal.ZERO;
        }

        totalFees = totalFees.setScale(2, RoundingMode.HALF_UP);
        paidAmount = paidAmount.setScale(2, RoundingMode.HALF_UP);

        if (paidAmount.compareTo(BigDecimal.ZERO) <= 0) {
            status = "PENDING";
        } else if (paidAmount.compareTo(totalFees) >= 0) {
            status = "PAID";
        } else {
            status = "PARTIAL";
        }
    }

    @Transient
    public BigDecimal getPendingAmount() {

        BigDecimal total = totalFees == null
                ? BigDecimal.ZERO : totalFees;

        BigDecimal paid = paidAmount == null
                ? BigDecimal.ZERO : paidAmount;

        BigDecimal pending = total.subtract(paid);

        return pending.max(BigDecimal.ZERO)
                      .setScale(2, RoundingMode.HALF_UP);
    }

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getStudentName() {
        return studentName;
    }

    public void setStudentName(String studentName) {
        this.studentName = studentName;
    }

    public String getCourse() {
        return course;
    }

    public void setCourse(String course) {
        this.course = course;
    }

    public BigDecimal getTotalFees() {
        return totalFees;
    }

    public void setTotalFees(BigDecimal totalFees) {
        this.totalFees = totalFees;
    }

    public BigDecimal getPaidAmount() {
        return paidAmount;
    }

    public void setPaidAmount(BigDecimal paidAmount) {
        this.paidAmount = paidAmount;
    }

    public LocalDate getPaymentDate() {
        return paymentDate;
    }

    public void setPaymentDate(LocalDate paymentDate) {
        this.paymentDate = paymentDate;
    }

    public String getPaymentMode() {
        return paymentMode;
    }

    public void setPaymentMode(String paymentMode) {
        this.paymentMode = paymentMode;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public String getRemarks() {
        return remarks;
    }

    public void setRemarks(String remarks) {
        this.remarks = remarks;
    }
}