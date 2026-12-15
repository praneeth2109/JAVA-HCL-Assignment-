// OOP Concepts: classes, objects, constructors, this, super, encapsulation

class ClassesAndObjects {

    static class AccountHolder {
        private String fullName;
        private String email;
        protected String tier; // accessible to child classes

        // Default constructor calls the main constructor using this()
        public AccountHolder() {
            this("Guest", "guest@mail.com", "Basic");
        }

        public AccountHolder(String fullName, String email, String tier) {
            this.fullName = fullName;
            this.email = email;
            this.tier = tier;
        }

        public String getFullName() { return fullName; }
        public void setFullName(String fullName) { this.fullName = fullName; }

        public String getEmail() { return email; }

        public void printDetails() {
            System.out.println("Holder: " + fullName + " (" + email + "), Tier: " + tier);
        }
    }

    static class PremiumMember extends AccountHolder {
        private int rewardPoints;

        public PremiumMember(String fullName, String email, int rewardPoints) {
            super(fullName, email, "Gold"); // call parent constructor
            this.rewardPoints = rewardPoints;
        }

        @Override
        public void printDetails() {
            super.printDetails(); // call parent method
            System.out.println("Reward Points: " + rewardPoints);
        }
    }

    public static void main(String[] args) {
        AccountHolder basicUser = new AccountHolder();
        basicUser.setFullName("Karthik");
        basicUser.printDetails();

        PremiumMember vip = new PremiumMember("Sneha", "sneha@mail.com", 450);
        vip.printDetails();
    }
}
