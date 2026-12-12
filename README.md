# k-time-interval

K0048 · 时间区间 · **实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

Unix 毫秒半开区间求交、平移与差集。支持公历 1–9999 年及下一年起点作为排他上界。反向、越界与空交集分别报告，错误保留目标。未处理时区日历或亚毫秒精度。

## 使用与验证

在消费项目运行 `k add kense-labs/k-time-interval` 和 `k lock`，然后在源码中使用 `import time_interval;`。

[实现](time_interval.k) · [端到端示例](tests/e2e.k) · [验证记录与反例](verification/README.md)

~~~sh
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
~~~

两个区间的四个端点分别枚举 -2 至 1 毫秒，按逐毫秒共同成员反推交集，核对相邻、空、反向和输出保留。端到端另测闰日、跨年平移、极端偏移和差集。

[设计](DESIGN.md)、[接口草案](API.md)和[验收规划](ACCEPTANCE.md)保留立项时的约定。已验证边界以当前证据为准。
