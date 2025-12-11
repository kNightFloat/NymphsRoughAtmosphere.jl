# NymphsRoughAtmosphere.jl

NymphsRoughAtmosphere.jl is a rough model of atmosphere.

<center>
<img src="images/atmosphere.png" width="80%"><br>
fig. Physical Quantities near Ground on Earth
</center>

## Motivation

Here is a rough atmosphere model to calculate aircraft performance. I build this model via textbook[[1]](), inspired by my teacher [Dongsu Wu](https://cca.nuaa.edu.cn/_t862/2021/0913/c15648a261916/page.htm) (2020, when I was a undergraduate student at grade 3) and [Zheng Gong](https://faculty.nuaa.edu.cn/gz2/zh_CN/index.htm) (2022, when I was the first year for PHD).

This atmosphere model is crucial for a rough estimation when the performance and quality of an aircraft is calculated.

因为在学《飞行性能与飞行计划》与《大气飞行力学》课程期间, 我意识到需要将课本上最简单的大气模型进行程序化, 因此该库用`julia`编写, 对近地表大气参数建立模型。

值得注意的是, 该大气模型全部采用国际标准单位, 而非英制单位。适用范围从海平面直至海拔$27432$米, 这对于绝大多数民用航空飞行器而言, 都足够了, 所以该库仅作用于常规民用飞行器, 非常政治安全。

## Theory

### Physical Formulation

For ideal gas distributed near ground on earth, 3 important parameters are given.

- pressure: $p$
- density: $\rho$
- temperature: $T$

Also, 3 crucial assumptions (or say relations are given).

1. Ideal gas assumptions (理想气体状态方程): $p=\rho R T$, where $R$ represents the ideal gas constant.
2. Etropy keeps constant as heat transfer is slow (因为空气是热不良导体, 在短时间内认为是绝热且等熵的流体): $p/\rho^\gamma=\text{Const}$, where $\gamma\approx 1.4$
3. 3 parameters are considered as constants at a given altitude (所有参数认为都是高度的函数).

Let's begin our formulation.

$$
\begin{equation}
    \begin{aligned}
        p&=\rho R T\\
        \mathrm{d}p &= RT\mathrm{d}\rho + \rho R\mathrm{d}T
    \end{aligned}
\end{equation}
$$

Denote $K$ is a constant related to altitude $h$

$$
\begin{equation}
    \begin{aligned}
        \frac{p}{\rho^\gamma} &= K = K(h)\\
        p&=K \rho^\gamma
    \end{aligned}
\end{equation}
$$

Compare equation 1 and 2, we have:

$$
\begin{equation}
    \begin{aligned}
        K\rho^{\gamma - 1} &= RT \\
        (\gamma - 1)K \rho^{\gamma - 2}\mathrm{d}\rho &= R\mathrm{d}T\\
        (\gamma - 1)K \rho^{\gamma-1}\mathrm{d}\rho &= \rho R\mathrm{d}T\\
        (\gamma - 1)\frac{p}{\rho}\mathrm{d}\rho &= \rho R \mathrm{d}T
    \end{aligned}
\end{equation}
$$

Then we will have:

$$
\begin{equation}
    \begin{aligned}
        \mathrm{d}p &= RT\mathrm{d}\rho + (\gamma - 1)\frac{p}{\rho}\mathrm{d}\rho\\
        \mathrm{d}p &= \frac{p}{\rho}\mathrm{d}\rho + (\gamma - 1)\frac{p}{\rho}\mathrm{d}\rho\\
        \frac{\mathrm{d}p}{\mathrm{d}\rho} &=\gamma \frac{p}{\rho}
    \end{aligned}
\end{equation}
$$

Sound speed $c$ in a media is defined as below:

$$
\begin{equation}
    c^2=\frac{\mathrm{d}p}{\mathrm{d}\rho} =\gamma \frac{p}{\rho}=\gamma RT
\end{equation}
$$

As a result, we have 4 main parameters of atmosphere near ground on earth which are all functions of altitude $h$.

- pressure: $p = p(h)$
- density: $\rho = \rho(h)$
- temperature: $T = T(h)$
- sound speed: $c = c(h)$

With auxiliary parameters $K=K(h)$ and air constants $\gamma, R$.

### 近地表大气模型

> Forgive me that I often switch between Chinese and English...I just choose the best way to express my thoughts as I'm a Chinese students.

从下往上, 我们采用国际标准单位:

- 温度采用开尔文 $K$
- 高度采用米 $m$
- 压强采用帕斯卡 $Pa$
- 密度采用千克每米的三次方 $kg/m^3$

详细推导和假设流程可以参考[[1]]()章节1。

## Reference

- [1]: 丁松滨编著. 飞行性能与飞行计划[M]. 北京：科学出版社, 2013著者-出版年制：丁松滨编著. 2013. 飞行性能与飞行计划[M]. 北京：科学出版社