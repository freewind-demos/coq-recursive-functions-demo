# Coq 递归函数 Demo

## 简介

展示 Coq 中各种递归函数的定义方式，包括基本递归、尾递归、互递归、嵌套递归等。

## 基本原理

Coq 要求所有函数必须**终止**，这是保证证明可靠性的基础：

- **结构递归**：通过模式匹配保证终止
- **Fixpoint**：定义递归函数的关键字
- **终止性检查**：Coq 自动验证递归调用参数在减小

## 启动和使用

### 运行
```bash
coqc demo.v
```

## 教程

### 1. 基本递归

```coq
Fixpoint factorial (n : nat) : nat :=
  match n with
  | O => 1
  | S n' => n * factorial n'
  end.
```

- `Fixpoint` 定义递归函数
- 参数 `n` 在递归调用中减小（`S n' -> n'`）

### 2. 尾递归

尾递归是递归的一种优化形式，最后一步直接返回递归调用的结果：

```coq
Fixpoint factorial_tail (n : nat) : nat :=
  let fix aux (n acc : nat) : nat :=
    match n with
    | O => acc
    | S n' => aux n' (n * acc)
    end
  in aux n 1.
```

### 3. 互递归

两个函数相互调用：

```coq
Fixpoint is_even (n : nat) : bool :=
  match n with
  | O => true
  | S n' => is_odd n'
  end
with is_odd (n : nat) : bool :=
  match n with
  | O => false
  | S n' => is_even n'
  end.
```

### 4. 嵌套递归

递归调用发生在嵌套位置：

```coq
Fixpoint ack (m n : nat) : nat :=
  match m with
  | O => S n
  | S m' =>
    match n with
    | O => ack m' 1
    | S n' => ack m' (ack m n')
    end
  end.
```

阿克曼函数是非常著名的递归函数，增长速度极快。

### 5. 列表递归

```coq
Fixpoint rev {A : Type} (l : list A) : list A :=
  match l with
  | nil => nil
  | cons x l' => rev l' ++ cons x nil
  end.
```

## 关键代码详解

### 阶乘函数

```coq
Fixpoint factorial (n : nat) : nat :=
  match n with
  | O => 1                    (* 基准情况 *)
  | S n' => n * factorial n'  (* 递归调用 *)
  end.
```

- `O` 是基准情况，返回 1
- `S n'` 是递归情况，调用 `factorial n'`
- 参数 `n'` 比 `n = S n'` 小，保证终止

### 阿克曼函数

```coq
Fixpoint ack (m n : nat) : nat :=
  match m with
  | O => S n                    (* m=0: 返回 n+1 *)
  | S m' =>
    match n with
    | O => ack m' 1            (* n=0: ack(m-1, 1) *)
    | S n' => ack m' (ack m n') (* 嵌套递归 *)
    end
  end.
```

阿克曼函数的增长速度比任何原始递归函数都快。
