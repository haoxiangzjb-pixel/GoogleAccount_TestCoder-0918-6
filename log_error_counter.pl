#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 检查命令行参数
if (@ARGV < 1) {
    print "用法: $0 <日志文件路径>\n";
    exit 1;
}

my $log_file = $ARGV[0];

# 检查日志文件是否存在
unless (-e $log_file) {
    print "错误: 日志文件 '$log_file' 不存在\n";
    exit 1;
}

# 打开日志文件
open(my $fh, '<', $log_file) or die "无法打开文件 '$log_file': $!";

# 错误计数器
my %error_count;
my $total_errors = 0;

# 读取文件并统计错误
while (my $line = <$fh>) {
    chomp $line;
    
    # 查找包含错误的行（可以根据需要调整错误模式）
    if ($line =~ /error|ERROR|Error|exception|EXCEPTION|Exception|fail|FAIL|Fail/i) {
        # 提取错误类型
        my ($error_type) = $line =~ /(error|ERROR|Error|exception|EXCEPTION|Exception|fail|FAIL|Fail)/i;
        $error_type = lc($error_type); # 转换为小写以便统一计数
        
        $error_count{$error_type}++;
        $total_errors++;
    }
}

close($fh);

# 创建随机命名的输出文件
my $random_name = generate_random_name();
my $output_file = "${random_name}.pl";

# 将结果写入随机命名的.pl文件
open(my $out_fh, '>', $output_file) or die "无法创建输出文件 '$output_file': $!";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "# 错误统计结果\n";
print $out_fh "# 从日志文件: $log_file\n\n";

print $out_fh "# 总错误数: $total_errors\n";
print $out_fh "my \%error_statistics = (\n";

for my $error_type (sort keys %error_count) {
    print $out_fh "    '$error_type' => $error_count{$error_type},\n";
}

print $out_fh ");\n\n";
print $out_fh "# 打印统计结果\n";
print $out_fh "print \"错误统计结果:\\n\";\n";
print $out_fh "for my \$type (sort keys \%error_statistics) {\n";
print $out_fh "    print \"\$type: \$error_statistics{\$type} 次\\n\";\n";
print $out_fh "}\n";

close($out_fh);

print "错误统计已完成。\n";
print "统计结果已保存到: $output_file\n";
print "总错误数: $total_errors\n";

# 生成随机文件名的函数
sub generate_random_name {
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $name = '';
    for (1..10) {  # 生成10个字符的随机名称
        $name .= $chars[rand @chars];
    }
    return $name;
}