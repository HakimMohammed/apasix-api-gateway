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
    public void seedCars() {
        if (Car.count() > 0) return; // avoid duplicate seeding

        String[] companies = {"Toyota", "Ford", "BMW", "Audi", "Tesla"};
        String[] models = {"Model A", "Model B", "Model C", "Model D", "Model E"};

        for (int i = 1; i <= 20; i++) {
            Car car = new Car();
            car.company = companies[random.nextInt(companies.length)];
            car.model = models[random.nextInt(models.length)];
            car.price = 20000.0 + random.nextInt(30000); // price between 20k-50k
            car.persist();
        }

        System.out.println("Seeded 20 cars!");
    }
}
