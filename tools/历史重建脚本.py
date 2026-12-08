# -*- coding: utf-8 -*-
"""
一次性历史重建脚本（2026-12-08 跑过一次，存档用）。

做的事：
  旧历史（backup/original-main 分支，15 个提交）里每天只改同一个 hello.py。
  本脚本把每个提交的 hello.py 拆成一个独立 .py 文件，按主题放进分类文件夹，
  在孤儿分支上重建 main：每个提交保留原始提交信息和原始日期时间
  （日期回填后，GitHub 贡献格子按原来的学习日点亮）。

  运行前需要先执行（本脚本不做这两步，避免误操作）：
      git branch backup/original-main main
      git checkout --orphan rebuild
      git read-tree --empty

警告：这是一次性脚本，别随便重跑！
"""
import os
import subprocess
import sys

REPO = r"D:\AI Coding"

# (旧提交哈希, 原始日期时间, 原始提交信息, 新文件路径)
MAPPING = [
    ("276c2bc", "2026-11-11T08:44:06+08:00", "fist of all",          "01_初识Python/day01_2026-11-11_第一个程序与注释.py"),
    ("8551d87", "2026-11-16T08:43:25+08:00", "second",               "02_变量与数据类型/day02_2026-11-16_变量.py"),
    ("839c06a", "2026-11-16T09:01:29+08:00", "2026.11.16 day 3-2",   "02_变量与数据类型/day03_2026-11-16_数据类型与转换.py"),
    ("decca09", "2026-11-16T09:04:58+08:00", "2026.11.16 day 3-3",   "02_变量与数据类型/day03-3_2026-11-16_变量小练习.py"),
    ("e59f1d7", "2026-11-20T08:56:23+08:00", "2026.11.20 day 4",     "02_变量与数据类型/day04_2026-11-20_标识符.py"),
    ("e5ef66b", "2026-11-20T14:55:01+08:00", "2026.11.20 day 4-1",   "03_运算符/day04-1_2026-11-20_运算符.py"),
    ("6e1cd58", "2026-11-21T11:58:40+08:00", "2026.11.21 day 5",     "04_字符串/day05_2026-11-21_字符串的三种定义.py"),
    ("e68fc4d", "2026-11-23T11:14:11+08:00", "2026.11.23 day 6",     "04_字符串/day06_2026-11-23_字符串拼接.py"),
    ("07de67c", "2026-11-25T20:47:30+08:00", "2026.11.25 day 7",     "04_字符串/day07_2026-11-25_字符串格式化.py"),
    ("d31de9b", "2026-11-26T09:33:29+08:00", "2026.11.26 day 8",     "04_字符串/day08_2026-11-26_格式化精度.py"),
    ("365bb86", "2026-11-26T10:40:31+08:00", "2026年11月26日 day 8-1", "04_字符串/day08-1_2026-11-26_f字符串.py"),
    ("d2846e6", "2026-12-01T21:21:13+08:00", "2026年12月1日 day 9",  "99_学习日常/day09_2026-12-01_日常打卡.py"),
    ("5effb0c", "2026-12-02T11:48:40+08:00", "2026年12月2日 day 10", "04_字符串/day10_2026-12-02_表达式格式化与股价小程序.py"),
    ("2600bca", "2026-12-03T09:40:09+08:00", "2026年12月3日 day 11", "05_输入与交互/day11_2026-12-03_数据输入.py"),
    ("c8679cf", "2026-12-08T13:07:08+08:00", "2026年12月8日 day 12", "06_流程控制/day12_2026-12-08_判断语句.py"),
]


def git(*args, env=None):
    r = subprocess.run(["git", "-C", REPO, *args], capture_output=True,
                       text=True, encoding="utf-8", env=env)
    if r.returncode != 0:
        print(r.stderr, file=sys.stderr)
        sys.exit(1)
    return r.stdout


def main():
    head = git("symbolic-ref", "--short", "HEAD").strip()
    if head != "rebuild":
        print("请先在仓库里执行：\n  git checkout --orphan rebuild && git read-tree --empty",
              file=sys.stderr)
        sys.exit(1)

    for sha, iso, subject, rel in MAPPING:
        content = git("show", f"{sha}:hello.py")
        if not content.endswith("\n"):
            content += "\n"
        dest = os.path.join(REPO, *rel.split("/"))
        os.makedirs(os.path.dirname(dest), exist_ok=True)
        with open(dest, "w", encoding="utf-8", newline="\n") as fh:
            fh.write(content)
        git("add", "--", rel)
        env = os.environ.copy()
        env["GIT_AUTHOR_DATE"] = iso
        env["GIT_COMMITTER_DATE"] = iso
        git("commit", "-m", subject, env=env)
        print(f"  commit {iso[:10]}  {subject}  ->  {rel}")

    # 旧的工作区 hello.py 不再需要（内容已拆进上面这棵树）
    old = os.path.join(REPO, "hello.py")
    if os.path.exists(old):
        os.remove(old)

    # 工具与说明文档用「今天」的日期打一个提交
    git("add", "--", "README.md", "docs", "tools", "收件箱")
    git("commit", "-m", "2026年12月8日 仓库结构、使用说明与一键同步工具")

    # 把分支改名成 main（旧 main 的历史在 backup/original-main，不会丢）
    git("branch", "-M", "rebuild", "main")
    print("重建完成。接下来：git push --force origin main  和  git push origin backup/original-main")


if __name__ == "__main__":
    main()