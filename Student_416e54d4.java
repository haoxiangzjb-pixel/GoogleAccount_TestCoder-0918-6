public class Student_416e54d4 {
    // 学生信息字段
    private String name;
    private int age;
    private String studentId;
    private double gpa;

    // 构造方法
    public Student_416e54d4(String name, int age, String studentId, double gpa) {
        this.name = name;
        this.age = age;
        this.studentId = studentId;
        this.gpa = gpa;
    }

    // Getter 和 Setter 方法
    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public int getAge() {
        return age;
    }

    public void setAge(int age) {
        this.age = age;
    }

    public String getStudentId() {
        return studentId;
    }

    public void setStudentId(String studentId) {
        this.studentId = studentId;
    }

    public double getGpa() {
        return gpa;
    }

    public void setGpa(double gpa) {
        this.gpa = gpa;
    }

    // 显示学生信息的方法
    public void displayInfo() {
        System.out.println("学生信息:");
        System.out.println("姓名: " + name);
        System.out.println("年龄: " + age);
        System.out.println("学号: " + studentId);
        System.out.println("GPA: " + gpa);
    }

    // 判断是否及格的方法
    public boolean isPassing() {
        return gpa >= 2.0;
    }

    // 主方法用于测试
    public static void main(String[] args) {
        Student_416e54d4 student = new Student_416e54d4("张三", 20, "S001", 3.5);
        student.displayInfo();
        
        if (student.isPassing()) {
            System.out.println("该学生已及格。");
        } else {
            System.out.println("该学生未及格。");
        }
    }
}
