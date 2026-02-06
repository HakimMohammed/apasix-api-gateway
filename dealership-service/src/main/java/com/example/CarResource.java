package com.example;

import io.quarkus.hibernate.orm.rest.data.panache.PanacheEntityResource;

public interface CarResource extends PanacheEntityResource<Car, Long> {
}
