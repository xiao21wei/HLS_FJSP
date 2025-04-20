@echo off
REM 清空或创建 results.csv 文件
echo fileName,before,after,time > results.csv

REM 遍历 test_dataset 文件夹中的文件
for %%f in (test_dataset\*) do (
    REM 运行 production_scheduling.exe，并将文件名作为参数传递，输出追加到 results.csv
    echo "production_scheduling.exe %%f  >> results.csv"
    production_scheduling.exe %%f >> results.csv
)

REM 提示完成
echo finished
pause