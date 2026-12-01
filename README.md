

\<h1 align="center">
&#x20; SystemVerilog Unpacked Array Comparison and Copying
\</h1>

\<p align="center">
&#x20; \<b>SystemVerilog | ModelSim | GVim\</b>
\</p>

---

## 1. Project Overview

This project demonstrates the use of **unpacked arrays in SystemVerilog**, focusing on array initialization, comparison, and copying.

Two unpacked arrays of type `byte` are declared, each containing 10 elements. The elements are initialized with random values using `$urandom_range(20,30)`.

The project performs the following operations:

- Declares two unpacked byte arrays.
- Initializes both arrays with random values.
- Displays the contents of both arrays using `$display` and `%p`.
- Compares the arrays using the equality operator (`==`).
- Copies all elements of one array into another using whole-array assignment.
- Compares the arrays again to verify the copying operation.

## 2. Objectives

- To understand unpacked arrays in SystemVerilog.
- To initialize array elements using `foreach`.
- To generate random values using `$urandom_range`.
- To compare two unpacked arrays using the equality operator.
- To understand whole-array assignment.
- To verify array operations using ModelSim simulation.

## 3. Tools and Technologies

| Tool          | Purpose                                   |
| ------------- | ----------------------------------------- |
| SystemVerilog | RTL coding and array operations           |
| GVim          | Code editing                              |
| ModelSim      | Compilation and simulation                |
| GitHub        | Project documentation and version control |

## 4. Repository Structure

```text
systemverilog-unpacked-array-operations/
│
├── array.sv
├── run.do
├── Code.png
├── Result.webp
└── README.md
```

## 5. SystemVerilog Unpacked Arrays

An unpacked array is a collection of elements stored using an unpacked dimension declared after the variable name.

In this project, two unpacked arrays are declared:

```systemverilog
byte byteA1[9:0];
byte byteA2[9:0];
```

Here:

- `byte` is the data type.
- `byteA1` and `byteA2` are array names.
- `[9:0]` represents the array index range.
- Each array contains 10 elements.
- Each element is an 8-bit signed byte.

Both arrays have the same data type and dimensions, allowing whole-array comparison and assignment.

## 6. Random Array Initialization

The `foreach` loop is used to access every element of an array.

### Syntax

```systemverilog
foreach(array_name[index]) begin
    // Array operations
end
```

In this project:

```systemverilog
foreach(byteA1[i]) begin
    byteA1[i] = $urandom_range(20,30);
end
```

Similarly, the second array is initialized:

```systemverilog
foreach(byteA2[i]) begin
    byteA2[i] = $urandom_range(20,30);
end
```

### Understanding `$urandom_range`

The system function `$urandom_range(20,30)` generates a random integer between 20 and 30, inclusive.

Therefore, every element of both arrays receives a random value within this range.

**Important:** The two arrays are initialized independently. Therefore, their contents are not necessarily identical.

## 7. Displaying Array Contents

SystemVerilog provides the `%p` format specifier to display aggregate data types, including arrays.

```systemverilog
$display("byteA1=%p",byteA1);
$display("byteA2=%p",byteA2);
```

The `%p` format specifier displays the complete array contents in a readable format.

## 8. Comparing Two Unpacked Arrays

SystemVerilog supports equality comparison between compatible unpacked arrays.

The equality operator (`==`) compares the corresponding elements of both arrays.

### Syntax

```systemverilog
if(byteA1 == byteA2)
    $display("Both arrays matched");
else
    $display("Both arrays doesn't matched");
```

### Comparison Behaviour

| Condition                                  | Result                   |
| ------------------------------------------ | ------------------------ |
| All corresponding elements are equal       | Comparison returns true  |
| At least one corresponding element differs | Comparison returns false |

For this project, both arrays contain randomly generated values. Therefore, the initial comparison will generally indicate that the arrays do not match.

## 9. Whole-Array Assignment

One of the important features demonstrated in this project is whole-array assignment.

```systemverilog
byteA1 = byteA2;
```

This statement copies all elements of `byteA2` into `byteA1`.

Since both arrays have compatible data types and dimensions, the assignment is valid.

### Before Assignment

The two arrays may contain different values:

```text
byteA1 = '{27, 30, 28, 23, 25, 29, 23, 30, 26, 23}

byteA2 = '{29, 23, 24, 22, 30, 30, 25, 22, 25, 23}
```

### After Assignment

```systemverilog
byteA1 = byteA2;
```

Now both arrays contain identical elements.

```text
byteA1 = '{29, 23, 24, 22, 30, 30, 25, 22, 25, 23}

byteA2 = '{29, 23, 24, 22, 30, 30, 25, 22, 25, 23}
```

Therefore, the second equality comparison returns true.

## 10. SystemVerilog Design Code

**File: `array.sv`**

```systemverilog
module array_op;

byte byteA1[9:0];
byte byteA2[9:0];

initial begin

    // Random initialization of first array
    foreach(byteA1[i]) begin
        byteA1[i] = $urandom_range(20,30);
    end

    // Random initialization of second array
    foreach(byteA2[i]) begin
        byteA2[i] = $urandom_range(20,30);
    end

    // Display initial array contents
    $display("byteA1=%p",byteA1);
    $display("byteA2=%p",byteA2);

    // Compare both arrays
    if(byteA1 == byteA2)
        $display("Both arrays matched");
    else
        $display("Both arrays doesn't matched");

    // Copy second array into first array
    byteA1 = byteA2;

    // Display arrays after copying
    $display("byteA1=%p",byteA1);
    $display("byteA2=%p",byteA2);

    // Compare arrays after copying
    if(byteA1 == byteA2)
        $display("Both arrays matched");
    else
        $display("Both arrays doesn't matched");

end

endmodule
```

## 11. ModelSim Simulation

The project can be compiled and simulated using the ModelSim DO file.

### File: `run.do`

```tcl
vlog array.sv
vsim array_op
run -all
```

### Simulation Commands

Alternatively, execute the following commands in the ModelSim Transcript window:

**Step 1: Compile the SystemVerilog code**

```tcl
vlog array.sv
```

**Step 2: Start simulation**

```tcl
vsim array_op
```

**Step 3: Run simulation**

```tcl
run -all
```

**Step 4: Execute the DO file**

```tcl
do run.do
```

## 12. Simulation Results

The design was successfully compiled and simulated using ModelSim.

The simulation demonstrates two important operations:

1. Initially, both arrays are independently initialized with random values and compared.
2. After copying `byteA2` into `byteA1`, both arrays contain identical values and the comparison succeeds.

### 12.1 SystemVerilog Source Code

\<p align="center">
&#x20; \<img src="./Code.png"
&#x20;      alt="SystemVerilog unpacked array comparison and assignment source code"
&#x20;      width="900">
\</p>

\<p align="center">
&#x20; \<b>Figure 1: SystemVerilog Code for Unpacked Array Initialization, Comparison and Copying.\</b>
\</p>

### 12.2 ModelSim Simulation Output

\<p align="center">   \<img src="./Result.png"        alt="ModelSim output showing unpacked array comparison and copying"        width="900"> \</p>

\<p align="center">   \<b>Figure 2: ModelSim Simulation Output Showing Array Comparison Before and After Assignment.\</b> \</p>

### 12.3 Output Analysis

The observed simulation output is:

```text
byteA1='{27, 30, 28, 23, 25, 29, 23, 30, 26, 23}

byteA2='{29, 23, 24, 22, 30, 30, 25, 22, 25, 23}

Both arrays doesn't matched

byteA1='{29, 23, 24, 22, 30, 30, 25, 22, 25, 23}

byteA2='{29, 23, 24, 22, 30, 30, 25, 22, 25, 23}

Both arrays matched
```

**Observation:**

- Initially, the two arrays contain different random values.
- The first comparison indicates that the arrays do not match.
- The statement `byteA1 = byteA2` copies all elements of the second array into the first array.
- After assignment, both arrays contain identical values.
- The second comparison confirms that both arrays match.

*Note: Random values may differ in subsequent simulation runs.*

## 13. Important SystemVerilog Concepts

| Concept                 | Description                                           |
| ----------------------- | ----------------------------------------------------- |
| `byte`                  | 8-bit signed data type                                |
| `foreach`               | Iterates through array elements                       |
| `$urandom_range(20,30)` | Generates random values from 20 to 30, inclusive      |
| `%p`                    | Displays complete array contents                      |
| `==`                    | Compares corresponding array elements                 |
| `=`                     | Performs whole-array assignment for compatible arrays |

## 14. Key Learning Outcomes

Through this project, I gained practical understanding of:

- Declaring and initializing unpacked arrays.
- Using `foreach` loops for array traversal.
- Generating random data using SystemVerilog system functions.
- Displaying arrays using `%p`.
- Comparing two unpacked arrays using `==`.
- Copying one complete array into another using direct assignment.
- Verifying array operations through ModelSim simulation.

## 15. Conclusion

This project demonstrates important SystemVerilog array operations using two unpacked byte arrays.

Both arrays are initialized independently with random values and compared using the equality operator. The whole-array assignment operation is then used to copy one array into another.

The final comparison confirms that the two arrays contain identical values after assignment.

This exercise provides a practical understanding of unpacked arrays, array comparison, random initialization, and whole-array copying in SystemVerilog.

---

\<p align="center">
&#x20; \<b>SystemVerilog | Array Operations | ModelSim Simulation\</b>
\</p>
