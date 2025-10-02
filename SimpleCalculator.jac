# ---------- Basic operations ----------
def add(a: float, b: float) -> float { return a + b; }
def sub(a: float, b: float) -> float { return a - b; }
def mul(a: float, b: float) -> float { return a * b; }
def div(a: float, b: float) -> float {
    if (b == 0.0) {
        print("Error: division by zero");
        return 0.0;
    }
    return a / b;
}

def compute(op: string, a: float, b: float) -> float {
    if (op == "+") { return add(a, b); }
    if (op == "-") { return sub(a, b); }
    if (op == "*") { return mul(a, b); }
    if (op == "/") { return div(a, b); }
    print(f"Unknown operator: {op}");
    return 0.0;
}

# ---------- REPL loop ----------
with entry {
    #print("=== Jac Math Toolkit REPL ===");
    print("Type expressions like: 3 + 4 ");
    print("Note ensure you put a space between the numbers and the operator");
    print("Supported operations are: +  -  *  /");
    print("Type 'quit' to exit.");
    print("-----------------------------");

    loop:
        # prompt the user
        print("Enter expression: ", end="");
        let line1 = input();

        if (line1 == "" or line1 == "quit"){
            print("Exiting Math Toolkit. Bye!");
            #break;
        }

        # split input by spaces
        let parts = line1.split(" ");
        if (len(parts) != 3) {
            print("Format error! Use: <number> <op> <number>");
            #continue;
        }

        let a = float(parts[0]);
        let op = parts[1];
        let b = float(parts[2]);
        #let result: float;
        if (len(parts) != 3) {
            print("Format error! Use: <number> <op> <number>");}
        else{
            result = compute(op, a, b);
            print(f"Result: {result}");
        }
    }
