package org.example.task1;

public class Main {
    public static void main(String[] args) {
        String name = System.getenv().getOrDefault("NAME", "Тимур");
        String surname = System.getenv().getOrDefault("SURNAME", "Биктеев");
        System.out.println("Привет, " + name + " " + surname + "!");
    }
}
