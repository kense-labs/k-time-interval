# k-time-interval

K0048 · 时间区间 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

Unix 毫秒半开区间求交、平移与差集。支持公历 1–9999 年及下一年起点作为排他上界。反向、越界与空交集分别报告，错误保留目标。未处理时区日历或亚毫秒精度。

## 架构与安装

公开接口与实现位于 [`time_interval.k`](time_interval.k)。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import time_interval;`：

```sh
k add kense-labs/k-time-interval --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](time_interval.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：两个区间的四个端点分别枚举 -2 至 1 毫秒，按逐毫秒共同成员反推交集，核对相邻、空、反向和输出保留。端到端另测闰日、跨年平移、极端偏移和差集。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
