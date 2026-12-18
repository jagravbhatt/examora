
package com.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.entity.Batch;
import com.service.BatchService;

@Controller
public class BatchController {

    private final BatchService batchService;

    public BatchController(BatchService batchService) {
        this.batchService = batchService;
    }

    // DISPLAY ALL BATCHES
    @GetMapping("/batches")
    public String batches(Model model) {

        model.addAttribute("batches", batchService.getAllBatches());
        model.addAttribute("totalBatches", batchService.getTotalBatches());
        model.addAttribute("batch", new Batch());

        return "batches";
    }

    // SAVE BATCH
    @PostMapping("/batches/save")
    public String saveBatch(
            @ModelAttribute Batch batch,
            RedirectAttributes redirectAttributes) {

        try {
            batchService.saveBatch(batch);
            redirectAttributes.addFlashAttribute(
                    "success", "Batch added successfully!");

        } catch (Exception e) {
            redirectAttributes.addFlashAttribute(
                    "error", "Error saving batch: " + e.getMessage());
        }

        return "redirect:/batches";
    }

    // EDIT BATCH
    @GetMapping("/batches/edit/{id}")
    public String editBatch(
            @PathVariable Long id,
            Model model,
            RedirectAttributes redirectAttributes) {

        Batch batch = batchService.getBatchById(id);

        if (batch == null) {
            redirectAttributes.addFlashAttribute(
                    "error", "Batch not found!");
            return "redirect:/batches";
        }

        model.addAttribute("batch", batch);
        model.addAttribute("batches", batchService.getAllBatches());
        model.addAttribute("totalBatches", batchService.getTotalBatches());

        return "batches";
    }

    // UPDATE BATCH
    @PostMapping("/batches/update/{id}")
    public String updateBatch(
            @PathVariable Long id,
            @ModelAttribute Batch batch,
            RedirectAttributes redirectAttributes) {

        try {
            batchService.updateBatch(id, batch);
            redirectAttributes.addFlashAttribute(
                    "success", "Batch updated successfully!");

        } catch (Exception e) {
            redirectAttributes.addFlashAttribute(
                    "error", "Error updating batch: " + e.getMessage());
        }

        return "redirect:/batches";
    }

    // DELETE BATCH
    @PostMapping("/batches/delete/{id}")
    public String deleteBatch(
            @PathVariable Long id,
            RedirectAttributes redirectAttributes) {

        try {
            batchService.deleteBatch(id);
            redirectAttributes.addFlashAttribute(
                    "success", "Batch deleted successfully!");

        } catch (Exception e) {
            redirectAttributes.addFlashAttribute(
                    "error", "Error deleting batch: " + e.getMessage());
        }

        return "redirect:/batches";
    }
}
