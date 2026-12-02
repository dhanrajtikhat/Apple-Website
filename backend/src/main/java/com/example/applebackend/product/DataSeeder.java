package com.example.applebackend.product;

import org.springframework.boot.CommandLineRunner;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class DataSeeder {

    @Bean
    CommandLineRunner initProducts(ProductRepository repository) {
        return args -> {
            if (repository.count() == 0) {
                repository.save(new Product("iPhone 14 Pro", "iPhone", 129999.0));
                repository.save(new Product("iPhone 14", "iPhone", 79999.0));
                repository.save(new Product("MacBook Pro 14\"", "Mac", 199999.0));
                repository.save(new Product("iPad 10th Gen", "iPad", 44999.0));
                repository.save(new Product("Apple Watch Series 8", "Watch", 45999.0));
            }
        };
    }
}

