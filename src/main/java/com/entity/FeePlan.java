
package com.entity;

import java.math.BigDecimal;

import jakarta.persistence.*;

@Entity
@Table(name = "fee_plans")
public class FeePlan {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String planName;

    private String course;

    private String batchType;

    private BigDecimal amount;

    private BigDecimal discount = BigDecimal.ZERO;

    private String duration;

    private String facultyName;

    private String assistantFaculty;

    private Integer maxStudents;

    private String courseLevel;

    private String description;

    private String status = "ACTIVE";

    public FeePlan() {
    }

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getPlanName() {
        return planName;
    }

    public void setPlanName(String planName) {
        this.planName = planName;
    }

    public String getCourse() {
        return course;
    }

    public void setCourse(String course) {
        this.course = course;
    }

    public String getBatchType() {
        return batchType;
    }

    public void setBatchType(String batchType) {
        this.batchType = batchType;
    }

    public BigDecimal getAmount() {
        return amount;
    }

    public void setAmount(BigDecimal amount) {
        this.amount = amount;
    }

    public BigDecimal getDiscount() {
        return discount;
    }

    public void setDiscount(BigDecimal discount) {
        this.discount = discount;
    }

    public String getDuration() {
        return duration;
    }

    public void setDuration(String duration) {
        this.duration = duration;
    }

    public String getFacultyName() {
        return facultyName;
    }

    public void setFacultyName(String facultyName) {
        this.facultyName = facultyName;
    }

    public String getAssistantFaculty() {
        return assistantFaculty;
    }

    public void setAssistantFaculty(String assistantFaculty) {
        this.assistantFaculty = assistantFaculty;
    }

    public Integer getMaxStudents() {
        return maxStudents;
    }

    public void setMaxStudents(Integer maxStudents) {
        this.maxStudents = maxStudents;
    }

    public String getCourseLevel() {
        return courseLevel;
    }

    public void setCourseLevel(String courseLevel) {
        this.courseLevel = courseLevel;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    @Transient
    public BigDecimal getFinalAmount() {
        BigDecimal fee = amount == null
                ? BigDecimal.ZERO : amount;

        BigDecimal discountAmount = discount == null
                ? BigDecimal.ZERO : discount;

        return fee.subtract(discountAmount);
    }
}
