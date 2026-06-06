# 实验六 面向对象软件案例的UML建模

## 1. 作业名称

实验六 面向对象软件案例的UML建模

## 2. 实验协作小组名单

| 姓名 | 学号 | 分工 |
|------|------|------|
| （填写） | （填写） | 任务1 MVC 搭建、部署测试 |
| （填写） | （填写） | 任务2 Excel 批量导入开发 |
| （填写） | （填写） | 任务4 类图（ProcessOn） |
| （填写） | （填写） | 任务5 用例图、任务6 WBS |

> 同一小组可共用类图、用例图、WBS，但须在表中注明**完成人**。

---

## 3. 实验内容与总结

### （1）任务1：创建学生信息管理 Java Web 项目

**操作步骤摘要（请在本机实际操作后插入截图）：**

| 步骤 | 内容 | 分值 | 截图说明 |
|------|------|------|----------|
| (1) | MySQL 创建数据库 `students` | 3分 | Navicat/命令行 `CREATE DATABASE` |
| (2) | 执行 `student.sql` 创建 `student` 表 | 3分 | 表结构及初始数据 |
| (3) | Eclipse 创建 Web 项目 `studentmanager` | 3分 | 项目资源管理器 |
| (4) | 创建 `model`、`control` 包及 `jsp` 目录 | 3分 | 包结构截图 |
| (5) | 添加 MySQL 驱动到 `WEB-INF/lib` | 3分 | lib 目录 |
| (6) | `entity.Student` 实体类 | 3分 | Student.java 源码 |
| (7) | `dbutil.Dbconn` 连接工具类 | 3分 | Dbconn.java（注意改密码） |
| (8) | M/V/C 编码及 `web.xml` 配置 6+1 个 Servlet | 10分 | web.xml + 各层代码 |
| (9) | Tomcat 部署并访问列表页 | 9分 | 浏览器 `ListStudentServlet.do` |

**测试 URL：**

- 列表：`http://localhost:8080/studentmanager/ListStudentServlet.do`
- 新增：通过列表页「添加」
- 修改/删除：列表页链接
- Excel 导入：`http://localhost:8080/studentmanager/ImportStudentServlet.do`

---

### （2）任务2：Excel 批量导入（增量开发）

**开发过程简述：**

1. **模型层**：新增 `model.ImportStudent`，使用 Apache POI 解析 `.xls`/`.xlsx`，跳过首行表头，按列读取学号、姓名、性别、年龄、班级、分数，批量 `INSERT` 到 `student` 表。
2. **控制层**：新增 `control.ImportStudentServlet`，使用 `commons-fileupload` 处理 `multipart/form-data` 上传。
3. **视图层**：新增 `studentimport.jsp`（上传表单）、`studentimportresult.jsp`（成功/失败统计）。
4. **配置**：在 `web.xml` 注册 `ImportStudentServlet`，映射 `/ImportStudentServlet.do`；列表页增加「Excel导入」入口。
5. **依赖**：`WEB-INF/lib` 增加 `poi-3.17.jar`、`poi-ooxml-3.17.jar` 等（见 README）。

**功能界面截图：**（请插入：导入页、导入结果页、导入后列表页）

**任务2 完成人：**（填写姓名）

**GitHub 仓库链接：** `https://github.com/你的用户名/studentmanager`（推送后替换）

**源码位置：** 本仓库 `studentmanager/` 目录。

---

### （3）任务4：类图

**类图名称：** 学生信息管理系统 MVC 类图

可将 `docs/uml/class-diagram.puml` 导入 [ProcessOn](https://www.processon.com/) 或 PlantUML 在线工具后微调导出图片。

**主要类关系：**

- `control` 包下各 `*Servlet` **依赖** `model` 包业务类；
- `model` 包业务类 **依赖** `Dbconn` 与 `Student`；
- `Dbconn` 负责 JDBC 连接，被多个 Model 复用。

**任务4 完成人：**（填写）

![类图占位：请粘贴 ProcessOn 导出的类图]

---

### （4）任务5：用例图

**用例图名称：** 学生信息管理系统用例图

参考 `docs/uml/use-case-diagram.puml`，在 ProcessOn 中绘制。

**参与者：** 管理员（或教务人员）  
**用例：** 查看列表、添加、修改、删除、Excel 批量导入。

**任务5 完成人：**（填写）

![用例图占位：请粘贴 ProcessOn 导出的用例图]

---

### （5）任务6：WBS 准备情况

建议将实验拆为 **5 个阶段、12 项工作包**：

1. 环境搭建（MySQL、Tomcat、Eclipse）
2. 任务1 MVC 基础功能（数据库、实体、6 个 Servlet）
3. 任务2 Excel 导入增量
4. UML 建模（类图、用例图）
5. 文档与 GitHub 提交、联调截图

**任务6 完成人：**（填写）

---

### （6）WBS 与分工、工时

| WBS 编号 | 工作包 | 负责人 | 计划(h) | 实际(h) | 状态 |
|----------|--------|--------|---------|---------|------|
| 1.1 | 安装配置 MySQL/Tomcat | | 2 | | |
| 1.2 | 执行 student.sql | | 0.5 | | |
| 2.1 | 创建 Web 项目与包结构 | | 1 | | |
| 2.2 | 实现 entity、dbutil | | 1 | | |
| 2.3 | 实现 model 层 5 类 | | 3 | | |
| 2.4 | 实现 control 层 6 个 Servlet | | 2 | | |
| 2.5 | 实现 jsp 视图与 web.xml | | 2 | | |
| 2.6 | 部署联调 CRUD | | 2 | | |
| 3.1 | Excel 导入 M/V/C 开发 | | 4 | | |
| 3.2 | 导入功能测试与模板 | | 1 | | |
| 4.1 | ProcessOn 类图 | | 2 | | |
| 4.2 | ProcessOn 用例图 | | 1 | | |
| 5.1 | 实验报告与 GitHub | | 2 | | |

**合计计划工时：** 约 24 小时（小组可分摊）

**任务6 文档完成人：**（填写）

---

## 4. 实验总结（个人）

**本人承担工作：**（填写你在小组中的具体任务）

**感受与体会：**（5 分，建议 200 字以上，可从 MVC 分层理解、Servlet 配置、POI 导入、团队协作、UML 与代码一致性等方面撰写。）

---

## 附录：ProcessOn 绘图提示

1. 登录 ProcessOn → 新建「UML 类图」/「UML 用例图」。
2. 按 `docs/uml/*.puml` 中的类名、属性、方法、关系拖拽绘制。
3. 类图关系：Servlet → Model 用**依赖**（虚线箭头）；Model → Dbconn、Student 用**依赖**或**关联**。
4. 导出 PNG 插入本报告对应位置。
