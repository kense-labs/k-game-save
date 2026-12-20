# k-game-save

K1536 · 存档迁移 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

纯 K 存档版本前向迁移器(v1->v2->v3)，校验源存档校验和并严格禁止降级或未知未来版本号迁移。

## 架构与安装

根门面 [`game_save.k`](game_save.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import game_save;`：

```sh
k add kense-labs/k-game-save --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](game_save.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：源版本(0..5)、目标版本(3)与校验和匹配共 20 组存档迁移验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
