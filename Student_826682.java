/**
 * 学生类，包含学生的基本信息和相关操作方法
 */
public class Student {
    // 学生属性
    private String name;
    private int age;
    private String studentId;
    private double grade;
    private String major;

    // 无参构造函数
    public Student() {
        this.name = "";
        this.age = 0;
        this.studentId = "";
        this.grade = 0.0;
        this.major = "";
    }

    // 有参构造函数
    public Student(String name, int age, String studentId, double grade, String major) {
        this.name = name;
        this.age = age;
        this.studentId = studentId;
        this.grade = grade;
        this.major = major;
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

    public double getGrade() {
        return grade;
    }

    public String getMajor() {
        return major;
    }

    // Setter方法
    public void setName(String name) {
        this.name = name;
    }

    public void setAge(int age) {
        if (age > 0 && age < 150) { // 年龄合理性检查
            this.age = age;
        } else {
            System.out.println("输入的年龄不合理！");
        }
    }

    public void setStudentId(String studentId) {
        this.studentId = studentId;
    }

    public void setGrade(double grade) {
        if (grade >= 0.0 && grade <= 100.0) { // 成绩合理性检查
            this.grade = grade;
        } else {
            System.out.println("输入的成绩不合理！成绩应在0-100之间");
        }
    }

    public void setMajor(String major) {
        this.major = major;
    }

    // 计算等级的方法
    public String getGradeLevel() {
        if (grade >= 90) {
            return "A";
        } else if (grade >= 80) {
            return "B";
        } else if (grade >= 70) {
            return "C";
        } else if (grade >= 60) {
            return "D";
        } else {
            return "F";
        }
    }

    // 判断是否及格的方法
    public boolean isPass() {
        return grade >= 60;
    }

    // 显示学生信息的方法
    public void displayInfo() {
        System.out.println("=== 学生信息 ===");
        System.out.println("姓名: " + name);
        System.out.println("年龄: " + age);
        System.out.println("学号: " + studentId);
        System.out.println("成绩: " + grade);
        System.out.println("专业: " + major);
        System.out.println("等级: " + getGradeLevel());
        System.out.println("是否及格: " + (isPass() ? "是" : "否"));
    }

    // 重写toString方法
    @Override
    public String toString() {
        return "Student{" +
                "name='" + name + '\'' +
                ", age=" + age +
                ", studentId='" + studentId + '\'' +
                ", grade=" + grade +
                ", major='" + major + '\'' +
                '}';
    }

    // 重写equals方法
    @Override
    public boolean equals(Object obj) {
        if (this == obj) return true;
        if (obj == null || getClass() != obj.getClass()) return false;
        
        Student student = (Student) obj;
        
        if (age != student.age) return false;
        if (Double.compare(student.grade, grade) != 0) return false;
        if (name != null ? !name.equals(student.name) : student.name != null) return false;
        if (studentId != null ? !studentId.equals(student.studentId) : student.studentId != null) return false;
        return major != null ? major.equals(student.major) : student.major == null;
    }

    // 重写hashCode方法
    @Override
    public int hashCode() {
        int result;
        long temp;
        result = name != null ? name.hashCode() : 0;
        result = 31 * result + age;
        result = 31 * result + (studentId != null ? studentId.hashCode() : 0);
        temp = Double.doubleToLongBits(grade);
        result = 31 * result + (int) (temp ^ (temp >>> 32));
        result = 31 * result + (major != null ? major.hashCode() : 0);
        return result;
    }
}