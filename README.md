# Homebrew Tap for Prism

Official Homebrew Tap for [Prism](https://prismlink.cc/) — a native macOS browser router with URL rules, confirmed source-app routing, and Link Preview.

## Install

```bash
brew install --cask --no-quarantine halewwang/tap/prism
```

> **Note on Homebrew 7+ third-party taps**: If Homebrew asks to trust the tap before loading the cask, run `brew trust halewwang/tap` once and repeat the install command.
>
> **Note on ad hoc signing**: Prism Public Test is currently ad hoc signed and not yet Apple notarized. Passing `--no-quarantine` bypasses the first-open Gatekeeper prompt. If you installed without `--no-quarantine`, you can either approve Prism in **System Settings → Privacy & Security → Open Anyway**, or run:
>
> ```bash
> xattr -dr com.apple.quarantine /Applications/Prism.app
> ```

## Upgrade

```bash
brew upgrade --cask --no-quarantine halewwang/tap/prism
```

## Uninstall

```bash
brew uninstall --cask prism
# Optional: also remove local rules, history, preferences, and license state
brew uninstall --cask --zap prism
```

---

## 简体中文安装说明

```bash
brew install --cask --no-quarantine halewwang/tap/prism
```

当前公开测试版使用 ad hoc 签名（尚未完成 Apple 公证），安装时带上 `--no-quarantine` 可直接跳过首次打开的 Gatekeeper 拦截弹窗。更新请运行：

```bash
brew upgrade --cask --no-quarantine halewwang/tap/prism
```

更多说明与条款见 [prismlink.cc](https://prismlink.cc/)。
