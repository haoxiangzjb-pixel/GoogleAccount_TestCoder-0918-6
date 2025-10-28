import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.*;

public class RandomTestXYZ123 {
    
    @Test
    public void testAddIntegers() {
        Calculator calculator = new Calculator();
        int result = calculator.add(5, 3);
        assertEquals(8, result, "5 + 3 should equal 8");
    }
    
    @Test
    public void testAddNegativeNumbers() {
        Calculator calculator = new Calculator();
        int result = calculator.add(-5, -3);
        assertEquals(-8, result, "-5 + (-3) should equal -8");
    }
    
    @Test
    public void testAddZero() {
        Calculator calculator = new Calculator();
        int result = calculator.add(10, 0);
        assertEquals(10, result, "10 + 0 should equal 10");
    }
    
    @Test
    public void testAddDouble() {
        Calculator calculator = new Calculator();
        double result = calculator.add(5.5, 3.2);
        assertEquals(8.7, result, 0.001, "5.5 + 3.2 should equal 8.7");
    }
    
    @Test
    public void testAddDoubleWithZero() {
        Calculator calculator = new Calculator();
        double result = calculator.add(7.8, 0.0);
        assertEquals(7.8, result, 0.001, "7.8 + 0.0 should equal 7.8");
    }
}