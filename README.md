# PDF文件比较工具 Skill

## 简介

PDF文件比较工具是一个用于比较两个PDF文件内容差异的工具，支持Node.js和Python两种实现方式。它能够解析PDF文件，提取文本内容，逐行比较差异，并以彩色输出显示结果。

## 目录结构

```
pdf-compare-skill/
├── SKILL.md            # Skill详细说明
├── README.md            # 本文件
├── references/          # 参考文档
│   └── format-requirements.md  # 格式要求和内容标准
├── scripts/             # 自动化脚本
│   ├── install-nodejs.bat  # Node.js版本安装脚本
│   └── install-python.bat  # Python版本安装脚本
└── assets/              # 模板文件
    ├── index.js.template     # Node.js版本代码模板
    └── compare_pdfs.py.template  # Python版本代码模板
```

## 安装使用

### Node.js版本
1. 复制 `assets/index.js.template` 到项目目录，重命名为 `index.js`
2. 运行 `scripts/install-nodejs.bat` 安装依赖
3. 使用命令：`node index.js <file1.pdf> <file2.pdf>`

### Python版本
1. 复制 `assets/compare_pdfs.py.template` 到项目目录，重命名为 `compare_pdfs.py`
2. 运行 `scripts/install-python.bat` 安装依赖
3. 使用命令：`python compare_pdfs.py <file1.pdf> <file2.pdf>`

## 功能特性

- 支持PDF文件解析和文本提取
- 逐行比较两个PDF文件的差异
- 以彩色输出显示差异结果
- 支持命令行界面操作
- 优雅处理编码问题
- 提供详细的错误信息

## 输出格式

- 青色：行号
- 红色：第一个文件的内容
- 绿色：第二个文件的内容
- 黄色：差异统计信息
- 蓝色：状态信息

## 示例

```bash
# 比较两个PDF文件
node index.js document1.pdf document2.pdf

# 或使用Python版本
python compare_pdfs.py document1.pdf document2.pdf
```

输出示例：

```
Comparing document1.pdf and document2.pdf...
Found 3 differences between document1.pdf and document2.pdf:

Line 5:
  document1.pdf: Version 1.0
  document2.pdf: Version 2.0

Line 12:
  document1.pdf: Old feature
  document2.pdf: New feature
```

## 限制

- 仅比较文本内容，不比较格式和图像
- 可能无法完美处理复杂的PDF布局
- 大型PDF文件可能需要较长的处理时间
