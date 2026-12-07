// @ts-check
import { defineConfig } from "astro/config";

// 官网首页：纯静态输出，无任何客户端框架与运行时 JS（仅一段主题切换内联脚本）。
export default defineConfig({
  output: "static",
  compressHTML: true,
});
