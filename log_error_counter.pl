#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 获取命令行参数（日志文件路径）
my $log_file = $ARGV[0];
if (!$log_file || !-e $log_file) {
    print "用法: $0 <日志文件路径>\n";
    print "错误: 请提供有效的日志文件路径\n";
    exit 1;
}

# 读取日志文件并统计错误
my $error_count = 0;
my $warning_count = 0;
my $info_count = 0;

open(my $fh, '<', $log_file) or die "无法打开文件 '$log_file': $!";

while (my $line = <$fh>) {
    chomp $line;
    
    # 统计错误（包含ERROR, Error, error等）
    if ($line =~ /\b(?:ERROR|Error|error)\b/i) {
        $error_count++;
    }
    
    # 统计警告（包含WARNING, Warning, warning等）
    if ($line =~ /\b(?:WARNING|Warning|warning|WARN|Warn|warn)\b/i) {
        $warning_count++;
    }
    
    # 统计信息（包含INFO, Info, info等）
    if ($line =~ /\b(?:INFO|Info|info)\b/i) {
        $info_count++;
    }
}

close($fh);

# 创建随机命名的.pl文件来保存结果
my $random_name = "error_stats_" . int(rand(10000)) . ".pl";
open(my $out_fh, '>', $random_name) or die "无法创建输出文件 '$random_name': $!";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "# 错误统计结果\n";
print $out_fh "# 从日志文件: $log_file\n\n";
print $out_fh "my \$error_count = $error_count;\n";
print $out_fh "my \$warning_count = $warning_count;\n";
print $out_fh "my \$info_count = $info_count;\n\n";
print $out_fh "print \"错误数量: \$error_count\\n\";\n";
print $out_fh "print \"警告数量: \$warning_count\\n\";\n";
print $out_fh "print \"信息数量: \$info_count\\n\";\n";

close($out_fh);

print "错误统计完成!\n";
print "错误数量: $error_count\n";
print "警告数量: $warning_count\n";
print "信息数量: $info_count\n";
print "结果已保存到: $random_name\n";