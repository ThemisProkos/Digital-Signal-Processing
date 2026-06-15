# Discrete-Time Signal Processing & Spectral Analysis in MATLAB

A comprehensive academic project focused on the design, implementation, and evaluation of Digital Filters and Finite Fourier Transforms using MATLAB.This repository contains the source code, simulation scripts, and analytical components for high-density spectral sampling and windowing techniques based on the University of Thessaly DSP curriculum.

---

## 📌 Project Overview & Requirements

The project is structured into two main analytical sections:
1.**Part A: FIR Filter Design via Windowing (55%):** Designing digital bandpass filters to satisfy specific brick-wall tolerance characteristics using standard structural windows (Hann, Hamming, Blackman).
2. **Part B: Signal Analysis using DFT (45%):** Analyzing the windowed discrete-time Fourier transform characteristics of a composite deterministic signal under varying window lengths ($L$) and transform lengths ($N$).

### 💻 System Prerequisites & Dependencies
To execute the repository scripts and accurately reproduce the analytical graphs, you must have **MATLAB** installed along with the following toolboxes:
* **Signal Processing Toolbox** (Strictly required for built-in operations such as `fir1`, `freqz`, `grpdelay`, `hamming`, `hann`, `blackman`, etc.) 
* **MATLAB Coder** (Optional, recommended for automated standalone optimization)

---

## 📐 Mathematical Formulation (Part B Core Signal)

The deterministic signal examined throughout Part B is mathematically formalized as:

$$x[n] = 80 \, \delta[n] - 80 \frac{\sin(\pi n / 2)}{\pi n} + \cos\left(\frac{\pi n}{16}\right) + \cos\left(\frac{\pi n}{8}\right) + \cos\left(\frac{\pi n}{4}\right)$$

Due to the singularity presented by the $\text{sinc}$ component at the origin, the value at $n = 0$ is resolved analytically via L'Hôpital's rule to establish the correct theoretical boundary:

$$x[0] = 80 - 80(0.5) + \cos(0) + \cos(0) + \cos(0) = 43$$

---

## 📝 Full Project Assignments (Exact Statements)

### 🔹 Part A: FIR Filter Design via Windowing
We wish to design discrete-time bandpass filters with the following frequency specifications:
* **Passband:** $[0.4\pi, 0.6\pi]$ 
* **Stopband:** $[0, 0.2\pi] \cup [0.8\pi, \pi]$ 

Using different windows of appropriate lengths (specifically **Hann**, **Hamming**, and **Blackman**), perform the following tasks for each window:
* **Assignment A.1:** Find the window length required to satisfy the transition bandwidth specifications corresponding to the above requirements, and plot the window function.
* **Assignment A.2:** Subsequently, determine the requested filter by multiplying the ideal impulse response with the window function, or by utilizing the appropriate built-in MATLAB command.
* **Assignment A.3:** Plot the impulse response $h[n]$ of the filter, its step response, the magnitude of its frequency response on a logarithmic scale (in dB), and its group delay.
* **Assignment A.4:** Find the maximum deviation, $\delta$ (and in dB as $20\log_{10}\delta$), between the filter's frequency response magnitude and the ideal response (i.e., 1 or 0) in the passband and stopband regions[cite: 26]. Plot the error function $E(\omega)$ defined as:
  
  $$E(\omega) = \begin{cases} |H(e^{j\omega})|, & \text{for } 0 \le \omega \le 0.2\pi \text{ and } 0.8\pi \le \omega \le \pi \\ |1 - H(e^{j\omega})|, & \text{for } 0.4\pi \le \omega \le 0.6\pi \end{cases}$$ 
  *(The values within the transition bands $0.2\pi < \omega < 0.4\pi$ and $0.6\pi < \omega < 0.8\pi$ are omitted). Hint: Compute a long $N$-point DFT ($N=8192$) of the impulse response to accurately map the frequency grid bins .* Comment on the differences between the deviations $\delta$ across the three windows and compare them with the theoretical values from literature.

---

### 🔹 Part B: Signal Analysis using DFT
Consider the sequence $x[n]$ windowed using a rectangular window of length $L$ over the symmetric interval $[-L/2, L/2 - 1]$ for various values of $L = 16, 32, 64, 128$.Note that the window is left-shifted by $L/2$ samples to align with this interval.
* **Assignment B.1:** For each $L$, calculate and plot (using the `stem` command) the resulting windowed signal, paying close attention to the singular point at $n=0$.
* **Assignment B.2:** For each $L$, plot the DFT magnitude of the windowed signal using a transform length of $N = L$ as well as a large transform length of $N = 8192$.For $N = L$, use the `stem` command, whereas for $N = 8192$, plot the continuous profile using the `plot` command over the frequency range $[0, \pi]$, mapping the DFT bins correctly.
* **Assignment B.3:** For the various values of $L$ (and $N$), comment on the clarity of the DFT magnitude diagram, the presence of ripple and secondary lobes (sidelobes), and whether the underlying frequency content of the original signal is visible.
* **Assignment B.4:** For the cases of $L = 64, 128$ and $N = 8192$, apply a Hamming window instead of a rectangular one, and compare the resulting spectrum with the corresponding rectangular configuration. *Note: Shift the Hamming window by $L/2$ samples to the left so that it correctly spans the interval $[-L/2, L/2 - 1]$[cite: 43, 44].*
* **Assignment B.5:** Pass the windowed signal from B.4 ($L = 128$) as an input sequence through one of your designed bandpass filters from Part A (e.g., the Hann-windowed BPF). Comment on the resulting output signal's spectrum in relation to the input spectrum, using $N = 8192$ for the DFT magnitude and restricting the plot to the interval $[0, \pi]$.

---

## 🚀 Repository Structure

```text
├── Part_A/                             # Part A: FIR Filter Design
│   ├── project_dsp_partA_1.m           # Window length computation & plotting
│   ├── project_dsp_partA_2.m           # Filter impulse response generation
│   ├── project_dsp_partA_3.m           # Impulse/Step responses & frequency/group delay plots
│   └── project_dsp_partA_4.m           # Error function E(w) & deviation analysis
│
├── Part_B/                             # Part B: Signal Analysis using DFT
│   ├── partB_1.m                       # Windowed signal generation (stem plot)
│   ├── partB_2_1.m                     # DFT computation for N = L (stem plot)
│   ├── partB_2_2.m                     # High-density DFT computation for N = 8192 (continuous plot)
│   ├── partB_3.m                       # Analytical discussion script / verification
│   └── partB_4.m                       # Rectangular vs. Shifted Hamming window comparison
│
└── Report/                             # Project Documentation
    └── Digital_Signal_Processing.pdf                 # Final comprehensive academic report

---

