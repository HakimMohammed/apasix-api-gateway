package com.example;

import io.quarkus.hibernate.orm.panache.PanacheEntity;
import jakarta.persistence.Entity;

@Entity
public class Car extends PanacheEntity {
    public String company;
    public String model;
    public Double price;
}
