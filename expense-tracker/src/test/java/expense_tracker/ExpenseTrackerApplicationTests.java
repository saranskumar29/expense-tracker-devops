package expense_tracker;

import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;

@SpringBootTest(properties = {
        "DB_URL=jdbc:postgresql://localhost:5432/expense_db",
        "DB_USERNAME=postgres",
        "DB_PASSWORD=postgres"
})
class ExpenseTrackerApplicationTests {

    @Test
    void contextLoads() {
    }
}