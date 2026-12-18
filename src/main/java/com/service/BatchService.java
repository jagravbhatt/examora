
package com.service;

import java.util.List;

import org.springframework.stereotype.Service;

import com.entity.Batch;
import com.repository.BatchRepository;

@Service
public class BatchService {

    private final BatchRepository batchRepository;

    public BatchService(BatchRepository batchRepository) {
        this.batchRepository = batchRepository;
    }

    // CREATE
    public Batch saveBatch(Batch batch) {

        batch.setId(null);

        if (batch.getStatus() == null || batch.getStatus().isBlank()) {
            batch.setStatus("Active");
        }

        return batchRepository.save(batch);
    }

    // READ ALL
    public List<Batch> getAllBatches() {
        return batchRepository.findAll();
    }

    // READ BY ID
    public Batch getBatchById(Long id) {
        return batchRepository.findById(id).orElse(null);
    }

    // UPDATE
    public Batch updateBatch(Long id, Batch batch) {

        Batch existing = batchRepository.findById(id)
                .orElseThrow(() ->
                    new IllegalArgumentException("Batch not found"));

        existing.setBatchName(batch.getBatchName());
        existing.setCourseName(batch.getCourseName());
        existing.setTrainerName(batch.getTrainerName());
        existing.setStartDate(batch.getStartDate());
        existing.setEndDate(batch.getEndDate());
        existing.setStartTime(batch.getStartTime());
        existing.setEndTime(batch.getEndTime());
        existing.setCapacity(batch.getCapacity());
        existing.setStatus(batch.getStatus());

        // Update Teaching Mode
        existing.setTeachingMode(batch.getTeachingMode());

        return batchRepository.save(existing);
    }

    // DELETE
    public void deleteBatch(Long id) {
        batchRepository.deleteById(id);
    }

    // TOTAL BATCHES
    public long getTotalBatches() {
        return batchRepository.count();
    }
}
