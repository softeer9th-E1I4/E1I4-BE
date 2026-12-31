package e1i4.be;

import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.context.annotation.Import;

@Import(TestcontainersConfiguration.class)
@SpringBootTest
class E1I4BeApplicationTests {

    @Test
    void contextLoads() {
    }

}
