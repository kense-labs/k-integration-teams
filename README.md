# k-integration-teams

K0590 · 团队通知接口 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

Microsoft Teams 团队卡片通知接口：强制 HTTPS Webhook、28KB 卡片上限、关联 ID 去重与 429 节流退避。

## 架构与安装

根门面 [`integration_teams.k`](integration_teams.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import integration_teams;`：

```sh
k add kense-labs/k-integration-teams --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](integration_teams.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：Webhook URL、卡片字节数 0..28673、重复关联 ID 与 429 限流组合。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
