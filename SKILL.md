# PDF文件比较工具 Skill

## 1. 职责
- 提供PDF文件比较功能，支持Node.js和Python两种实现
- 解析PDF文件并提取文本内容
- 逐行比较两个PDF文件的差异
- 以彩色输出显示差异结果
- 支持命令行界面操作

## 2. 触发场景
- 用户需要比较两个PDF文件的内容差异
- 用户需要查看两个版本的PDF文档之间的具体变化
- 质量保证过程中需要验证PDF文件的一致性
- 文档审核过程中需要标记变更内容

## 3. 执行步骤

### 3.1 准备阶段
1. 检查输入的PDF文件是否存在
2. 安装必要的依赖库（Node.js或Python版本）

### 3.2 执行阶段
1. 解析第一个PDF文件并提取文本内容
2. 解析第二个PDF文件并提取文本内容
3. 逐行比较两个文件的文本内容
4. 识别并记录差异

### 3.3 输出阶段
1. 显示比较过程状态
2. 统计并显示差异数量
3. 逐行显示差异内容，使用彩色编码：
   - 青色：行号
   - 红色：第一个文件的内容
   - 绿色：第二个文件的内容
4. 如果没有差异，显示相应提示

## 4. 输出标准

### 4.1 成功输出
- 显示比较状态信息
- 显示差异统计信息
- 按行显示详细差异
- 使用彩色编码增强可读性
- 格式清晰，易于理解

### 4.2 错误处理
- 当PDF文件不存在时，显示错误信息
- 当PDF文件解析失败时，显示错误信息
- 当出现编码问题时，优雅处理并继续执行

### 4.3 输出示例
```
Comparing file1.pdf and file2.pdf...
Found 5 differences between file1.pdf and file2.pdf:

Line 10:
  file1.pdf: This is line 10 in the first file
  file2.pdf: This is line 10 in the second file

Line 25:
  file1.pdf: Old content
  file2.pdf: New content
```

## 5. 实现版本
- Node.js版本：使用pdf-parse、commander和chalk库
- Python版本：使用PyPDF2和termcolor库

## 6. 使用方法

### Node.js版本
```bash
node index.js <file1.pdf> <file2.pdf>
```

### Python版本
```bash
python compare_pdfs.py <file1.pdf> <file2.pdf>
```

## 7. 限制
- 仅比较文本内容，不比较格式和图像
- 可能无法完美处理复杂的PDF布局
- 大型PDF文件可能需要较长的处理时间
