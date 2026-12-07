# Pi Test Tools 官网首页

![Astro](https://img.shields.io/badge/Astro-5.x-BC52EE?logo=astro&logoColor=white)
![Node.js](https://img.shields.io/badge/Node.js-%E2%89%A5%2022.19-5FA04E?logo=nodedotjs&logoColor=white)
![输出](https://img.shields.io/badge/%E8%BE%93%E5%87%BA-%E7%BA%AF%E9%9D%99%E6%80%81%20HTML-D45D35)
![客户端](https://img.shields.io/badge/%E5%AE%A2%E6%88%B7%E7%AB%AF-%E9%9B%B6%E6%A1%86%E6%9E%B6-2F74C0)
![主题](https://img.shields.io/badge/%E4%B8%BB%E9%A2%98-%E6%B7%B1%E6%B5%85%E5%8F%8C%E4%B8%BB%E9%A2%98-1F2937)

Pi Test Tools（测试用例智能生产平台）官网首页。基于 [Astro](https://astro.build)（MIT 协议）纯静态构建：单页面、零客户端框架、无运行时 JS（仅主题切换与滚动入场两段小脚本），输出为一个 HTML 文件 + 静态资源。

截图素材取自主项目 `pi-testing-tools/public/help/`（真实界面截图）。

## 界面预览

![首页首屏：Hero 与测试资产概览](docs/preview-hero.png)

## 命令

```bash
./start.sh        # 一键启动（Linux 部署）：装依赖 → 构建 → 0.0.0.0:4321 提供服务
npm install
npm run dev       # 开发：http://localhost:4321
npm run build     # 构建到 dist/（可直接托管为静态站点）
npm run preview   # 本地预览构建产物
```

`start.sh` 支持环境变量与参数：`PORT=8080 ./start.sh` 自定义端口、`HOST=127.0.0.1` 仅本机访问、`SKIP_BUILD=1` 跳过构建、`--dev` 开发模式、`--help` 查看全部用法。

## 结构

```
src/pages/index.astro   # 主页面：设计令牌、样式、内容全部在此文件
src/pages/changelog.md  # 更新日志页
public/                 # logo、favicon 与 shots/ 界面截图
docs/                   # README 用预览截图
start.sh                # Linux 一键启动脚本
astro.config.mjs        # 静态输出配置
```

## 约定

- 内容与主项目能力保持一致，更新功能时同步修改 `index.astro` 中的 `PIPELINE / IDEAS / SHOTS / KB_SHOTS` 数组即可。
- 配色与版式参照 ccswitch.io：暖米色纸感背景、赤陶橙主色、eyebrow 小标签 + 大标题、三列软卡片；深浅双主题（`html[data-theme]`）。
