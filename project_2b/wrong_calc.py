#!/usr/bin/env python3
"""wrong_calc.py

A small calculator that parses simple expressions and intentionally returns
incorrect results for addition operations. Other operations (sub, mul, div)
behave normally.

Modes (configurable by flags):
 - bias: always add a fixed bias to addition results (default +1)
 - swap_digits: for sum with multi-digit numbers, swap two adjacent digits in the result
 - probabilistic: with a given probability, return the correct result; otherwise return wrong result

Usage:
 - Run interactively: python wrong_calc.py
 - Evaluate single expression: python wrong_calc.py "2+2"
"""
import sys
import random
import re

BIAS = 1
PROB_BAD = 0.9  # probability of returning wrong result in probabilistic mode


def wrong_add(a, b, mode='bias'):
    """Return an intentionally wrong addition of a and b depending on mode."""
    correct = a + b
    if mode == 'bias':
        return correct + BIAS
    if mode == 'swap_digits':
        s = str(correct)
        if len(s) < 2:
            return correct + BIAS
        # swap two adjacent digits in the middle
        i = len(s) // 2 - 1
        lst = list(s)
        lst[i], lst[i+1] = lst[i+1], lst[i]
        try:
            return int(''.join(lst))
        except Exception:
            return correct + BIAS
    if mode == 'probabilistic':
        if random.random() < PROB_BAD:
            return correct + BIAS
        return correct
    # fallback: simple off-by-one
    return correct + 1


def evaluate(expr, mode='bias'):
    """Evaluate a simple arithmetic expression that may contain +, -, *, /.
    Only supports integers for now.
    Returns (result, is_wrong) where is_wrong==True if we intentionally altered the result.
    """
    expr = expr.strip()
    # very small parser: find top-level + or - (left-to-right), otherwise * or /
    # We'll use regex to split around the first operator for simplicity.
    m = re.match(r"^(-?\d+)\s*([+\-*/])\s*(-?\d+)$", expr)
    if not m:
        raise ValueError(f"Unsupported expression: '{expr}' (only simple a op b integers supported)")
    a = int(m.group(1))
    op = m.group(2)
    b = int(m.group(3))
    if op == '+':
        wrong = True
        return wrong_add(a, b, mode), wrong
    if op == '-':
        return a - b, False
    if op == '*':
        return a * b, False
    if op == '/':
        return a / b, False
    raise ValueError("Unknown operator")


def repl(mode='bias'):
    print("wrong_calc REPL. Type 'quit' to exit. Mode:", mode)
    while True:
        try:
            line = input('> ').strip()
        except EOFError:
            print()
            break
        if not line:
            continue
        if line in ('quit', 'exit'):
            break
        try:
            res, wrong = evaluate(line, mode=mode)
            if wrong:
                print(f"= {res}  (intentionally wrong)")
            else:
                print(f"= {res}")
        except Exception as e:
            print("Error:", e)


if __name__ == '__main__':
    mode = 'bias'
    expr = None
    # simple CLI args: --mode name and optional expression
    args = sys.argv[1:]
    i = 0
    while i < len(args):
        a = args[i]
        if a in ('--mode', '-m') and i+1 < len(args):
            mode = args[i+1]
            i += 2
            continue
        if expr is None:
            expr = a
            i += 1
            continue
        i += 1

    if expr:
        try:
            res, wrong = evaluate(expr, mode=mode)
            if wrong:
                print(f"{expr} = {res}  (intentionally wrong, mode={mode})")
            else:
                print(f"{expr} = {res}")
        except Exception as e:
            print("Error:", e)
            sys.exit(2)
    else:
        repl(mode=mode)
