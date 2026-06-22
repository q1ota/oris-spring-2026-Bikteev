package org.example.repository;

import jakarta.persistence.EntityManager;
import org.example.entity.*;

import java.util.List;

public class SimpleApplicationRepository {

    private final EntityManager entityManager;

    public SimpleApplicationRepository(EntityManager entityManager) {
        this.entityManager = entityManager;
    }

    public void createTransaction(Long fromCardId, Long toCardId, double amount) {
        entityManager.getTransaction().begin();

        Card from = entityManager.find(Card.class, fromCardId);
        Card to = entityManager.find(Card.class, toCardId);

        TransactionDetails details = new TransactionDetails();

        Transaction tx = new Transaction();
        tx.setAmount(amount);
        tx.setFromCard(from);
        tx.setToCard(to);
        tx.setDetails(details);
        tx.setDate(java.time.LocalDateTime.now());

        entityManager.persist(tx);
        entityManager.getTransaction().commit();
    }

    public List<Card> getCardsByBank(Long bankId) {
        return entityManager.createQuery(
                        "SELECT c FROM Card c WHERE c.bank.id = :bankId",
                        Card.class
                ).setParameter("bankId", bankId)
                .getResultList();
    }

    public List<Resident> getResidentsWithCards() {
        return entityManager.createQuery(
                """
                SELECT DISTINCT r FROM Resident r
                JOIN r.accounts a
                JOIN a.cards c
                """,
                Resident.class
        ).getResultList();
    }

    public void addResidentToAccount(Long accountId, Long residentId) {
        entityManager.getTransaction().begin();

        Account account = entityManager.find(Account.class, accountId);
        Resident resident = entityManager.find(Resident.class, residentId);

        account.getResidents().add(resident);
        resident.getAccounts().add(account);
        entityManager.getTransaction().commit();
    }
}