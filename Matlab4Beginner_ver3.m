%% MATLAB 快速入门现场演示脚本 (2026春 计算力学课)
% 建议命令 
clc; clear; close all; % 三清

%% 1. 变量、表达式与基本运算
% 就像超级计算器一样工作
a = 10; 
b = 3;
c = a^2 + sqrt(16) - sin(pi/2); % 表达式运算
s_char = 'NEU';
s_sting = "NEU";

% 基本运算
disp(1+1); 
disp(1-1); 
disp(1/3);
disp(2^3);
disp(8^(1/3)); % 运算优先级的问题 disp(8^1/3);
% 乘法 
disp(1*3); 
a=[1,2,4;3,4,5]; b=[1,2,4;3,4,5];
a*b'  % 直接a*b会报错

%注意按照元素乘
a = [1,2,3,4]; %1*4矩阵，即向
a.^2
a'*a   % '为矩阵转置

%% 2. 输入与输出交互
% 格式化输出 (fprintf)
fprintf('1. 基本运算演示：\n');
fprintf('第%d次,计算结果 c = %.2f\n', b,c);
fprintf('----------------------------\n\n');

% 演示如何从用户那里获取参数
name = '桁架分析';
force = input('请输入作用力大小 (N) [直接按回车默认为100]: ');
if isempty(force)
    force = 100;
end
fprintf('项目 [%s] 的输入力为: %.1f N\n', name, force);
disp('提示：使用 disp 也可以快速显示变量内容');
fprintf('----------------------------\n\n');

%% 3. 矩阵构建 (手动与快速生成)
% A. 手动创建
row_vec = [1, 2, 3, 4];      % 行向量
col_vec = [1; 2; 3; 4];      % 列向量
mat_2x2 = [1, 2; 3, 4];      % 2x2 矩阵

% B. 快速生成 (网格划分与预分配常用)
ma = rand(3);  % 演示如何获取帮助 help doc
E_zeros = zeros(3, 5);       % 3行5列全0
F_ones  = ones(2, 2);        % 全1
G_step  = 1:2:10;            % [1 3 5 7 9] 步长生成
H_lin   = linspace(0, 10, 5); % [0 2.5 5 7.5 10] 等差生成

%% 4. 矩阵索引与切片 (重点！)
A = [10, 20, 30; 40, 50, 60; 70, 80, 90];
% 元素索引
val = A(2, 3);               % 取第2行第3列 -> 60
% 切片
row2 = A(2, :);              % 取整行
cols = A(:, 1:2);            % 取所有行的第1到2列

%% 5. 矩阵的修改与拼接
% A. 部分替换与删除
chg_a = A;
chg_a(2,3) = 999;            % 单点替换
chg_a(1,:) = [1, 1, 1];      % 整行替换
chg_a(:, 1) = [];            % 删除第一列 (矩阵变窄)

% B. 转置与拼接
T_a = A';                    % 转置
c_v = cat(1, A, A);          % 垂直拼接 (等同于 [A; A])
c_h = cat(2, A, A);          % 水平拼接 (等同于 [A, A])
% 另外还有类似的vertcat、horzcat

% C. 变维 (Reshape)
% 注意：MATLAB 是按列读取元素进行变维的！！！
rs_a = reshape(A, 1, 9);     % 变形成 1x9 向量

%% 6. 矩阵信息获取 
[row_count, col_count] = size(A);
max_dim = length(A);         % 矩阵的最大维度
total_elements = numel(A);   % 元素总数

fprintf('6. 矩阵信息：\n');
fprintf('矩阵 A 的维度是 %d 行 %d 列\n', row_count, col_count);
fprintf('总元素个数为: %d\n', total_elements);
fprintf('----------------------------\n\n');

%% 7. 多维数组 (立体思维)
% 创建一个 2x3x2 的数组 (两页)
mul_1(:,:,1) = [1, 2, 3; 4, 5, 6]; % 第一页
mul_1(:,:,2) = [7, 8, 9; 10, 11, 12]; % 第二页

% 或者使用 cat 法
mul_cat = cat(3, [1,1;1,1], [0,0;0,0]);

disp('多维数组演示：');
disp('显示多维数组的第一页：'); disp(mul_1(:,:,1));
disp('显示多维数组的第二页：'); disp(mul_1(:,:,2));
fprintf('演示结束。\n');

%% 8. 程序流程控制 (逻辑判断与循环)
% 这是编写有限元程序(如单元循环、刚度矩阵组装)的基础

% A. 条件分支 (if...elseif...else)
% 模拟：根据残差判断计算是否收敛
residual = 1e-5;
tolerance = 1e-6;

if residual < tolerance
 fprintf('状态：计算已收敛。\n');
elseif residual < tolerance * 10
  fprintf('状态：计算接近收敛，请关注。\n');
else
    fprintf('状态：计算不收敛，需调整步长。\n');
end

% B. 确定性循环 (for) - 最常用！
% 模拟：遍历 1 到 5 号单元并计算某种属性
fprintf('\nfor 循环演示（单元属性计算）：\n');
E_modulus = [210, 200, 190, 210, 205]; % 假设各单元弹性模量不同
sum_E = 0;
for i = 1:length(E_modulus)
    % 这里的 i 就是循环变量
    sum_E = sum_E + E_modulus(i);
    fprintf('正在处理第 %d 个单元... \n', i);
end
avg_E = sum_E / length(E_modulus);
fprintf('平均弹性模量为: %.2f GPa\n', avg_E);

% C. 条件循环 (while)
% 模拟：增量步迭代，直到达到目标载荷
current_load = 0;
target_load = 50;
step = 13;
fprintf('\nwhile 循环演示（载荷加载）：\n');
while current_load < target_load
    current_load = current_load + step;
    if current_load > target_load
        current_load = target_load; % 修正最终载荷
    end
    fprintf('当前载荷步: %.1f N\n', current_load);
end

% D. 循环控制 (break 与 continue)
fprintf('\n控制命令演示：\n');
for k = 1:10
    if k == 3
        continue; % 跳过本次循环（不打印 3）
    end
    if k == 6
        break;    % 提前终止整个循环（不打印 6 及以后）
    end
    fprintf('当前数值: %d \n', k);
end

fprintf('----------------------------\n\n');

%% 9. 向量化 vs 循环 (计算力学效率关键)
tic; % 开始计时
x = 1:1e6;
y = zeros(size(x));
for i = 1:length(x)
    y(i) = sin(x(i));
end
t1 = toc;

tic;
y = sin(x); % 向量化运算
t2 = toc;
fprintf('循环耗时: %.4f 秒, 向量化耗时: %.4f 秒\n', t1, t2);
fprintf('速度提升了 %.1f 倍！\n', t1/t2);

%% 10. 线性方程组求解 —— 计算力学的核心 (KU = F)
% 模拟一个简单的三自由度弹簧系统
% K * u = F
K = [ 2, -1,  0;
     -1,  2, -1;
      0, -1,  1]; %  stiffness matrix
F = [0; 5; 0];    % 外载荷
% 求解位移 u
% 强调：永远用 \ (左除)，不要用 inv(K)
u = K \ F; %u = inv(K)* F;
disp('10. 线性方程组求解结果 (u):');
disp(u);

%% 11. 绘图与可视化 (Visualization) —— 数据到图像的转化
% 计算力学中，好的可视化能直观反映受力分布和算法好坏
%-A. 基础 2D 绘图：单/多曲线与样式控制 ---
figure('Name', '2D 结果展示', 'Color', 'w'); % 创建窗口，背景设为白色

x = linspace(0, 10, 100);
y1 = sin(x);
y2 = 0.5 * sin(2*x);

subplot(2,1,1); % 开启子图：2行1列中的第1个
plot(x, y1, 'b-', 'LineWidth', 2); % 蓝色实线
hold on;                           % 在同一张图上继续画
plot(x, y2, 'r--', 'LineWidth', 1.5); % 红色虚线
hold off;

% 坐标轴修饰（力学论文标准格式）
title('2.1 典型结构响应曲线', 'FontSize', 12);
xlabel('时间 t (s)'); 
ylabel('位移 u (mm)');
legend('传感器 A', '传感器 B'); % 添加图例
grid on;                        % 开启网格线
set(gca, 'Box', 'on');          % 给图像加外框

%-B. 对数坐标与工程收敛曲线 ---
subplot(2,1,2);
iter = 1:15;
error = logspace(0, -6, 15); % 生成 10^0 到 10^-6 的等比数列
semilogy(iter, error, 'm-s', 'MarkerFaceColor', 'm'); % 纵坐标对数显示

title('2.2 非线性迭代收敛历程');
xlabel('迭代次数 (Iteration)'); 
ylabel('残差 (Residual)');
grid on;


%-C. 3D 云图与曲面 (模拟应力场/位移场) ---
figure('Name', '3D 场分析', 'Color', 'w');

% 生成空间网格
[X, Y] = meshgrid(-2:0.1:2, -2:0.1:2);
Z = X .* exp(-X.^2 - Y.^2); % 模拟某种物理场强度

% 1. 3D 颜色曲面图
subplot(1,2,1);
surf(X, Y, Z); 
shading interp;      % 平滑颜色过渡，去掉网格线
%colormap jet;        % 使用经典的蓝-红渐变色（力学云图常用）
colorbar;            % 显示颜色数值条
title('1.1 结构应力场 3D 演示');
xlabel('x'); ylabel('y'); zlabel('\sigma (MPa)');
view(45, 30);        % 调整观察视角

% 2. 2D 等值线云图 (Contour)
subplot(1,2,2);
contourf(X, Y, Z, 20); % 20层等值线填充
axis equal;            % 保持坐标比例一致
title('1.2 俯视等值线云图');
xlabel('x'); ylabel('y');
colorbar;

fprintf('绘图演示部分加载完成，图形已弹出。\n');
fprintf('----------------------------\n\n');

%% 13. 符号计算 (Symbolic Math) —— 理论推导的利器
% 适用于推导形函数、雅可比矩阵、求导与积分等

% A. 定义符号变量
% real 关键字极其重要，能避免推导中出现复杂的复数共轭项
syms x L E A real  
syms xi real

% B. 符号表达式与简化 (simplify) —— 推导必备
% 模拟一个未简化的力学表达式（例如两个多项式相乘后展开）
expr_raw = (x - L)*(x + L) + L^2; 
fprintf('未简化表达式: %s\n', char(expr_raw));

% 使用 simplify 进行代数化简
expr_simple = simplify(expr_raw);
fprintf('简化后表达式: %s (即 x^2)\n', char(expr_simple));

% 例：简化三角函数（常用于坐标转换矩阵 T）
syms theta real
T_complex = cos(theta)^2 + sin(theta)^2;
fprintf('三角恒等式简化结果: %d\n', simplify(T_complex));

% C. 符号微积分 (力学推导核心)
% 模拟推导一个受均布载荷 q 的悬臂梁挠度导数
syms q
v = (q * x^2) / (24 * E * A) * (6*L^2 - 4*L*x + x^2);
dv_dx = diff(v, x);
dv_dx_simple = simplify(dv_dx); % 对导数进行简化，方便观察物理意义
fprintf('挠度曲线的一阶导数(简化后):\n'); disp(dv_dx_simple);

% D. 矩阵符号运算：推导形函数矩阵
% 模拟 1D 线性单元形函数 N1, N2
N = [(1-xi)/2, (1+xi)/2];
% 计算 B 矩阵 (B = dN/dxi)
B = diff(N, xi);
fprintf('1D 单元 B 矩阵推导结果：\n'); disp(B);

% E. 符号替代与数值转换 (subs & double)
% 将符号结果转化为数值，以便进行后续的数值计算
f_val = subs(v, {L, q, E, A, x}, {2.0, 1000, 210e9, 0.01, 1.0});
final_num = double(f_val);
fprintf('特定工况下的数值解: %.4e\n', final_num);

%% 14. 函数 (Function) 与模块化编程
% 提示：在有限元编程中，我们会把"计算单元刚度矩阵"等重复操作写成函数

% A. 匿名函数 (Anonymous Function)
% 适用于简单的数学表达式，定义在脚本内部
% 模拟：计算材料的截面惯性矩 I = (b*h^3)/12
calc_I = @(b, h) (b * h^3) / 12;
my_I = calc_I(0.1, 0.2);
fprintf('匿名函数计算结果 (I): %.6f m^4\n', my_I);

% B. 调用独立的function
% 模拟：计算两节点杆单元的 2x2 局部刚度矩阵
E_test = 210e9; A_test = 0.01; L_test = 2.0;
k_local = calc_stiffness_bar(E_test, A_test, L_test);

disp('局部函数生成的单元刚度矩阵 [k]:');
disp(k_local);

% C. 关于独立 M 文件函数
%   1. 文件名必须与函数名一致 (例如: MySolver.m 里面必须是 function MySolver)
%   2. 函数拥有独立的工作区，脚本里的变量除非传入，否则函数无法访问
%   3. 编写大型有限元程序时，建议将"组装"、"求解"、"后处理"分别写在不同的 M 文件中

fprintf('----------------------------\n\n');

%% --- 脚本结束标志 ---
disp('所有课堂演示部分已完成。');

%% ------------------------------------------------------------------------
% 以下是局部函数区域 (必须放在脚本的最末尾)，实际使用的时候一般另存为m文件
% ！！演示一下断点调试
% -------------------------------------------------------------------------
function k = calc_stiffness_bar(E, A, L)
% calc_stiffness_bar: 计算杆单元的线性刚度矩阵
% 输入: E-弹性模量, A-横截面积, L-单元长度
% 输出: 2x2 刚度矩阵

coeff = (E * A) / L;
k = coeff * [1, -1; -1, 1];

% 函数内部可以使用 simplify 处理符号输入
if isa(E, 'sym') % isa 的意思是 "is a...?"
  k = simplify(k);
end
end