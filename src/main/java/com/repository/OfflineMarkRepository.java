
package com.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.entity.OfflineMark;

public interface OfflineMarkRepository
        extends JpaRepository<OfflineMark, Long> {

}
