# Calculator JUnit Test

This project contains a Calculator class with an add method and a corresponding JUnit test.

## Files

- `src/main/java/Calculator.java` - The Calculator class with the add method
- `src/test/java/CalculatorAdditionTest.java` - JUnit tests for the add method
- `pom.xml` - Maven configuration file with JUnit dependencies

## To run the tests

If you have Maven installed, you can run:

```bash
mvn test
```

Or compile and run manually with:

```bash
# Compile the source files
javac -d target/classes src/main/java/*.java

# Download JUnit dependencies and compile tests
# (This requires JUnit JARs in your classpath)

# Run the tests
# java -cp "target/classes:path/to/junit-jars/*" org.junit.runner.JUnitCore CalculatorAdditionTest
```