public class RandomStudentClass_251fc1ee {
    // 学生信息属性
    private String name;
    private int age;
    private String studentId;
    private String major;
    private double gpa;

    // 构造函数
    public RandomStudentClass_251fc1ee(String name, int age, String studentId, String major, double gpa) {
        this.name = name;
        this.age = age;
        this.studentId = studentId;
        this.major = major;
        this.gpa = gpa;
    }

    // 默认构造函数
    public RandomStudentClass_251fc1ee() {
        this.name = "";
        this.age = 0;
        this.studentId = "";
        this.major = "";
        this.gpa = 0.0;
    }

    // Getter方法
    public String getName() {
        return name;
    }

    public int getAge() {
        return age;
    }

    public String getStudentId() {
        return studentId;
    }

    public String getMajor() {
        return major;
    }

    public double getGpa() {
        return gpa;
    }

    // Setter方法
    public void setName(String name) {
        this.name = name;
    }

    public void setAge(int age) {
        if (age > 0) { // 年龄必须大于0
            this.age = age;
        }
    }

    public void setStudentId(String studentId) {
        this.studentId = studentId;
    }

    public void setMajor(String major) {
        this.major = major;
    }

    public void setGpa(double gpa) {
        if (gpa >= 0.0 && gpa <= 4.0) { // GPA在0.0到4.0之间
            this.gpa = gpa;
        }
    }

    // 其他方法
    public void study(String subject) {
        System.out.println(name + " is studying " + subject);
    }

    public void takeExam(String subject) {
        System.out.println(name + " is taking an exam in " + subject);
    }

    public boolean isHonorStudent() {
        return gpa >= 3.5;
    }

    public int getGraduationYear(int currentYear) {
        // 假设学制为4年
        return currentYear + 4;
    }

    @Override
    public String toString() {
        return "Student{" +
                "name='" + name + '\'' +
                ", age=" + age +
                ", studentId='" + studentId + '\'' +
                ", major='" + major + '\'' +
                ", gpa=" + gpa +
                '}';
    }

    // 测试方法
    public static void main(String[] args) {
        // 创建学生对象
        RandomStudentClass_251fc1ee student1 = new RandomStudentClass_251fc1ee("张三", 20, "S001", "计算机科学", 3.8);
        RandomStudentClass_251fc1ee student2 = new RandomStudentClass_251fc1ee();

        // 测试getter方法
        System.out.println("学生1信息:");
        System.out.println("姓名: " + student1.getName());
        System.out.println("年龄: " + student1.getAge());
        System.out.println("学号: " + student1.getStudentId());
        System.out.println("专业: " + student1.getMajor());
        System.out.println("GPA: " + student1.getGpa());

        // 测试方法
        student1.study("Java编程");
        student1.takeExam("数据结构");
        System.out.println("是否优秀学生: " + student1.isHonorStudent());
        System.out.println("预计毕业年份: " + student1.getGraduationYear(2023));

        System.out.println("\n学生1完整信息: " + student1.toString());

        // 测试setter方法
        student2.setName("李四");
        student2.setAge(19);
        student2.setStudentId("S002");
        student2.setMajor("数学");
        student2.setGpa(3.6);

        System.out.println("\n学生2信息:");
        System.out.println(student2.toString());
        System.out.println("是否优秀学生: " + student2.isHonorStudent());
    }
}