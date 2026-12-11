package com.shopeasy.catalog;

import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

public interface ProductRepository extends JpaRepository<Product, Long> {

    List<Product> findByFeaturedTrueOrderByIdAsc();

    List<Product> findByCategoryIgnoreCaseOrderByNameAsc(String category);

    @Query("select p from Product p where lower(p.name) like lower(concat('%', :q, '%')) "
            + "or lower(p.category) like lower(concat('%', :q, '%')) order by p.name")
    List<Product> searchByNameOrCategory(@Param("q") String q);

    @Query("select p from Product p where lower(p.description) like lower(concat('%', :q, '%')) order by p.name")
    List<Product> searchDescriptions(@Param("q") String q);

    @Query("select distinct p.category from Product p order by p.category")
    List<String> findCategories();

    List<Product> findByStockLessThan(int stock);
}
