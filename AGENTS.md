# xjibaobao 发布规则

- 公开页面：https://li2686.github.io/xjibaobao/
- 公共仓库：https://github.com/li2686/xjibaobao
- 当前分支：`main`
- GitHub Pages 从 `main` 分支根目录自动发布。

完成任何面向用户的页面改动后：

1. 在本地验证页面能正常加载，手机尺寸下画布和菜单可用。
2. 运行 `.\发布更新.ps1 "简短说明这次改动"`。
3. 确认推送成功，并检查 https://li2686.github.io/xjibaobao/ 已更新。

不要提交 `photos/` 下的访客个人照片；该目录除占位说明和 `manifest.json` 外已在 `.gitignore` 中忽略。
