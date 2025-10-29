public class Student {
    // 学生信息属性
    private String name;
    private int age;
    private String studentId;
    private String major;
    private double gpa;

    // 构造函数
    public Student(String name, int age, String studentId, String major, double gpa) {
        this.name = name;
        this.age = age;
        this.studentId = studentId;
        this.major = major;
        this.gpa = gpa;
    }

    // 默认构造函数
    public Student() {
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
        this.age = age;
    }

    public void setStudentId(String studentId) {
        this.studentId = studentId;
    }

    public void setMajor(String major) {
        this.major = major;
    }

    public void setGpa(double gpa) {
        this.gpa = gpa;
    }

    // 业务方法
    public boolean isEligibleForHonorRoll() {
        return gpa >= 3.5;
    }

    public String getAcademicStatus() {
        if (gpa >= 3.7) {
            return "Excellent";
        } else if (gpa >= 3.0) {
            return "Good";
        } else if (gpa >= 2.0) {
            return "Satisfactory";
        } else {
            return "Needs Improvement";
        }
    }

    public int getYearsToGraduate() {
        // 假设标准学制为4年
        int yearsCompleted = (int) (gpa * 0.8); // 简单示例，实际逻辑会更复杂
        return Math.max(0, 4 - yearsCompleted);
    }

    public String toString() {
        return "Student{" +
                "name='" + name + '\'' +
                ", age=" + age +
                ", studentId='" + studentId + '\'' +
                ", major='" + major + '\'' +
                ", gpa=" + gpa +
                ", academicStatus='" + getAcademicStatus() + '\'' +
                '}';
    }

    public boolean equals(Object obj) {
        if (this == obj) return true;
        if (obj == null || getClass() != obj.getClass()) return false;
        
        Student student = (Student) obj;
        
        if (age != student.age) return false;
        if (Double.compare(student.gpa, gpa) != 0) return false;
        if (name != null ? !name.equals(student.name) : student.name != null) return false;
        if (studentId != null ? !studentId.equals(student.studentId) : student.studentId != null) return false;
        return major != null ? major.equals(student.major) : student.major == null;
    }

    public int hashCode() {
        int result;
        long temp;
        result = name != null ? name.hashCode() : 0;
        result = 31 * result + age;
        result = 31 * result + (studentId != null ? studentId.hashCode() : 0);
        result = 31 * result + (major != null ? major.hashCode() : 0);
        temp = Double.doubleToLongBits(gpa);
        result = 31 * result + (int) (temp ^ (temp >>> 32));
        return result;
    }

    // 主方法用于测试
    public static void main(String[] args) {
        Student student1 = new Student("张三", 20, "2021001", "计算机科学", 3.8);
        Student student2 = new Student("李四", 19, "2021002", "数学", 3.2);

        System.out.println(student1);
        System.out.println("是否符合荣誉学生资格: " + student1.isEligibleForHonorRoll());
        System.out.println("学术状态: " + student1.getAcademicStatus());
        System.out.println("预计毕业年限: " + student1.getYearsToGraduate());

        System.out.println();

        System.out.println(student2);
        System.out.println("是否符合荣誉学生资格: " + student2.isEligibleForHonorRoll());
        System.out.println("学术状态: " + student2.getAcademicStatus());
        System.out.println("预计毕业年限: " + student2.getYearsToGraduate());
    }
}