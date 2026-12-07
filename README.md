# pi-testing-tools-web-index

Pi Test Tools（测试用例智能生产平台）官网首页。基于 [Astro](https://astro.build)（MIT 协议）纯静态构建：单页面、零客户端框架、无运行时 JS（仅主题切换与滚动入场两段小脚本），输出为一个 HTML 文件 + 静态资源。

截图素材取自主项目 `pi-testing-tools/public/help/`（真实界面截图）。

## 命令

```bash
npm install
npm run dev       # 开发：http://localhost:4321
npm run build     # 构建到 dist/（可直接托管为静态站点）
npm run preview   # 本地预览构建产物
```

## 结构

```
src/pages/index.astro   # 唯一页面：设计令牌、样式、内容全部在此文件
public/                 # logo、favicon 与 shots/ 界面截图
astro.config.mjs        # 静态输出配置
```

## 约定

- 内容与主项目能力保持一致，更新功能时同步修改 `index.astro` 中的 `PIPELINE / IDEAS / PILLARS / FAQS` 数组即可。
- 配色与版式参照 ccswitch.io：暖米色纸感背景、赤陶橙主色、eyebrow 小标签 + 大标题、三列软卡片；深浅双主题（`html[data-theme]`）。
