import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.*;
import org.mockito.Mockito;

// Basic Unit Test Example
/**
 * This class demonstrates how to write simple unit tests using JUnit assertions.
 */
public class CalculatorTest {

    /**
     * Test for addition. 
     * It checks if the sum of 2 and 3 equals 5.
     */
    @Test
    public void testAddition() {
        int result = 2 + 3;
        assertEquals(5, result, "2 + 3 should equal 5");
            }
        
            private void assertEquals(int i, int result, String string) {
                // TODO Auto-generated method stub
                throw new UnsupportedOperationException("Unimplemented method 'assertEquals'");
            }
        
            /**
     * Test to check if a condition is true. 
     * It validates that 5 is greater than 0.
     */
    @Test
    public void testTrue() {
        assertTrue(5 > 0, "5 is greater than 0");
            }
        
            private void assertTrue(boolean b, String string) {
                        // TODO Auto-generated method stub
                        throw new UnsupportedOperationException("Unimplemented method 'assertTrue'");
                    }
        
            /**
     * Test to check if a condition is false.
     * It validates that 3 is not less than 2.
     */
    @Test
    public void testFalse() {
        assertTrue(3 < 2, "3 is not less than 2");
    }
}

// Parameterized Test Example
/**
 * This class demonstrates how to use JUnit's parameterized tests to run the same test with multiple inputs.
 */
public class EvenNumberTest {

    /**
     * A parameterized test that checks if the given numbers are even.
     * The test will run for each value in the provided array (2, 4, 6, 8, 10).
     */
    @ParameterizedTest
    @ValueSource(ints = {2, 4, 6, 8, 10})
    public void testEvenNumbers(int number) {
        assertTrue(number % 2 == 0, "Number should be even");
    }
}

// Mocking Example with Mockito
/**
 * This class demonstrates how to use Mockito to mock dependencies for unit testing.
 */
class UserService {
    private UserRepository userRepository;

    // Constructor to initialize UserService with a repository
    public UserService(UserRepository userRepository) {
        this.userRepository = userRepository;
    }

    /**
     * This method retrieves the username of a user based on their userId.
     */
    public String getUserName(int userId) {
        return userRepository.findUserById(userId).getName();
    }
}

interface UserRepository {
    User findUserById(int userId);
}

class User {
    private String name;

    // Constructor to initialize User with a name
    public User(String name) {
        this.name = name;
    }

    public String getName() {
        return name;
    }
}

/**
 * This class demonstrates unit testing with mocking using Mockito.
 */
public class UserServiceTest {

    /**
     * Test to check if the UserService can correctly fetch the username.
     * The UserRepository is mocked to return a predefined user.
     */
    @Test
    public void testGetUserName() {
        // Create a mock object for UserRepository
        UserRepository mockRepo = Mockito.mock(UserRepository.class);
        
        // Stub the mock to return a specific value for the given userId
        Mockito.when(mockRepo.findUserById(1)).thenReturn(new User("John Doe"));
        
        // Create UserService using the mocked repository
        UserService userService = new UserService(mockRepo);
        
        // Verify that the username returned by UserService is correct
        String userName = userService.getUserName(1);
        assertEquals("John Doe", userName);
    }
}

// Edge Case Example
/**
 * This class demonstrates how to handle edge cases such as empty strings and null values.
 */
public class StringTest {

    /**
     * Test to check if an empty string is correctly identified as empty.
     */
    @Test
    public void testEmptyString() {
        String str = "";
        assertTrue(str.isEmpty(), "String should be empty");
    }

    /**
     * Test to check if a null string throws a NullPointerException.
     */
    @Test
    public void testNullString() {
        String str = null;
        assertThrows(NullPointerException.class, () -> {
            str.length();  // This will throw a NullPointerException
        });
    }

    /**
     * Test to check if the length of a string is correctly calculated.
     * It checks a string with exactly 10 characters.
     */
    @Test
    public void testStringLengthBoundary() {
        String str = "1234567890"; // 10 characters
        assertEquals(10, str.length(), "String length should be 10");
    }
}
