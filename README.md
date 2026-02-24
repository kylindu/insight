# OpenHiSim - LLM推理性能仿真工具

## 项目简介

OpenHiSim是基于阿里巴巴[tair-kvcache](https://github.com/alibaba/tair-kvcache)项目中的HiSim仿真工具构建的开源项目，专门用于模拟和分析大语言模型（LLM）推理引擎的性能特征。

## 核心功能

- **性能仿真**: 模拟SGLang等推理引擎的性能特征
- **数据集支持**: 支持多种数据集格式和真实请求回放
- **Hook机制**: 提供灵活的钩子机制用于插入仿真逻辑
- **时间预测**: AI驱动的时间预测器，支持高精度性能预测

## 快速开始

### 环境准备
```bash
# 安装依赖
cd hisim
python3 -m pip install . --user
```

### 基本使用
```bash
# 查看帮助信息
python3 -m hisim.simulation.sglang.launch_server --help

# 运行仿真测试
python3 -m hisim.simulation.bench_serving --help
```

## 项目结构

```
openhisim/
├── hisim/                  # 核心仿真工具
│   ├── src/hisim/         # 源代码
│   │   ├── dataset/       # 数据集处理
│   │   ├── hook/          # 钩子机制
│   │   ├── simulation/    # 仿真核心
│   │   ├── spec/          # 规范定义
│   │   ├── time_predictor/ # 时间预测器
│   │   └── utils/         # 工具函数
│   ├── benchmark/         # 基准测试
│   ├── docs/             # 文档
│   └── test/             # 测试用例
└── README.md             # 项目说明
```

## 支持矩阵

- **推理引擎**: SGLang v0.5.6.post2
- **模型支持**: Qwen3系列、LLaMA系列等主流LLM
- **硬件平台**: H20、A100、H100等GPU
- **Python版本**: 3.6+

## 许可证

本项目基于Apache License 2.0许可证发布，原始HiSim工具来自阿里巴巴的tair-kvcache项目。

## 致谢

感谢阿里巴巴团队开发的HiSim仿真工具，为LLM推理性能分析提供了强大的技术支持。