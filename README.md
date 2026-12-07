# Pi Test Tools 官网首页

![Astro](https://img.shields.io/badge/Astro-5.x-BC52EE?logo=astro&logoColor=white)
![Node.js](https://img.shields.io/badge/Node.js-%E2%89%A5%2022.19-5FA04E?logo=nodedotjs&logoColor=white)
![输出](https://img.shields.io/badge/%E8%BE%93%E5%87%BA-%E7%BA%AF%E9%9D%99%E6%80%81%20HTML-D45D35)
![客户端](https://img.shields.io/badge/%E5%AE%A2%E6%88%B7%E7%AB%AF-%E9%9B%B6%E6%A1%86%E6%9E%B6-2F74C0)
![主题](https://img.shields.io/badge/%E4%B8%BB%E9%A2%98-%E6%B7%B1%E6%B5%85%E5%8F%8C%E4%B8%BB%E9%A2%98-1F2937)

Pi Test Tools（测试用例智能生产平台）官网首页。基于 [Astro](https://astro.build)（MIT 协议）纯静态构建：单页面、零客户端框架、无运行时 JS（仅主题切换与滚动入场两段小脚本），输出为一个 HTML 文件 + 静态资源。

截图素材取自主项目 `pi-testing-tools/public/help/`（真实界面截图）。

## 界面预览

### 首页

![首页首屏：Hero 与测试资产概览](docs/preview-hero.png)

### 生成用例

<p align="center">
  <img src="public/shots/gen-welcome.png" width="72%" alt="生成入口"><br>
  <img src="public/shots/gen-stages.jpg" width="49%" alt="阶段推进">
  <img src="public/shots/gen-clarify.jpg" width="49%" alt="需求澄清">
</p>

### 知识库

<p align="center">
  <img src="public/shots/kb-overview.jpg" width="49%" alt="知识库概览">
  <img src="public/shots/kb-wiki.jpg" width="49%" alt="Wiki 词条">
  <br>
  <img src="public/shots/kb-images.jpg" width="49%" alt="图片与描述">
  <img src="public/shots/kb-graph.jpg" width="49%" alt="知识图谱">
  <br>
  <img src="public/shots/kb-chat.jpg" width="72%" alt="AI 对话">
</p>

## 命令

```bash
npm install
npm run dev       # 开发：http://localhost:4321
npm run build     # 构建到 dist/（可直接托管为静态站点）
npm run preview   # 本地预览构建产物
```

## 结构

```
src/pages/index.astro   # 主页面：设计令牌、样式、内容全部在此文件
src/pages/changelog.md  # 更新日志页
public/                 # logo、favicon 与 shots/ 界面截图
docs/                   # README 用预览截图
astro.config.mjs        # 静态输出配置
```

## 约定

- 内容与主项目能力保持一致，更新功能时同步修改 `index.astro` 中的 `PIPELINE / IDEAS / SHOTS / KB_SHOTS` 数组即可。
- 配色与版式参照 ccswitch.io：暖米色纸感背景、赤陶橙主色、eyebrow 小标签 + 大标题、三列软卡片；深浅双主题（`html[data-theme]`）。
