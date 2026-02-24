# OpenHiSim 使用指南

## 安装说明

### 环境要求
- Python 3.6+
- pip 包管理器

### 安装步骤
```bash
# 克隆项目
git clone <your-repo-url> openhisim
cd openhisim

# 安装HiSim工具
cd hisim
python3 -m pip install . --user
```

## 基本使用

### 1. 启动仿真服务器
```bash
python3 -m hisim.simulation.sglang.launch_server \
  --model-path "Qwen/Qwen3-32B-FP8" \
  --sim-config-path test/assets/mock/config.json \
  --skip-server-warmup
```

### 2. 运行基准测试
```bash
# 使用随机数据集
python3 -m hisim.simulation.bench_serving \
  --warmup-requests 0 \
  --model "Qwen/Qwen3-32B-FP8" \
  --bench-mode simulation \
  --dataset-name random \
  --request-rate 4 \
  --random-input-len 1024 \
  --random-output-len 1024 \
  --num-prompts 50
```

### 3. 使用真实数据集
```bash
# 准备数据集文件 (JSONL格式)
python3 -m hisim.simulation.bench_serving \
  --warmup-requests 0 \
  --bench-mode simulation \
  --model "Qwen/Qwen3-32B-FP8" \
  --backend sglang \
  --dataset-name hisim-collection \
  --dataset-path your_dataset.jsonl
```

## 配置文件说明

配置文件采用JSON格式，主要包含三个部分：

### 平台配置 (platform)
```json
{
  "platform": {
    "accelerator": { "name": "H20" },
    "disk_read_bandwidth_gb": 4,
    "disk_write_bandwidth_gb": 4,
    "memory_read_bandwidth_gb": 64,
    "memory_write_bandwidth_gb": 64
  }
}
```

### 预测器配置 (predictor)
```json
{
  "predictor": {
    "name": "aiconfigurator",
    "database_path": "path/to/data",
    "device_name": "h20_sxm"
  }
}
```

### 调度器配置 (scheduler)
```json
{
  "scheduler": {
    "tp_size": 1,
    "ep_size": 1,
    "data_type": "FP16",
    "backend_name": "sglang",
    "backend_version": "0.5.6.post2"
  }
}
```

## 支持的模型和硬件

### 支持的模型
- Qwen3系列 (8B, 32B)
- LLaMA系列
- 其他SGLang支持的模型

### 支持的硬件
- NVIDIA H20
- NVIDIA A100
- NVIDIA H100
- 其他CUDA兼容设备

## 性能指标

仿真会输出以下关键性能指标：
- **TTFT** (Time to First Token): 首个token生成时间
- **TPOT** (Time Per Output Token): 每个输出token的时间
- **ITL** (Inter-Token Latency): token间延迟
- **吞吐量**: 请求和token处理速率
- **并发数**: 同时处理的请求数量

## 故障排除

### 常见问题

1. **导入错误**
   ```bash
   # 确保使用Python 3
   python3 -c "import hisim; print('OK')"
   ```

2. **依赖缺失**
   ```bash
   python3 -m pip install transformers numpy scikit-learn xgboost --user
   ```

3. **权限问题**
   ```bash
   # 使用用户安装模式
   python3 -m pip install . --user
   ```

## 开发和贡献

欢迎提交Issue和Pull Request来改进项目。

## 许可证

本项目采用Apache License 2.0许可证。