package com.mindmosaic.service;

import com.mindmosaic.dto.ScheduleRequest;
import com.mindmosaic.model.Patient;
import com.mindmosaic.model.Schedule;
import com.mindmosaic.repository.PatientRepository;
import com.mindmosaic.repository.ScheduleRepository;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class ScheduleService {

    private final ScheduleRepository scheduleRepository;
    private final PatientRepository patientRepository;

    public ScheduleService(ScheduleRepository scheduleRepository, PatientRepository patientRepository) {
        this.scheduleRepository = scheduleRepository;
        this.patientRepository = patientRepository;
    }

    public Schedule createSchedule(ScheduleRequest request) {
        Patient patient = patientRepository.findById(request.getPatientId())
                .orElseThrow(() -> new RuntimeException("Patient not found"));
        Schedule schedule = new Schedule();
        schedule.setTitle(request.getTitle());
        schedule.setDescription(request.getDescription());
        schedule.setScheduledAt(request.getScheduledAt());
        schedule.setActive(request.isActive());
        schedule.setPatient(patient);
        return scheduleRepository.save(schedule);
    }

    public List<Schedule> getAllSchedules() {
        return scheduleRepository.findAll();
    }
}
