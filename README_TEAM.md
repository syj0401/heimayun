# 「黑马云音乐」HarmonyOS（ArkTS）5 人团队协作与 Git 开发指南

> 本仓库为 **5 人分组开发可编译骨架**（HarmonyOS Stage 模型 + ArkTS 状态管理 V2 + DevEco Studio 26.0.0）。  
> 工程配置、权限声明、Navigation 路由表、公共数据模型、全局 `PlayerStore`、音视频/图片测试素材已预先搭好，**拉取后可直接编译运行**。5 位成员按文件隔离开发，几乎不会产生代码冲突。

---

## 一、安装与配置 Git（全部 5 名成员必做）

### 1. 安装 Git
- **Windows**：前往 [git-scm.com](https://git-scm.com/downloads) 下载安装包，一路默认点击 Next 安装即可（推荐勾选 *Git Bash Here*）。
- **macOS**：终端执行 `git --version`，按弹窗提示安装 Xcode Command Line Tools，或使用 `brew install git`。
- **验证安装**：打开终端（PowerShell / Git Bash / DevEco Studio 底部 Terminal）输入：
  ```bash
  git --version
  ```
  看到类似 `git version 2.xx.x` 即安装成功。

### 2. 配置个人身份（决定答辩时的 Git 提交记录归属！）
> **非常重要**：`user.email` 必须填写你在 Gitee / GitHub / GitCode 账号里绑定的邮箱，否则平台统计不到你的贡献记录与提交头像！

```bash
git config --global user.name "你的姓名或学号"
git config --global user.email "你绑定平台的邮箱@example.com"

# 防止 Windows/macOS 换行符差异引发无意义冲突
git config --global core.autocrlf input
# 解决终端中文文件名显示八进制转义乱码
git config --global core.quotepath false

# 检查是否配置生效
git config --list
```

---

## 二、托管平台选择与连接仓库

不确定全员网络环境时，**优先推荐 Gitee（码云）**：国内校园网/宿舍网直连不卡顿、免代理，支持免费私有仓库与 Pull Request。若全员网络顺畅，也可用 GitHub 或 GitCode，命令完全一致。

### 连接方式二选一

#### 方式 A：HTTPS 连接（最省事，推荐新手）
- 克隆仓库时复制以 `https://` 开头的地址。
- 首次 `git push` 时会弹出登录框：
  - **Gitee / GitCode**：输入平台账号与密码（或私人令牌）。
  - **GitHub**：密码栏不能填登录密码，需在 *GitHub Settings → Developer settings → Personal access tokens* 生成一个勾选 `repo` 权限的 Token 粘贴进去。

#### 方式 B：SSH 密钥连接（配置一次，以后免密推送）
```bash
# 1. 生成密钥（一路回车即可）
ssh-keygen -t ed25519 -C "你的邮箱@example.com"

# 2. 查看公钥内容并完整复制
cat ~/.ssh/id_ed25519.pub
```
- 打开平台个人设置 → **SSH 公钥**（Gitee: 设置→安全设置→SSH公钥；GitHub: Settings→SSH and GPG keys），粘贴公钥保存。
- 测试连通性：
  ```bash
  # Gitee 测试
  ssh -T git@gitee.com
  # GitHub 测试
  ssh -T git@github.com
  ```
  看到 `Hi xxx! You've successfully authenticated` 即连接成功。

---

## 三、组长首次上传骨架（仅组长操作一次）

1. 在 Gitee / GitHub / GitCode 新建一个空仓库（例如 `HeimaCloudMusic`）。  
   **注意**：建仓时**不要勾选**「初始化 README / 添加 .gitignore / 添加开源协议」，保持仓库完全为空。
2. 在本地项目根目录 `D:\daimaku\hongmeng\MyApplication2` 打开终端执行：
   ```bash
   git init
   git branch -M main
   git add .
   git commit -m "chore: 初始化黑马云音乐 5 人分工可编译骨架"

   # 替换为你的实际仓库地址（HTTPS 或 SSH 均可）
   git remote add origin <你的仓库地址>
   git push -u origin main

   # 创建团队集成分支 dev 并推送（日常功能统一合入 dev，答辩前再由 dev 合入 main）
   git checkout -b dev
   git push -u origin dev
   ```
3. 在仓库网页端 → **管理 → 仓库成员管理**，把另外 4 名组员邀请进仓库并赋予 **开发者** 权限。

---

## 四、组员拉取代码与启动项目（其余 4 人操作）

```bash
# 1. 克隆仓库到本地（路径尽量不要包含中文或空格）
git clone <你的仓库地址>
cd HeimaCloudMusic

# 2. 切换到 dev 分支并拉取最新
git checkout dev
git pull origin dev

# 3. 从 dev 切出自己专属的功能分支（分支名见下方分工表）
git checkout -b feat/member-b-player-engine
```

4. 用 **DevEco Studio 26.0.0** 打开项目目录，点击右上角 **Sync Now**（或在终端执行 `ohpm install` 和 `cd entry && ohpm install` 安装三方依赖）。
5. 尝试编译或运行到模拟器/真机，能看到启动页与 4 个占位 Tab 即环境就绪！

---

## 五、5 人零冲突分工表（按文件严格隔离）

### 公共锁定底座（已搭好，禁止随意改动；若必须修改接口，由组长在 `dev` 统一修改后通知全员 `git pull`）
- 工程与权限配置：`build-profile.json5`、`oh-package.json5`、`entry/src/main/module.json5`、`entry/src/main/resources/base/profile/route_map.json`
- 公共素材：`entry/src/main/resources/rawfile/`（3 首本地测试音频与 `.lrc` 歌词）及 `entry/src/main/resources/base/media/`（封面、横幅、黑胶纹理）
- 入口与公共契约：`EntryAbility.ets`、`Index.ets`、`MainShellPage.ets`、`AppConstants.ets`、`MusicModels.ets`、`PlayerStore.ets`、`WindowInsetsStore.ets`、`IMusicRepository.ets`、`RepositoryFactory.ets`、`ContextHolder.ets`、`MediaResourceHelper.ets`、`TimeFormatter.ets`、`LatestRequestGate.ets`、`CoverImage.ets`

### 5 位成员专属负责模块

| 成员 | 推荐分支名 | 独占负责文件 | 核心开发任务 |
| :--- | :--- | :--- | :--- |
| **成员 A（组长）** | `feat/member-a-recommend` | `pages/SplashPage.ets`<br>`pages/RecommendPage.ets`<br>`repository/MockMusicRepository.ets` | 启动页 3 秒倒计时视觉、首页推荐（搜索入口、Swiper 轮播、金刚区、每日推荐、3 列歌单网格）、本地 Mock 曲库与 `rawfile` 歌词读取；同时负责 PR 审核与合并。 |
| **成员 B** | `feat/member-b-player-engine` | `services/AudioPlayerService.ets`<br>`services/AVSessionService.ets`<br>`services/BackgroundTaskService.ets` | `media.AVPlayer` 完整状态机（播/停/切歌/Seek/循环随机/防连点重入）、`rawFd` 句柄管理、`audioInterrupt` 焦点打断、`AVSession` 锁屏播控联动、`AUDIO_PLAYBACK` 长时任务保活。 |
| **成员 C** | `feat/member-c-player-ui` | `pages/PlayerPage.ets`<br>`components/VinylRecordView.ets`<br>`components/LyricView.ets`<br>`common/utils/LrcParser.ets` | LRC 歌词解析与二分查找、黑胶旋转（暂停保持角度不回弹）与唱针动画、逐行同步滚动歌词（支持拖动预览回弹）、全屏播放页与进度条防抖拖动。 |
| **成员 D** | `feat/member-d-discover-search` | `pages/DiscoverPage.ets`<br>`pages/PlaylistsTabPage.ets`<br>`pages/PlaylistDetailPage.ets`<br>`pages/SearchPage.ets`<br>`repository/OnlineMusicRepository.ets`<br>`common/utils/HttpClient.ets` | 发现页分类榜单、歌单广场与沉浸式模糊歌单详情页、搜索页（防抖 + `LatestRequestGate` 乱序保护）、基于 `@ohos/axios` 的在线公开 API 接入。 |
| **成员 E** | `feat/member-e-mine-queue` | `components/MiniPlayerBar.ets`<br>`components/PlayQueueSheet.ets`<br>`pages/MinePage.ets`<br>`services/PreferenceService.ets`<br>`common/utils/FavoriteHelper.ets` | 底部悬浮迷你播放条（旋转封面 + 环形进度）、`bindSheet` 播放队列抽屉与清空确认弹窗、收藏/历史/进度持久化、「我的」页面与本地/在线曲库热切换。 |

---

## 六、日常开发、提交与合并流程（确保每人 Git 记录清晰）

### 1. 每天开始写代码前：同步最新 `dev`
```bash
git fetch origin
git merge origin/dev
```

### 2. 完成一个小功能就提交（推荐每 1–2 个功能点提交一次，切忌最后一天只交 1 个大 commit）
```bash
git status
git add .
git commit -m "feat(player): 实现 AVPlayer 状态机与 rawfile 音频播放"
git push -u origin 你的分支名
```

**推荐提交前缀规范**：
- `feat(模块): 新增功能`（如 `feat(recommend): 完成轮播图与每日推荐布局`）
- `fix(模块): 修复 Bug`（如 `fix(search): 修复快速输入时旧请求覆盖新结果`）
- `style(模块): 样式与动效优化`
- `test(模块): 补充单元测试`

### 3. 通过 Pull Request 合并到 `dev`
1. 推送自己分支后，在 Gitee / GitHub / GitCode 仓库页面点击 **新建 Pull Request（PR）**。
2. 源分支选你的 `feat/member-x-...`，目标分支选 `dev`，写明本次完成了哪些功能与自测情况。
3. 组长检查改动范围（确认未误改他人文件、能正常编译）后点击 **合并 PR**。  
   > **提示**：合并方式请选择 **常规 Merge（创建合并提交）**，不要使用 Squash 压缩，这样每位成员的所有提交记录和分支图都会完整保留在 `git log --graph` 中，答辩展示效果最好。
4. 全组 5 个模块都在 `dev` 联调验收通过后，由组长发一个 `dev → main` 的 PR 完成发布定稿。

---

## 七、常见 Git 踩坑急救

| 问题现象 | 解决办法 |
| :--- | :--- |
| 推送报错 `Updates were rejected / non-fast-forward` | 远程分支比你本地新，先执行 `git pull --rebase origin 你的分支名`，再 `git push`。 |
| 忘记切分支，直接把代码写在了 `main` 或 `dev` 上 | 先不要提交，直接执行 `git checkout -b feat/member-x-xxx`，未提交的修改会自动带到新分支！ |
| 出现 `.idea/` 或 `oh_modules/` 大量变更 | 已在 `.gitignore` 屏蔽；若误加进暂存区，执行 `git rm -r --cached oh_modules .idea` 再提交。 |
| 合并 `dev` 时提示文件冲突（Conflict） | 在 DevEco Studio 打开标红文件，保留双方正确代码并删掉 `<<<<<<<` `=======` `>>>>>>>` 标记，随后 `git add .` → `git commit` 即可。 |
| 答辩前查看 5 人提交统计 | 执行 `git shortlog -sn --all` 查看每人提交次数，或 `git log --oneline --graph --all` 查看协作分支图。 |
