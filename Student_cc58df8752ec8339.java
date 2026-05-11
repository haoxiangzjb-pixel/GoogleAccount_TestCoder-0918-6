/**
 * 学生类，包含学生基本信息和相关方法
 */
public class Student_cc58df8752ec8339 {
    // 学生信息字段
    private String name;      // 姓名
    private int age;          // 年龄
    private String studentId; // 学号
    private double gpa;       // 平均绩点

    /**
     * 构造方法
     * @param name 姓名
     * @param age 年龄
     * @param studentId 学号
     * @param gpa 平均绩点
     */
    public Student_cc58df8752ec8339(String name, int age, String studentId, double gpa) {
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
        if (age > 0 && age < 150) {
            this.age = age;
        }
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
        if (gpa >= 0.0 && gpa <= 4.0) {
            this.gpa = gpa;
        }
    }

    /**
     * 显示学生信息
     */
    public void displayInfo() {
        System.out.println("=== 学生信息 ===");
        System.out.println("姓名: " + name);
        System.out.println("年龄: " + age);
        System.out.println("学号: " + studentId);
        System.out.println("平均绩点: " + gpa);
        System.out.println("================");
    }

    /**
     * 判断学生是否及格（GPA >= 2.0）
     * @return true 表示及格，false 表示不及格
     */
    public boolean isPassing() {
        return gpa >= 2.0;
    }

    /**
     * 更新学生信息
     * @param name 新姓名
     * @param age 新年龄
     * @param studentId 新学号
     * @param gpa 新平均绩点
     */
    public void updateInfo(String name, int age, String studentId, double gpa) {
        this.name = name;
        this.setAge(age);
        this.studentId = studentId;
        this.setGpa(gpa);
    }

    /**
     * 主方法，用于测试
     */
    public static void main(String[] args) {
        // 创建学生对象
        Student_cc58df8752ec8339 student = new Student_cc58df8752ec8339(
            "张三", 20, "2024001", 3.5
        );

        // 显示学生信息
        student.displayInfo();

        // 判断是否及格
        if (student.isPassing()) {
            System.out.println("该学生已及格！");
        } else {
            System.out.println("该学生不及格！");
        }

        // 更新学生信息
        student.updateInfo("李四", 21, "2024002", 1.8);
        System.out.println("\n更新后的信息：");
        student.displayInfo();

        // 再次判断是否及格
        if (student.isPassing()) {
            System.out.println("该学生已及格！");
        } else {
            System.out.println("该学生不及格！");
        }
    }
}
