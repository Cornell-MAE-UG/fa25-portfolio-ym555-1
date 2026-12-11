---
layout: project
title: System Groupwork Analysis
description: An analysis of boat behavior, passive design, and active roll stabilization
technologies: N/A
image: /assets/images/bode-plot.png
---

[View the full System Groupwork Boat Analysis report (Google Doc)](https://docs.google.com/document/d/1FrUKMwbGhp5wS6mZVqcBWEvaLQDZZpX2pZAlJDSglp0/edit?usp=sharing)

<!-- Loads equation rendering for this page only -->
<script async src="https://cdn.jsdelivr.net/npm/mathjax@3/es5/tex-chtml.js"></script>
<style>
  .boat-table { overflow-x: auto; }
  .boat-table table { width: 100%; margin: 1rem 0; font-size: 0.9rem; }
  .boat-table th, .boat-table td { border-bottom: 1px solid #cfd4e2; padding: 0.4rem 0.6rem; vertical-align: top; }
  mjx-container[display="true"] { overflow-x: auto; overflow-y: hidden; }
</style>

## Passive Design Stabilization

By changing mechanical parameters, such as the radius of the mass, the springs and the dampers, we can change the restoring moment and stabilization of the boat [5].

We keep the moving mass at x = 0 throughout and use the governing roll equation derived in the ODE section:

$$I\ddot{\phi} + b\dot{\phi} + k\phi = M_{ext}$$

<div class="boat-table" markdown="1">

| Parameter | Physical modification |
|:--|:--|
| $$k = mg\,\overline{GM}$$ | Lower the center of gravity or modify the fixed keel ballast, which increases the restoring moment [8]. |
| $$b$$ | Add or modify hydrodynamic appendages, which increases energy dissipation [3], [6]. |
| $$I$$ | Redistribute fixed mass, which changes the rigid-body inertia and the natural frequency by changing the radius of the mass: $$I_{rigid} = \int r^2\,dm$$, $$\omega_n = \sqrt{k / I_{rigid}}$$ |

</div>

Using the damping ratio from the transfer function, we can see how each physical modification affects the damping of the system. Together, the damping ratio and natural frequency show qualitatively how well the boat resists the wave input [4], [9].

$$\zeta = \frac{b}{2\sqrt{kI}} \qquad \omega_n = \sqrt{\frac{k}{I}}$$

<div class="boat-table" markdown="1">

| Modification | Damping ratio, $$\zeta$$ | Natural frequency, $$\omega_n$$ |
|:--|:-:|:-:|
| Increase $$b$$ | Increases | Unaffected |
| Increase $$k$$ | Decreases | Increases |
| Increase $$I$$ | Decreases | Decreases |

</div>

These trends hold only when the other parameters are fixed. The modified parameters are $$b'$$, $$k'$$ and $$I'$$, and the resulting roll amplitude under a wave moment of amplitude $$M_0$$ and frequency $$\omega$$ is:

$$\phi_{passive} = \frac{M_0}{\sqrt{\left(k' - I'\omega^2\right)^2 + \left(b'\omega\right)^2}}$$

Comparing this with the original roll amplitude gives the improvement from the physical modifications:

$$R_{passive} = 100\,\frac{\phi_{original} - \phi_{passive}}{\phi_{original}}$$

### Restoring moment

The restoring term in the governing equation is $$k\phi$$. Because the equation is written in roll, this is a moment, not a force. The buoyancy force ($$mg$$) acts at a lever arm $$GZ \approx \overline{GM}\,\phi$$ for small angles, where $$\overline{GM}$$ is the metacentric height [8]:

$$M_{restore} = mg\,\overline{GM}\,\phi \quad\Rightarrow\quad k = mg\,\overline{GM}$$

The steady-state restoring moment is the roll amplitude multiplied by the stiffness of each system.

**Original boat:**

$$M_{r,orig} = k\,\phi_{orig} = \frac{k\,M_0}{\sqrt{\left(k - I\omega^2\right)^2 + \left(b\omega\right)^2}}$$

**Boat with passive modifications:**

$$M_{r,passive} = k'\,\phi_{passive} = \frac{k'\,M_0}{\sqrt{\left(k' - I'\omega^2\right)^2 + \left(b'\omega\right)^2}}$$

**Ratio of the two restoring moments:**

$$\frac{M_{r,passive}}{M_{r,orig}} = \frac{k'}{k}\cdot\frac{\phi_{passive}}{\phi_{orig}} = \frac{k'}{k}\cdot\frac{\sqrt{\left(k - I\omega^2\right)^2 + \left(b\omega\right)^2}}{\sqrt{\left(k' - I'\omega^2\right)^2 + \left(b'\omega\right)^2}}$$

**Percent change**, in the same form as $$R_{passive}$$:

$$R_M = 100\,\frac{M_{r,passive} - M_{r,orig}}{M_{r,orig}}$$

**Simpler form:** with the frequency ratio $$r = \omega / \omega_n$$,

$$k\phi = \frac{M_0}{\sqrt{\left(1 - r^2\right)^2 + \left(2\zeta r\right)^2}}$$

So the restoring moment equals the wave moment $$M_0$$ times the dynamic magnification factor (DMF) [9], and the ratio above is $$DMF' / DMF$$.

## Sources

[3] International Towing Tank Conference, "Estimation of roll damping," ITTC Recommended Procedures and Guidelines 7.5-02-07-04.5, 2024.

[4] University of Michigan, "[Introduction: System analysis](https://ctms.engin.umich.edu/CTMS/index.php?example=Introduction&section=SystemAnalysis)," Control Tutorials for MATLAB and Simulink (accessed Dec. 7, 2026).

[5] T. Perez and M. Blanke, "Ship roll damping control," *Annu. Rev. Control*, vol. 36, no. 1, pp. 129–147, 2012, doi: [10.1016/j.arcontrol.2012.03.010](https://doi.org/10.1016/j.arcontrol.2012.03.010).

[6] S. Chakrabarti, "Empirical calculation of roll damping for ships and barges," *Ocean Eng.*, vol. 28, no. 7, pp. 915–932, 2001, doi: [10.1016/S0029-8018(00)00036-6](https://doi.org/10.1016/S0029-8018%2800%2900036-6).

[8] A. Biran and R. López-Pulido, *Ship Hydrostatics and Stability*, 2nd ed. Oxford, U.K.: Butterworth-Heinemann, 2014.

[9] S. S. Rao, *Mechanical Vibrations*, 6th ed. Hoboken, NJ, USA: Pearson, 2017.
