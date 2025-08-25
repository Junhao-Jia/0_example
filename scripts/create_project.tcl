# 创建工程并添加源文件
create_project -force my_project ./vivado/my_project -part xc7z020clg400-1
set_property target_language Verilog [current_project]

# 添加HDL文件
add_files -norecurse ./src/hdl/top.v
# add_files -norecurse ./src/hdl/image_reader.v

# 添加约束文件
add_files -fileset constrs_1 -norecurse ./src/constraints/pins.xdc

# 添加IP核（如使用）
# add_files -norecurse ./src/ip/clk_wiz_0.xci

# 设置顶层模块
set_property top top [current_fileset]