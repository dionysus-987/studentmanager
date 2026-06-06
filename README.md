# 西北师范大学学生管理系统（studentmanager）

基于 **JSP + JavaBean + Servlet** 的 MVC 架构 Java Web 实验项目，支持学生信息的增删改查及 Excel 批量导入。

**课程实验**：实验六 面向对象软件案例的 UML 建模

---

## 一、环境要求

| 组件 | 推荐版本 | 说明 |
|------|----------|------|
| **JDK** | **17 或 21**（测试环境：JDK 21.0.8） | 必须包含 `javac` |
| **Apache Tomcat** | **10.1+ / 11.0+**（测试环境：Tomcat 11.0.22） | 使用 **Jakarta EE**（`jakarta.servlet.*`） |
| **MySQL** | **8.0+**（测试环境：MySQL 8.0.46） | 数据库名 `students` |
| **MySQL 驱动** | `mysql-connector-j-8.0.33.jar` | 驱动类：`com.mysql.cj.jdbc.Driver` |
| **操作系统** | Windows 10/11 | 下文以 Windows PowerShell 为例 |
| **IDE（可选）** | IntelliJ IDEA Ultimate | 也可纯命令行编译部署 |

> **兼容性说明**
>
> - 本项目使用 **Jakarta Servlet**，适用于 **Tomcat 10/11**。
> - **MySQL 8.0** 必须使用 `mysql-connector-j` 8.x，旧版 `mysql-connector-java-3.x` 无法连接。
> - Tomcat 11 需要 **JDK 17+**。

---

## 二、主要依赖（`WebRoot/WEB-INF/lib`）

| JAR 包 | 版本 | 用途 |
|--------|------|------|
| mysql-connector-j-8.0.33.jar | 8.0.33 | MySQL 8.0 数据库连接 |
| jakarta.servlet.jsp.jstl-api-3.0.2.jar | 3.0.2 | JSTL 标签库（Jakarta） |
| jakarta.servlet.jsp.jstl-3.0.1.jar | 3.0.1 | JSTL 实现 |
| poi-3.17.jar | 3.17 | Excel 读取（.xls） |
| poi-ooxml-3.17.jar | 3.17 | Excel 读取（.xlsx） |
| poi-ooxml-schemas-3.17.jar | 3.17 | POI OOXML 支持 |
| xmlbeans-2.6.0.jar | 2.6.0 | POI 依赖 |
| commons-io-2.11.0.jar | 2.11.0 | IO 工具 |
| commons-collections4-4.4.jar | 4.4 | POI 读 .xlsx 必需 |
| commons-compress-1.21.jar | 1.21 | POI 读 .xlsx 必需 |
| commons-fileupload-1.4.jar | 1.4 | 文件上传 |

编译时还需 Tomcat 自带的 `servlet-api.jar`、`jsp-api.jar`（位于 `%CATALINA_HOME%\lib`）。

---

## 三、项目结构

```
studentmanager/
├── student.sql                          # 数据库脚本
├── docs/
│   ├── 实验六-面向对象软件案例的UML建模-实验报告.md
│   └── uml/
│       ├── class-diagram.puml           # 类图（可导入 ProcessOn）
│       └── use-case-diagram.puml        # 用例图
├── src/
│   ├── entity/Student.java              # 实体类
│   ├── dbutil/Dbconn.java               # 数据库连接
│   ├── model/                           # 模型层（M）
│   ├── control/                         # 控制器（C）
│   └── filter/CharacterEncodingFilter.java
├── WebRoot/
│   ├── css/style.css
│   ├── images/school-logo.png
│   ├── jsp/                             # 视图层（V）
│   ├── samples/
│   │   ├── students_import_test.xls     # Excel 导入测试文件
│   │   └── students_import_test.xlsx
│   └── WEB-INF/
│       ├── web.xml
│       ├── lib/
│       └── classes/                     # 编译输出
└── README.md
```

---

## 四、功能模块（MVC）

| 功能 | 视图 (V) | 模型 (M) | 控制器 (C) |
|------|----------|----------|------------|
| 列表 | `studentlist.jsp` | `SearchStudent` | `ListStudentServlet` |
| 新增 | `studentinsert.jsp` | `InsertStudent` | `InsertStudentServlet` |
| 修改 | `studentupdate.jsp` | `SelectStudent`, `UpdateStudent` | `UpStudentServlet`, `DoStudentServlet` |
| 删除 | `studentshow.jsp` | `SelectStudent`, `DeleteStudent` | `ShowStudentServlet`, `DeleteStudentServlet` |
| Excel 导入 | `studentimport.jsp` | `ImportStudent` | `ImportStudentServlet` |

---

## 五、数据库配置

### 5.1 创建数据库

**PowerShell 中不要使用** `Get-Content xxx.sql | mysql`（会导致中文乱码）。

```powershell
mysql -u root -p --default-character-set=utf8mb4 -e "source D:/6.3/studentmanager/student.sql"
```

验证：

```powershell
mysql -u root -p --default-character-set=utf8mb4 -e "USE students; SELECT * FROM student;"
```

> 终端中文乱码不影响数据，可用 `chcp 65001` 后再登录 MySQL。

### 5.2 修改数据库连接

编辑 `src/dbutil/Dbconn.java`，修改用户名和密码（默认 `root` / `123456`）：

```java
Class.forName("com.mysql.cj.jdbc.Driver");
conn = DriverManager.getConnection(
    "jdbc:mysql://localhost:3306/students?useUnicode=true&characterEncoding=UTF-8&serverTimezone=Asia/Shanghai&useSSL=false",
    "root",       // 你的 MySQL 用户名
    "123456"      // 你的 MySQL 密码
);
```

修改后需重新编译并部署。

---

## 六、一键部署（命令行 · 推荐）

将 `$MysqlPass` 改为你的 MySQL 密码，整段复制到 PowerShell 执行：

```powershell
# ========== 0. 路径与账号 ==========
$env:JAVA_HOME = "C:\Program Files\Java\jdk-21"
$env:PATH = "$env:JAVA_HOME\bin;$env:PATH"
$env:CATALINA_HOME = "D:\apache-tomcat-11.0.22"
$Project = "D:\6.3\studentmanager"
$MysqlUser = "root"
$MysqlPass = "123456"

# ========== 1. 测试 MySQL ==========
Write-Host "=== 测试 MySQL ===" -ForegroundColor Cyan
mysql -u $MysqlUser -p$MysqlPass --default-character-set=utf8mb4 -e "SELECT VERSION();"
if ($LASTEXITCODE -ne 0) {
    Write-Host "MySQL 连接失败，请用 mysql -u root -p 手动测试" -ForegroundColor Red
    exit 1
}

# ========== 2. 导入数据库 ==========
Write-Host "=== 导入数据库 ===" -ForegroundColor Cyan
mysql -u $MysqlUser -p$MysqlPass --default-character-set=utf8mb4 -e "source D:/6.3/studentmanager/student.sql"
mysql -u $MysqlUser -p$MysqlPass --default-character-set=utf8mb4 -e "USE students; SELECT * FROM student;"

# ========== 3. 编译 Java ==========
Write-Host "=== 编译 ===" -ForegroundColor Cyan
Set-Location $Project
New-Item -ItemType Directory -Force -Path "$Project\WebRoot\WEB-INF\classes" | Out-Null

$exclude = @('servlet-api.jar','jstl.jar','standard.jar')
$libs = Get-ChildItem "$Project\WebRoot\WEB-INF\lib\*.jar" | Where-Object { $exclude -notcontains $_.Name }
$cp = (@("$Project\WebRoot\WEB-INF\classes") + ($libs | ForEach-Object FullName) + @(
    "$env:CATALINA_HOME\lib\servlet-api.jar",
    "$env:CATALINA_HOME\lib\jsp-api.jar"
)) -join ';'

$src = Get-ChildItem "$Project\src" -Filter *.java -Recurse | ForEach-Object FullName
javac -encoding UTF-8 -d "$Project\WebRoot\WEB-INF\classes" -cp $cp @src
if ($LASTEXITCODE -ne 0) { Write-Host "编译失败" -ForegroundColor Red; exit 1 }

# ========== 4. 部署 Tomcat ==========
Write-Host "=== 部署 Tomcat ===" -ForegroundColor Cyan
& "$env:CATALINA_HOME\bin\shutdown.bat"
Start-Sleep -Seconds 5
Remove-Item "$env:CATALINA_HOME\work\Catalina\localhost\studentmanager" -Recurse -Force -ErrorAction SilentlyContinue
Remove-Item "$env:CATALINA_HOME\webapps\studentmanager" -Recurse -Force -ErrorAction SilentlyContinue
Copy-Item "$Project\WebRoot" "$env:CATALINA_HOME\webapps\studentmanager" -Recurse
& "$env:CATALINA_HOME\bin\startup.bat"

Write-Host "=== 完成 ===" -ForegroundColor Green
Write-Host "部署目录: $env:CATALINA_HOME\webapps\studentmanager"
Write-Host "访问地址: http://localhost:8080/studentmanager/ListStudentServlet.do"
```

### 改代码后快速重部署

```powershell
$env:JAVA_HOME = "C:\Program Files\Java\jdk-21"
$env:PATH = "$env:JAVA_HOME\bin;$env:PATH"
$env:CATALINA_HOME = "D:\apache-tomcat-11.0.22"
$Project = "D:\6.3\studentmanager"

Set-Location $Project
$exclude = @('servlet-api.jar','jstl.jar','standard.jar')
$libs = Get-ChildItem "$Project\WebRoot\WEB-INF\lib\*.jar" | Where-Object { $exclude -notcontains $_.Name }
$cp = "$Project\WebRoot\WEB-INF\classes;" + (($libs | ForEach-Object FullName) -join ';') + ";$env:CATALINA_HOME\lib\servlet-api.jar;$env:CATALINA_HOME\lib\jsp-api.jar"
javac -encoding UTF-8 -d "$Project\WebRoot\WEB-INF\classes" -cp $cp (Get-ChildItem "$Project\src" -Filter *.java -Recurse).FullName

& "$env:CATALINA_HOME\bin\shutdown.bat"
Start-Sleep -Seconds 3
Remove-Item "$env:CATALINA_HOME\webapps\studentmanager" -Recurse -Force
Copy-Item "$Project\WebRoot" "$env:CATALINA_HOME\webapps\studentmanager" -Recurse
& "$env:CATALINA_HOME\bin\startup.bat"
```

---

## 七、访问地址

浏览器打开（建议 **Ctrl+F5** 强制刷新）：

```
http://localhost:8080/studentmanager/ListStudentServlet.do
```

| 功能 | URL |
|------|-----|
| 学生列表 | `/ListStudentServlet.do` |
| 添加学生 | `/jsp/studentinsert.jsp` |
| Excel 导入 | `/ImportStudentServlet.do` |
| 修改学生 | `/UpStudentServlet.do?id=学号` |
| 删除确认 | `/showStudent.do?id=学号` |

---

## 八、Excel 批量导入

1. 访问 `ImportStudentServlet.do` 或列表页点击 **Excel 导入**。
2. 上传 `.xls` 或 `.xlsx` 文件。
3. **首行为表头**，数据列顺序：**学号、姓名、性别、年龄、班级、分数**。
4. 测试文件：`WebRoot/samples/students_import_test.xlsx`（学号 7–10，避免与已有数据冲突）。

| 学号 | 姓名 | 性别 | 年龄 | 班级 | 分数 |
|------|------|------|------|------|------|
| 7 | 钱九 | 男 | 20 | 10计算机1班 | 91.0 |
| 8 | 吴十 | 女 | 19 | 10计算机2班 | 87.5 |
| 9 | 郑十一 | 男 | 21 | 10计算机3班 | 79.0 |
| 10 | 冯十二 | 女 | 20 | 10计算机1班 | 94.5 |

> 若提示 `Duplicate entry for key 'student.PRIMARY'`，说明学号已存在，请换未使用的学号或先删除旧数据。

---

## 九、IntelliJ IDEA 部署（可选）

> 需要 **IDEA Ultimate**。Web 根目录为 **`WebRoot`**（不是项目根目录）。

1. **File → Open** 打开 `studentmanager` 目录。
2. **Project Structure → Modules**：`src` 为 Sources，编译输出到 `WebRoot/WEB-INF/classes`。
3. **Facets → Web**：Web Resource Directory = `WebRoot`，Deployment Descriptor = `WebRoot/WEB-INF/web.xml`。
4. **Artifacts**：`Web Application: Exploded`，输出含 `WEB-INF/classes` 与 `WEB-INF/lib`。
5. **Run → Edit Configurations → Tomcat**：
   - Deployment 使用 **Artifact**（`studentmanager:war exploded`），**不要**指向项目根目录；
   - Application context = `/studentmanager`。
6. **Build → Build Project** 后 Run。

---

## 十、界面配置

站点名称、校徽等集中在 `WebRoot/jsp/include/site-vars.jsp`：

```jsp
<%
  String siteName = "西北师范大学学生管理系统";
  String siteShortName = "西北师范大学";
  String siteSubtitle = "Northwest Normal University · 学生信息管理平台";
  String logoFile = "school-logo.png";
%>
```

---

## 十一、常见问题

### 1. 列表为空 / 数据库连接失败

- 确认 MySQL 服务已启动（`Get-Service MySQL80`）。
- 确认 `Dbconn.java` 密码与 MySQL 一致。
- MySQL 8.0 必须使用 `mysql-connector-j-8.0.33.jar`，不能用旧版 3.x 驱动。

### 2. Excel 导入 500（NoClassDefFoundError: ListValuedMap）

缺少 POI 依赖，确认 `lib` 目录有 `commons-collections4-4.4.jar` 和 `commons-compress-1.21.jar`，重启 Tomcat。

### 3. Excel 导入失败（Duplicate entry）

学号主键重复，更换 Excel 中的学号或删除数据库中已有记录：

```sql
DELETE FROM student WHERE id IN (7,8,9,10);
```

### 4. Servlet 404

- 命令行部署：确认复制的是 **`WebRoot`** 到 `webapps/studentmanager`。
- IDEA 部署：docBase 必须是 `WebRoot` 或 `out/artifacts/studentmanager_war_exploded`，不能是项目根目录。
- 确认 `WebRoot/WEB-INF/classes` 下有编译好的 `.class` 文件。

### 5. 中文乱码

- 数据库导入用 `source` 命令，不用 PowerShell 管道。
- 浏览器 **Ctrl+F5**；清理 JSP 缓存：

  ```powershell
  Remove-Item "$env:CATALINA_HOME\work\Catalina\localhost\studentmanager" -Recurse -Force
  ```

### 6. 查看 Tomcat 日志

```powershell
Get-Content "$env:CATALINA_HOME\logs\localhost.*.log" -Tail 50
Get-Content "$env:CATALINA_HOME\logs\catalina.*.log" -Tail 50
```

---

## 十二、实验文档与 UML

| 文件 | 说明 |
|------|------|
| `docs/实验六-面向对象软件案例的UML建模-实验报告.md` | 实验报告模板 |
| `docs/uml/class-diagram.puml` | 类图 PlantUML 源文件 |
| `docs/uml/use-case-diagram.puml` | 用例图 PlantUML 源文件 |

可将 `.puml` 导入 [ProcessOn](https://www.processon.com/) 绘制后导出 PNG 插入报告。

---

## 十三、许可证

本项目为西北师范大学课程实验用途，仅供学习交流。
