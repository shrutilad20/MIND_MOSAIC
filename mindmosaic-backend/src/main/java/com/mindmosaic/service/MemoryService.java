package com.mindmosaic.service;

import com.mindmosaic.dto.MemoryRequest;
import com.mindmosaic.model.Memory;
import com.mindmosaic.model.Patient;
import com.mindmosaic.repository.MemoryRepository;
import com.mindmosaic.repository.PatientRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.util.List;

@Service
public class MemoryService {

    @Autowired
    private MemoryRepository memoryRepository;

    @Autowired
    private PatientRepository patientRepository;

    public Memory createMemory(MemoryRequest request) {
        if (request.getPatientId() == null) {
            throw new IllegalArgumentException("Patient ID cannot be null");
        }

        Patient patient = patientRepository.findById(request.getPatientId())
                .orElseThrow(() -> new RuntimeException("Patient not found with id " + request.getPatientId()));

        Memory memory = new Memory();
        memory.setTitle(request.getTitle());
        memory.setCaption(request.getCaption());
        memory.setFileUrl(request.getFileUrl());
        memory.setContentType(request.getContentType());
        memory.setSizeBytes(request.getSizeBytes());
        memory.setCreatedAt(LocalDateTime.now());
        memory.setPatient(patient);

        return memoryRepository.save(memory);
    }

    public List<Memory> getAllMemories() {
        return memoryRepository.findAll();
    }

    public Memory getMemoryById(Long id) {
        return memoryRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Memory not found with id " + id));
    }
}
