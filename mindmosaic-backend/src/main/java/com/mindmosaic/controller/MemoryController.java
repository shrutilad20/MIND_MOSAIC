package com.mindmosaic.controller;

import com.mindmosaic.dto.MemoryRequest;
import com.mindmosaic.model.Memory;
import com.mindmosaic.service.MemoryService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/memories")
public class MemoryController {

    @Autowired
    private MemoryService memoryService;

    @PostMapping
    public ResponseEntity<Memory> createMemory(@RequestBody MemoryRequest request) {
        return ResponseEntity.ok(memoryService.createMemory(request));
    }

    @GetMapping
    public ResponseEntity<List<Memory>> getAllMemories() {
        return ResponseEntity.ok(memoryService.getAllMemories());
    }

    @GetMapping("/{id}")
    public ResponseEntity<Memory> getMemoryById(@PathVariable Long id) {
        return ResponseEntity.ok(memoryService.getMemoryById(id));
    }
}
