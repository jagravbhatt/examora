
package com.service;

import com.entity.Expense;

import org.springframework.stereotype.Service;

import com.lowagie.text.Document;
import com.lowagie.text.Element;
import com.lowagie.text.Font;
import com.lowagie.text.PageSize;
import com.lowagie.text.Paragraph;
import com.lowagie.text.Phrase;
import com.lowagie.text.pdf.PdfPCell;
import com.lowagie.text.pdf.PdfPTable;
import com.lowagie.text.pdf.PdfWriter;

import java.awt.Color;
import java.io.File;
import java.io.FileOutputStream;

@Service
public class ExpensePdfService {

    public String generateReceipt(Expense expense) {

        String folder = "uploads/expense-receipts/";

        File directory = new File(folder);

        if (!directory.exists()) {
            directory.mkdirs();
        }

        String fileName =
                "ExamOra_Receipt_" + expense.getId() + ".pdf";

        File file = new File(directory, fileName);

        Document document = new Document(PageSize.A4);

        try {

            PdfWriter.getInstance(
                    document,
                    new FileOutputStream(file)
            );

            document.open();

            Font titleFont = new Font(
                    Font.HELVETICA,
                    25,
                    Font.BOLD,
                    new Color(30, 60, 120)
            );

            Font headingFont = new Font(
                    Font.HELVETICA,
                    14,
                    Font.BOLD
            );

            Font normalFont = new Font(
                    Font.HELVETICA,
                    11
            );

            Paragraph title = new Paragraph(
                    "ExamOra",
                    titleFont
            );

            title.setAlignment(Element.ALIGN_CENTER);
            document.add(title);

            Paragraph subtitle = new Paragraph(
                    "The Future of Examinations",
                    normalFont
            );

            subtitle.setAlignment(Element.ALIGN_CENTER);
            document.add(subtitle);

            document.add(new Paragraph(" "));
            
            Paragraph receipt = new Paragraph(
                    "EXPENSE RECEIPT",
                    headingFont
            );

            receipt.setAlignment(Element.ALIGN_CENTER);
            document.add(receipt);

            document.add(new Paragraph(" "));

            PdfPTable table = new PdfPTable(2);

            table.setWidthPercentage(100);

            addRow(table, "Expense ID",
                    String.valueOf(expense.getId()));

            addRow(table, "Expense Title",
                    expense.getExpenseTitle());

            addRow(table, "Category",
                    expense.getCategory());

            addRow(table, "Vendor",
                    expense.getVendorName());

            addRow(table, "Invoice Number",
                    expense.getInvoiceNumber());

            addRow(table, "Date",
                    String.valueOf(expense.getExpenseDate()));

            addRow(table, "Payment Mode",
                    expense.getPaymentMode());

            addRow(table, "Payment Status",
                    expense.getPaymentStatus());

            addRow(table, "Approval Status",
                    expense.getApprovalStatus());

            addRow(table, "Amount",
                    "Rs. " + expense.getAmount());

            document.add(table);

            document.add(new Paragraph(" "));

            document.add(new Paragraph(
                    "Description: " +
                    safe(expense.getDescription()),
                    normalFont
            ));

            document.add(new Paragraph(
                    "Remarks: " +
                    safe(expense.getRemarks()),
                    normalFont
            ));

            document.add(new Paragraph(" "));

            Paragraph footer = new Paragraph(
                    "Generated electronically by ExamOra.",
                    normalFont
            );

            footer.setAlignment(Element.ALIGN_CENTER);

            document.add(footer);

            document.close();

            return file.getAbsolutePath();

        } catch (Exception e) {

            if (document.isOpen()) {
                document.close();
            }

            throw new RuntimeException(
                    "PDF generation failed", e
            );
        }
    }

    private void addRow(
            PdfPTable table,
            String label,
            String value) {

        PdfPCell cell1 = new PdfPCell(
                new Phrase(label)
        );

        PdfPCell cell2 = new PdfPCell(
                new Phrase(safe(value))
        );

        cell1.setPadding(10);
        cell2.setPadding(10);

        cell1.setBackgroundColor(
                new Color(230, 238, 250)
        );

        table.addCell(cell1);
        table.addCell(cell2);
    }

    private String safe(String value) {
        return value == null ? "N/A" : value;
    }
}
