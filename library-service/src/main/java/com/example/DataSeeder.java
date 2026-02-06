package com.example;

import jakarta.annotation.PostConstruct;
import jakarta.enterprise.context.ApplicationScoped;
import jakarta.transaction.Transactional;

import java.util.Random;

@ApplicationScoped
public class DataSeeder {
    private final Random random = new Random();

    @PostConstruct
    @Transactional
    public void seedBooks() {
        if (Book.count() > 0) return; // avoid duplicate seeding

        for (int i = 1; i <= 20; i++) {
            Book book = new Book();
            book.title = "Book Title " + i;
            book.description = "Description for book " + i;
            book.author = "Author " + ((i % 5) + 1); // just some variation
            book.persist();
        }

        System.out.println("Seeded 20 books!");
    }
}
