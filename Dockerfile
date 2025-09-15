# Step 1: Use JDK image to compile Java code
FROM openjdk:17-jdk AS build
WORKDIR /app

# Copy the Java source file into the container
COPY BMICalculator.java .

# Compile the Java program
RUN javac BMICalculator.java

# Step 2: Use a smaller JRE image to run
FROM openjdk:17-jdk-slim
WORKDIR /app

# Copy compiled class files from build stage
COPY --from=build /app/*.class .

# Run the Java program
CMD ["java", "BMICalculator"]
