package com.enterprise.complaint.repository;

import com.enterprise.complaint.entity.Complaint;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface ComplaintRepository extends JpaRepository<Complaint, Long> {
    
    // Spring Data JPA creates the query automatically based on method name!
    List<Complaint> findByStatus(String status);
    
    List<Complaint> findByAssignedTo_Id(Long assignedToId);
}
