(* Coq 递归函数 Demo *)

From Stdlib Require Import Arith.
From Coq Require Import List.

(* 1. 基本递归：阶乘 *)
Fixpoint factorial (n : nat) : nat :=
  match n with
  | O => 1
  | S n' => n * factorial n'
  end.

Compute factorial 5.  (* 120 *)

(* 2. 尾递归版本：阶乘 accumulator *)
Fixpoint factorial_tail (n : nat) : nat :=
  let fix aux (n acc : nat) : nat :=
    match n with
    | O => acc
    | S n' => aux n' (n * acc)
    end
  in aux n 1.

Compute factorial_tail 5.  (* 120 *)

(* 3. 斐波那契数列 - 使用辅助函数 *)
Fixpoint fib_helper (n : nat) : nat * nat :=
  match n with
  | O => (0, 1)
  | S n' =>
    let (a, b) := fib_helper n' in
    (b, a + b)
  end.

Definition fib (n : nat) : nat := fst (fib_helper n).

Compute fib 10.  (* 55 *)

(* 4. 列表上的递归：反转列表 *)
Fixpoint rev {A : Type} (l : list A) : list A :=
  match l with
  | nil => nil
  | cons x l' => rev l' ++ cons x nil
  end.

Compute rev (1 :: 2 :: 3 :: nil).  (* 3 :: 2 :: 1 :: nil *)

(* 5. 列表上的递归：列表连接 *)
Fixpoint append {A : Type} (l1 l2 : list A) : list A :=
  match l1 with
  | nil => l2
  | cons x l1' => cons x (append l1' l2)
  end.

Compute append (1 :: 2 :: nil) (3 :: 4 :: nil).

(* 6. 树上的递归：计算树的高度 *)
(* 树的定义参考 coq-inductive-types-demo，这里展示如何使用 *)
(* 实际项目中可自定义树结构 *)

(* 7. 互递归：奇偶性判断 *)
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

Compute is_even 10.  (* true *)
Compute is_odd 10.   (* false *)

(* 8. 嵌套递归：阿克曼函数（展示嵌套递归，但需要显式终止证明）*)
(* 这是一个经典例子，展示 Coq 的终止性检查 *)
(* 详细内容可参考 Coq 标准库或进阶教程 *)

(* 9. 嵌套递归：幂函数 *)
Fixpoint power (base exp : nat) : nat :=
  match exp with
  | O => 1
  | S exp' => base * power base exp'
  end.

Compute power 2 10.  (* 1024 *)

(* 10. 使用 measure 证明终止：快速排序的分割函数 *)
(* Coq 会自动检查结构递归的终止性 *)
