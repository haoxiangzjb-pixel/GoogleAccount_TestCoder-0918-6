#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 生成随机文件名
sub generate_random_filename {
    my $chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    my $filename = '';
    for (1..10) {
        $filename .= substr($chars, rand(length($chars)), 1);
    }
    return $filename . '.pl';
}

# 解析日志并统计错误
sub parse_log_file {
    my ($log_file) = @_;
    my $error_count = 0;
    my @error_lines = ();
    
    open(my $fh, '<', $log_file) or die "无法打开日志文件 '$log_file': $!";
    
    while (my $line = <$fh>) {
        chomp $line;
        # 查找包含错误关键词的行（可根据需要修改关键词）
        if ($line =~ /error|Error|ERROR|failed|Failed|FAILED|exception|Exception|EXCEPTION/i) {
            $error_count++;
            push @error_lines, $line;
        }
    }
    
    close($fh);
    
    return ($error_count, \@error_lines);
}

# 主程序
if (@ARGV < 1) {
    print "用法: $0 <日志文件路径>\n";
    print "例如: $0 /path/to/your/logfile.log\n";
    exit 1;
}

my $log_file = $ARGV[0];

if (!-e $log_file) {
    print "错误: 日志文件 '$log_file' 不存在\n";
    exit 1;
}

print "正在解析日志文件: $log_file\n";

my ($error_count, $error_lines) = parse_log_file($log_file);

print "错误统计完成。发现 $error_count 个错误。\n";

# 生成随机文件名
my $random_filename = generate_random_filename();
print "将结果保存到随机命名的文件: $random_filename\n";

# 创建结果文件
open(my $out_fh, '>', $random_filename) or die "无法创建输出文件 '$random_filename': $!";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "# 日志解析结果\n";
print $out_fh "# 源日志文件: $log_file\n";
print $out_fh "# 错误总数: $error_count\n";
print $out_fh "# 生成时间: " . localtime() . "\n\n";

print $out_fh "# 错误详情:\n";
for my $i (0..$#$error_lines) {
    print $out_fh "# " . ($i+1) . ": " . $error_lines->[$i] . "\n";
}

close($out_fh);

print "结果已保存到文件: $random_filename\n";

# 如果需要，可以同时保存一个统计摘要
my $summary_filename = "error_summary_" . generate_random_filename();
open(my $summary_fh, '>', $summary_filename) or die "无法创建摘要文件 '$summary_filename': $!";

print $summary_fh "#!/usr/bin/perl\n";
print $summary_fh "# 错误统计摘要\n";
print $summary_fh "# 源日志文件: $log_file\n";
print $summary_fh "# 错误总数: $error_count\n";
print $summary_fh "# 生成时间: " . localtime() . "\n\n";

print $summary_fh "my \$error_count = $error_count;\n";
print $summary_fh "my \$source_log = '$log_file';\n";
print $summary_fh "my \$timestamp = '" . localtime() . "';\n\n";

print $summary_fh "print \"日志文件 $log_file 中发现 \$error_count 个错误\\n\";\n";

close($summary_fh);

print "摘要文件已保存到: $summary_filename\n";