package org.example.entity;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import jakarta.persistence.*;
import java.util.Set;

@Entity
@Table(name = "residents")
@AllArgsConstructor
@NoArgsConstructor
@Getter
@Setter
public class Resident {
    
    @Id
    @GeneratedValue
    private Long id;

    @Column(nullable = false)
    private String name;

    @ManyToMany(mappedBy = "residents", fetch = FetchType.LAZY)
    private Set<Account> accounts;

}
