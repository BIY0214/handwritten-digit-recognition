# 手写数字识别：源码与复现说明

本目录保留18种基础分类方法、预处理、HOG/PCA、实验程序、测试及完整交互系统源码。分类器核心、SMO、反向传播、Adam与树分裂均自行实现，未调用现成分类器或训练框架。

**公开候选不含训练模型、课程数据及其衍生图片，也不含图像缓存。** 保留的实验记录以标准MNIST汇总指标、验证配置、样本索引及配对错误统计为主。全部27个原模型和完整研究材料仍保留在私有项目中，没有因本次筛选而删除或改写。

## 环境与测试

原实验环境为Windows、Python 3.13.5、NumPy 2.1.3。进入本目录后：

```sh
python -m pip install -r requirements.txt
python -m pytest -q -p no:cacheprovider tests/test_core.py
```

核心测试不依赖数据集。`tests/test_app.py`和`verify.py`针对完整研究安装，不是公开候选克隆后即可执行的全套检查。

## 标准MNIST入口

在仓库根目录运行：

```sh
python scripts/prepare_resources.py --mnist
```

程序从CVDF获取数据，核验原始文件SHA-256，并按保存索引恢复规范化缓存，不会训练模型。课程缓存仍缺失属于预期情况，`--check`检查的是完整演示的全部资源。

需要自行重现现有60000张MLP实验时，再进入本目录执行：

```sh
python mnist_full_scale.py
```

它读取已有验证记录确定原参数，使用既有算法训练，并写出模型、预测与汇总文件。训练需要计算时间，且会覆盖同名生成文件。本次作品集整理没有运行训练，也没有修改原实验记录。

`mnist_extension.py`的完整受控实验随后会进入课程数据迁移研究，因此不将其描述为完全不依赖课程资料的一键入口。课程主实验、相似分析和分组程序保留实现供阅读；实际复现需要另行获得授权资源。

## 交互系统范围

`app.py`、`web/`及算法说明文件完整保留。原界面默认读取课程实验记录，完整识别流程也需要保存模型和图像缓存。公开候选没有这些资源，**直接运行Flask服务不等于完整演示可用**。README截图来自实际的完整本地安装，只展示MNIST统计，不包含数字样本图像。

获授权的完整安装可用`python app.py --port 8765`启动。原先修复的`启动演示.cmd`保持原状；它不负责获取缺少的数据或权重。

## 程序导航

| 文件 | 用途 |
|---|---|
| `algorithms.py` | 18种分类方法、梯度及优化 |
| `features.py`、`data.py` | 规范化、HOG、PCA、读取及划分 |
| `experiments.py` | 选参、主比较、消融、扰动、增强和学习曲线 |
| `mnist_extension.py`、`mnist_full_scale.py` | IDX解析、标准MNIST、迁移及规模研究 |
| `similarity_audit.py`、`grouped_experiment.py` | 几何相似分析与分组评估 |
| `app.py`、`web/` | 推理API与交互前端 |
| `catalog.py`、`report_content.py` | 名称、公式与网页算法解释 |
| `tests/`、`verify.py` | 数学、接口与完整研究材料验证 |
| `make_figures.py`、`research_assets.py`、`academic_figures.py` | 原绘图实现；含课程依赖，不能在筛选版中无条件整套运行 |
| `results/`、`figures/` | 经筛选的MNIST汇总、索引、图表及纯教学示意图 |

资源与插图来源见[第三方说明](../THIRD_PARTY_NOTICES.md)。未将课程资料或第三方数据重新声明为本项目拥有版权，未自行选择开放源代码许可证。
