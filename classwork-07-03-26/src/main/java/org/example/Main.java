package org.example;

import jakarta.persistence.EntityManager;
import org.example.repository.SimpleApplicationRepository;
import org.example.util.JpaUtil;

public class Main {
    public static void main(String[] args) {
        EntityManager entityManager = JpaUtil.getEntityManager();
        SimpleApplicationRepository repo =
                new SimpleApplicationRepository(entityManager);

        repo.createTransaction(1L, 2L, 5000);
        repo.getCardsByBank(1L)
                .forEach(c -> System.out.println(c.getPan()));

        entityManager.close();
    }
}