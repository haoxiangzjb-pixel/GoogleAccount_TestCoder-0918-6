#!/usr/bin/perl
use strict;
use warnings;
use File::Spec;
use Time::Piece;

# 检查命令行参数
if (@ARGV < 1) {
    print "用法: $0 <日志文件路径> [输出目录]\n";
    exit 1;
}

my $log_file = $ARGV[0];
my $output_dir = @ARGV > 1 ? $ARGV[1] : '.';

# 检查日志文件是否存在
unless (-e $log_file && -f _) {
    die "错误: 日志文件 '$log_file' 不存在\n";
}

# 创建统计哈希
my %error_stats;

# 打开日志文件
open(my $fh, '<', $log_file) or die "无法打开文件 '$log_file': $!\n";

# 逐行读取日志
while (my $line = <$fh>) {
    # 匹配常见的错误模式（可以根据需要调整）
    if ($line =~ /\b(error|ERROR|Error|error:|Error:|Error\()/i) {
        # 提取错误信息（第一个冒号或括号之前的部分）
        my $error_type;
        if ($line =~ /(\w+)(?::|\(|\s)/) {
            $error_type = $1;
        } else {
            $error_type = 'Unknown';
        }
        
        # 统计错误类型
        $error_stats{$error_type}++;
    }
}

close($fh);

# 生成随机文件名
my $timestamp = localtime->strftime('%Y%m%d_%H%M%S');
my $random_string = join('', map { ('a'..'z', 'A'..'Z', 0..9)[rand 62] } 1..8);
my $output_file = sprintf("%s/error_stats_%s_%s.pl", $output_dir, $timestamp, $random_string);

# 写入统计结果到PL文件
open(my $out_fh, '>', $output_file) or die "无法创建输出文件 '$output_file': $!\n";

print $out_fh <<'HEADER';
#!/usr/bin/perl
use strict;
use warnings;

# 错误统计数据（自动生成）
package ErrorStats;

our $ERROR_DATA = {

HEADER

# 输出统计内容
foreach my $type (sort keys %error_stats) {
    printf $out_fh "    '%s' => %d,\n", $type, $error_stats{$type};
}

print $out_fh <<'FOOTER';
};

sub get_error_count {
    my ($error_type) = @_;
    return $ERROR_DATA->{$error_type} || 0;
}

sub get_all_errors {
    return %{$ERROR_DATA};
}

sub total_errors {
    my $total = 0;
    $total += $_ for values %{$ERROR_DATA};
    return $total;
}

1;
FOOTER

close($out_fh);

print "统计完成！\n";
print "总错误数: ", scalar(keys %error_stats), " 种\n";
print "输出文件: $output_file\n";

# 显示统计摘要
print "\n错误类型统计:\n";
print "-" x 40 . "\n";
foreach my $type (sort { $error_stats{$b} <=> $error_stats{$a} } keys %error_stats) {
    printf "%-20s : %d 次\n", $type, $error_stats{$type};
}
print "-" x 40 . "\n";
printf "总计: %d 种错误类型\n", scalar(keys %error_stats);
