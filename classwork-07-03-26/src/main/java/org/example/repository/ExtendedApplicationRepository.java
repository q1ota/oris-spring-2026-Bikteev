package org.example.repository;

import jakarta.persistence.EntityManager;
import org.example.entity.Account;
import org.example.entity.Bank;
import org.example.entity.Transaction;

import java.util.List;

public class ExtendedApplicationRepository {

    private final EntityManager entityManager;

    public ExtendedApplicationRepository(EntityManager entityManager) {
        this.entityManager = entityManager;
    }

    public List<Transaction> getTransactionsByAccountId(Long accountId) {
        return entityManager.createQuery(
                        """
                        SELECT DISTINCT t FROM Transaction t
                        JOIN FETCH t.fromCard fc
                        JOIN FETCH t.toCard tc
                        WHERE fc.account.id = :accountId OR tc.account.id = :accountId
                        """,
                        Transaction.class
                )
                .setParameter("accountId", accountId)
                .getResultList();
    }

    public List<Account> getAccountsWithLargeTransactions(double minAmount) {
        return entityManager.createQuery(
                        """
                        SELECT DISTINCT a
                        FROM Account a
                        JOIN a.cards c
                        WHERE EXISTS (
                            SELECT t FROM Transaction t WHERE t.amount > :minAmount AND (t.fromCard = c OR t.toCard = c)
                        )
                        """,
                        Account.class
                )
                .setParameter("minAmount", minAmount)
                .getResultList();
    }

    public List<Account> getAccountsNotResidentOf(Long residentCountryId) {
        return entityManager.createQuery(
                        """
                        SELECT a
                        FROM Account a
                        WHERE a.id NOT IN (
                            SELECT a2.id FROM Account a2 JOIN a2.residents r WHERE r.id = :residentId
                        )
                        """,
                        Account.class
                )
                .setParameter("residentId", residentCountryId)
                .getResultList();
    }

    public List<Bank> getBanksWithCardsWithoutTransactions() {
        return entityManager.createQuery(
                        """
                        SELECT DISTINCT b
                        FROM Bank b
                        JOIN b.cards c
                        WHERE NOT EXISTS (
                            SELECT t FROM Transaction t WHERE t.fromCard = c OR t.toCard = c
                        )
                        """,
                        Bank.class
                )
                .getResultList();
    }

    public List<Bank> getBanksWithTransactionsBetweenResidents(Long residentId1, Long residentId2) {
        return entityManager.createQuery(
                        """
                        SELECT DISTINCT b
                        FROM Bank b
                        JOIN b.cards c
                        WHERE EXISTS (
                            SELECT t FROM Transaction t
                            JOIN t.fromCard fc
                            JOIN fc.account fa
                            JOIN fa.residents ra
                            JOIN t.toCard tc
                            JOIN tc.account ta
                            JOIN ta.residents rb
                            WHERE (ra.id = :r1 AND rb.id = :r2)
                               OR (ra.id = :r2 AND rb.id = :r1)
                              AND (fc = c OR tc = c)
                        )
                        """,
                        Bank.class
                )
                .setParameter("r1", residentId1)
                .setParameter("r2", residentId2)
                .getResultList();
    }
}

