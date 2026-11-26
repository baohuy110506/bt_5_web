package vn.iotstar.service;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import vn.iotstar.entity.Category;

import java.util.Optional;

public interface CategoryService {
    long count();
    Page<Category> findAll(Pageable pageable);
    Page<Category> findByNameContaining(String keyword, Pageable page);
    Optional<Category> findById(Long id);
    Category save(Category category);
    void deleteById(Long id);
}
