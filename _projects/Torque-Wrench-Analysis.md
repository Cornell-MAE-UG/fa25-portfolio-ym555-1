---
layout: project
title: Torque Wrench Analysis
description: Design and analysis of a 3/8 inch drive, 600 in-lbf torque wrench for MAE 3270
technologies: MATLAB, ANSYS, CAD
image: /assets/images/torque-wrench/thumbnail.png
imagealt: ANSYS total deformation plot of my torque wrench design
---

<!-- Loads equation rendering for this page only -->
<script async src="https://cdn.jsdelivr.net/npm/mathjax@3/es5/tex-chtml.js"></script>
<style>
  .tw-box  { background: #eef1f8; border-left: 5px solid #3a3f58; border-radius: 6px; padding: 1rem 1.2rem; margin: 1.2rem 0; }
  .tw-todo { background: #fff4e5; border: 2px dashed #d97706; border-radius: 6px; padding: 1rem 1.2rem; margin: 1.2rem 0; }
  .tw-box > :last-child, .tw-todo > :last-child { margin-bottom: 0; }
  .tw-table { overflow-x: auto; }
  .tw-table table { width: 100%; margin: 1rem 0; font-size: 0.88rem; }
  .tw-table th, .tw-table td { border-bottom: 1px solid #cfd4e2; padding: 0.35rem 0.5rem; }
  mjx-container[display="true"] { overflow-x: auto; overflow-y: hidden; }
</style>

For MAE 3270, I designed a non-ratcheting, 3/8 inch drive torque wrench rated for 600 in-lbf. I started from a baseline design that failed two requirements, then used hand calculations to choose a new material and handle size.

<div style="clear: both;"></div>

<div class="tw-box" markdown="1">
**Design requirements**

- Deflect at least 1 inch at the rated torque of 600 in-lbf
- Safety factor of 2 for yield or brittle failure ($$X_o$$)
- Safety factor of 2 for growth of an assumed 0.04 inch deep crack ($$X_K$$)
- Safety factor of 1.5 for fatigue under a fully reversed ±600 in-lbf for $$10^5$$ cycles ($$X_S$$)
- Consider cost, machinability, weight, recyclability and corrosion resistance
</div>

## Summary

<div class="tw-table" markdown="1">

| Hand calculation | Required | Baseline | My design |
|:--|:-:|:-:|:-:|
| Material | – | M42 steel | Custom 465 H950 |
| Handle h × b (in) | – | 0.45 × 0.50 | 0.3125 × 0.50 |
| Load point deflection (in) | ≥ 1 | 0.421 (fails) | **1.40** |
| Max handle stress (ksi) | – | 35.6 | 73.7 |
| Strength, $$X_o$$ | ≥ 2 | 10.4 | **3.24** |
| Crack growth, $$X_K$$ | ≥ 2 | 1.06 (fails) | **3.04** |
| Fatigue, $$X_S$$ | ≥ 1.5 | 4.22 | **1.68** |
| Handle weight (lb) | – | 1.04 | **0.71** |

</div>

## The Baseline Design

### Hand calculations

**Inputs:** torque M = 600 in-lbf, length L = 16 in, width h = 0.45 in (in the bending direction), thickness b = 0.50 in, E = 32 × 10⁶ psi, ultimate strength 370 ksi, fracture toughness 15 ksi√in, fatigue strength 150 ksi, crack depth a = 0.04 in.

I modeled the handle as a cantilever fixed at the drive. The hand force that produces the rated torque is:

$$P = \frac{M}{L} = \frac{600}{16} = 37.5 \text{ lbf}$$

The bending stress is largest at the drive, on the outer surface of the handle:

$$\sigma_{max} = \frac{6M}{bh^2} = \frac{6(600)}{(0.50)(0.45)^2} = \mathbf{35.56 \text{ ksi}}$$

The deflection uses the cantilever equation with an end load:

$$I = \frac{bh^3}{12} = 3.797 \times 10^{-3} \text{ in}^4$$

$$\delta = \frac{PL^3}{3EI} = \frac{(37.5)(16)^3}{3(32 \times 10^6)(3.797 \times 10^{-3})} = \mathbf{0.421 \text{ in}}$$

I treated the crack as a shallow edge crack, which has a geometry factor of 1.12:

$$K = 1.12\,\sigma\sqrt{\pi a} = 1.12(35.56)\sqrt{\pi(0.04)} = 14.1 \text{ ksi}\sqrt{\text{in}}$$

$$X_o = \frac{370}{35.56} = 10.4 \qquad X_K = \frac{15}{14.1} = 1.06 \qquad X_S = \frac{150}{35.56} = 4.22$$

The baseline fails the deflection requirement because it is too stiff. It also fails crack growth because M42 steel is strong but has low toughness.

### FEM results

I analyzed the baseline design in ANSYS Mechanical with a static structural model at the rated torque. The handle bends sideways, and the deflection increases from the drive to the loaded end.

**Load point deflection from FEM: 0.467 in**

<figure style="max-width: 700px; margin: 1.5rem auto; text-align: center;">
  <img src="{{ '/assets/images/torque-wrench/baseline-deformation.png' | relative_url }}"
       alt="ANSYS total deformation plot of the baseline torque wrench, with a maximum of 0.4667 inches at the loaded end"
       style="width: 100%; height: auto; border-radius: 8px;">
  <figcaption style="margin-top: 0.5rem; font-size: 0.9rem; color: #555;">
    Figure 1. Total deformation of the baseline design in ANSYS, in inches. The maximum is 0.4667 in at the loaded end. The outline shows the undeformed shape.
  </figcaption>
</figure>

**Maximum normal stress from FEM (anywhere): 96.2 ksi**

<figure style="max-width: 700px; margin: 1.5rem auto; text-align: center;">
  <img src="{{ '/assets/images/torque-wrench/baseline-normal-stress.png' | relative_url }}"
       alt="ANSYS plot of normal stress along the handle of the baseline torque wrench, from -81316 to 96156 psi"
       style="width: 100%; height: auto; border-radius: 8px;">
  <figcaption style="margin-top: 0.5rem; font-size: 0.9rem; color: #555;">
    Figure 2. Normal stress along the length of the handle (Z axis) for the baseline design, in psi. One side of the handle is in tension and the other is in compression. The maximum is 96,156 psi.
  </figcaption>
</figure>

The plot shows the expected bending pattern. One side of the handle is in tension, the opposite side is in compression, and the stress drops toward zero at the loaded end, where the bending moment is zero.

### How do the FEM and hand calculated stresses compare?

The maximum FEM stress is 96.2 ksi, which is **2.7 times the hand calculated value** of 35.56 ksi:

$$\frac{96.16}{35.56} = 2.7$$

The difference comes from what each method includes. The hand calculation only covers bending in a uniform handle. In the FEM model, the full load has to pass from the handle into the much smaller 3/8 inch square drive. This concentrates the stress at the sharp corner where the drive meets the handle. A sharp corner is a singular point in an elastic model, so the peak value depends on the mesh and keeps growing as the mesh is refined.

Because of this, the peak should not be compared directly with beam theory. The fair comparison is the stress on the side of the handle a short distance from the drive.

To make that comparison, I plotted the FEM normal stress along a path on the compression side of the handle, starting at the loaded end.

<figure style="max-width: 700px; margin: 1.5rem auto; text-align: center;">
  <img src="{{ '/assets/images/torque-wrench/baseline-path-stress.png' | relative_url }}"
       alt="ANSYS path on the side of the baseline handle and a graph of normal stress falling in a straight line to -34902 psi, then returning to zero past the drive"
       style="width: 100%; height: auto; border-radius: 8px;">
  <figcaption style="margin-top: 0.5rem; font-size: 0.9rem; color: #555;">
    Figure 3. Normal stress along a path on the side of the baseline handle. The graph shows stress in psi against distance from the loaded end in inches. The values are negative because this side is in compression.
  </figcaption>
</figure>

The largest handle stress on the path is **34.9 ksi**, only **1.8% lower than the hand calculation** of 35.56 ksi. This shows that beam theory works well for the handle, and that the 96.2 ksi maximum is a local effect at the drive. The stress returns to zero past the drive because that end of the handle carries no load.

### How do the FEM and hand calculated displacements compare?

Beam theory treats the handle as perfectly fixed at the drive. In the FEM model, the exposed 0.1 inch of the drive twists, and that rotation is multiplied by the 16 inch arm. With G = 12.4 × 10⁶ psi:

$$\theta L = \frac{T\ell}{0.141\,s^4 G}L = \frac{600(0.1)}{0.141(0.375)^4(12.4 \times 10^6)}(16) \approx 0.028 \text{ in}$$

This predicts a total of about 0.421 + 0.028 = 0.449 in. The FEM deflection is 0.467 in, which is **10.8% higher than the hand calculation**:

$$\frac{0.4667 - 0.4214}{0.4214} \times 100 = 10.8\%$$

Drive twist explains about 0.028 in of the 0.045 in difference. The remaining 0.017 in is likely from local deformation where the drive meets the handle, which beam theory does not include. Both methods show that the baseline fails the 1 inch deflection requirement.

## My Design

### Choosing the material

Writing stress and deflection in terms of the torque shows how to improve the design:

$$\sigma = \frac{6M}{bh^2} \qquad \delta = \frac{4ML^2}{Ebh^3}$$

Deflection grows with 1/h³ but stress only grows with 1/h², so a thinner handle is an efficient way to gain sensitivity. The limit is how much stress the material can carry. I kept L = 16 in and b = 0.50 in, and compared materials at h = 5/16 in. At that size the handle stress is 73.7 ksi for every material.

I also checked the 3/8 inch square drive, which carries the full torque in torsion. With side s = 0.375 in:

$$\tau_{max} = \frac{T}{0.208\,s^3} = \frac{600}{0.208(0.375)^3} = 54.7 \text{ ksi}$$

The von Mises stress in the drive is √3 × 54.7 = 94.7 ksi. This is the same for every design because the drive size is fixed.

<div class="tw-table" markdown="1">

| Material | δ (in) | $$X_o$$ | $$X_K$$ | $$X_S$$ | Drive $$X_o$$ |
|:--|:-:|:-:|:-:|:-:|:-:|
| *Required* | *≥ 1* | *≥ 2* | *≥ 2* | *≥ 1.5* | *≥ 2* |
| M42 steel | 1.26 | 5.0 | 0.51 ❌ | 2.0 | 3.9 |
| 17-4PH H900* | 1.41 | 2.5 | 1.64 ❌ | 1.2 ❌ | 1.9 ❌ |
| Ti-6Al-4V* | 2.44 | 1.7 ❌ | 2.4 | 1.0 ❌ | 1.4 ❌ |
| **Custom 465 H950** | **1.40** | **3.2** | **3.0** | **1.7** | **2.5** |

</div>

<small>*Approximate typical properties, used for screening only. Drive X<sub>o</sub> uses the 94.7 ksi von Mises stress.</small>

A wider handle would fix 17-4PH and titanium in the handle, but the drive size is fixed at 3/8 inch, so only a stronger material helps there. That is why I chose **Custom 465 stainless steel in the H950 condition**. The trade-off is that it is difficult to machine once it is hardened.

### Choosing the handle width

<div class="tw-table" markdown="1">

| h (in) | σ (ksi) | δ (in) | $$X_o$$ | $$X_K$$ | $$X_S$$ | Weight (lb) |
|:-:|:-:|:-:|:-:|:-:|:-:|:-:|
| 0.280 | 91.8 | 1.95 | 2.60 | 2.44 | 1.35 ❌ | 0.63 |
| 0.300 | 80.0 | 1.59 | 2.99 | 2.80 | 1.55 | 0.68 |
| **0.3125** | **73.7** | **1.40** | **3.24** | **3.04** | **1.68** | **0.71** |
| 0.330 | 66.1 | 1.19 | 3.61 | 3.39 | 1.87 | 0.75 |
| 0.350 | 58.8 | 0.999 ❌ | 4.07 | 3.81 | 2.11 | 0.79 |

</div>

With these material properties, fatigue is the governing limit. At h = 0.300 in the fatigue margin is only 3%, which the stress concentration at the head could use up. h = 5/16 in leaves 12% and is a standard size.

### Final hand calculations

$$\sigma_{max} = \frac{6(600)}{(0.50)(0.3125)^2} = \mathbf{73.7 \text{ ksi}}$$

$$\delta = \frac{4(600)(16)^2}{(28.7 \times 10^6)(0.50)(0.3125)^3} = \mathbf{1.40 \text{ in}}$$

$$K = 1.12(73.7)\sqrt{\pi(0.04)} = 29.3 \text{ ksi}\sqrt{\text{in}}$$

$$X_o = \frac{239}{73.7} = 3.24 \qquad X_K = \frac{89}{29.3} = 3.04 \qquad X_S = \frac{124}{73.7} = 1.68$$

I used yield strength for the strength safety factor because this steel is ductile. The sensitivity is 1.40 in / 600 in-lbf = 2.3 × 10⁻³ in per in-lbf, which is **3.3 times the baseline**.

**Checking the drive:** in pure torsion, the maximum normal stress in the drive equals the shear stress, 54.7 ksi. This gives a strength safety factor of 4.4 and a fatigue safety factor of 2.3. By the stricter von Mises measure (94.7 ksi), strength is 2.5 but fatigue is only 1.3. The drive size is set by the 3/8 inch standard, so improving this would take a larger root fillet, shot peening or a stronger steel.

The MATLAB script I used is [here]({{ '/assets/torque_wrench_design.m' | relative_url }}).

## Results

### 1. CAD model and dimensions

I modeled the design in Autodesk Fusion. The handle widens into a round head so that the 3/8 inch drive fits. I added R0.5 in fillets where the head meets the handle to reduce the stress concentration there, and I also filleted the base and vertical edges of the drive.

<figure style="max-width: 700px; margin: 1.5rem auto; text-align: center;">
  <a href="{{ '/assets/images/torque-wrench/cad-drawing-sheet.png' | relative_url }}">
  <img src="{{ '/assets/images/torque-wrench/cad-drawing.png' | relative_url }}"
       alt="Fusion drawing of the torque wrench with side and top views and dimensions in inches"
       style="width: 100%; height: auto; border-radius: 8px;"></a>
  <figcaption style="margin-top: 0.5rem; font-size: 0.9rem; color: #555;">
    Figure 4. Side and top views of my design from Autodesk Fusion, with dimensions in inches. Click to open the full drawing sheet.
  </figcaption>
</figure>

<div class="tw-table" markdown="1">

| Key dimension | Value (in) |
|:--|:-:|
| Center of drive to load, L | 16 |
| Overall length | 17 |
| Stub behind the center of the drive | 1 |
| Handle width, h | 0.3125 |
| Handle thickness, b | 0.50 |
| Head diameter | 0.75 |
| Head to handle fillets | R0.5 |
| Drive | 0.375 × 0.375, 0.5 tall |
| Clamped part of the drive | Top 0.4 |
| Drive vertical edge fillets | R0.05 |
| Drive base fillet | R0.03 |

</div>

<figure style="max-width: 700px; margin: 1.5rem auto; text-align: center;">
  <img src="{{ '/assets/images/torque-wrench/cad-views.png' | relative_url }}"
       alt="Isometric view of the torque wrench CAD model with a close-up of the head and drive"
       style="width: 100%; height: auto; border-radius: 8px;">
  <figcaption style="margin-top: 0.5rem; font-size: 0.9rem; color: #555;">
    Figure 5. CAD model of my design in Autodesk Fusion, with a close-up of the round head and the filleted drive.
  </figcaption>
</figure>

The short stub behind the drive carries no load, so it does not affect the handle's deflection at the load point. The model ends where the load is applied, 16 in from the center of the drive. A real wrench would extend past this point so the user has room to grip it.

### 2. Material

Custom 465 is a martensitic, age-hardenable stainless steel. H950 means it is aged at 950 °F.

<div class="tw-table" markdown="1">

| Property | Value | Source |
|:--|:--|:--|
| Yield strength | 239 ksi | Data sheet [1]; Granta gives 223 to 242 [5] |
| Ultimate strength | 254 ksi | Data sheet [1] |
| Fracture toughness | 89 ksi√in | Data sheet [1]; Granta gives 61.4 to 75.1 [5] |
| Density | 0.283 lb/in³ | Data sheet [1]; Granta gives 0.280 to 0.286 [5] |
| Young's modulus | 28.7 × 10⁶ psi | Granta gives 28.1 to 29.5 [5] |
| Poisson's ratio | 0.30 | Typical value; Granta gives 0.274 to 0.286 [5] |
| Fatigue strength, 10⁵ cycles, R = −1 | 124 ksi | Estimate; Granta gives 124 to 150 [5] |

</div>

I estimated the fatigue strength from the ultimate strength, using a straight line on log-log axes from 0.75 × 254 = 190.5 ksi at 10³ cycles to 100 ksi at 10⁶ cycles, the usual limit for steels above 200 ksi [3, 4]. Granta's fatigue strength model gives 124 to 150 ksi for the same conditions, so my estimate matches the low end of its range.

The Poisson's ratio I used is slightly above Granta's range. This has almost no effect on the results, because bending of the handle depends on Young's modulus.

### 3. Loads and boundary conditions

I exported the CAD model from Fusion as a STEP file and analyzed it in ANSYS Mechanical as a static structural problem. The drive is split into two bodies, so that only its top 0.4 in can be clamped. In this model, the handle runs along X, its 0.3125 in width is along Y, and the drive points along Z.

1. **Material:** I modeled the steel as linear elastic and isotropic, with E = 28.7 × 10⁶ psi and a Poisson's ratio of 0.30.
2. **Mesh:** I used an element size of 0.1 in for the handle and a finer 0.05 in for the drive, where the stress changes quickly.
3. **Support:** I set the X, Y and Z displacements to zero on the outer faces of the top 0.4 in of the drive. This represents the drive held in a socket.
4. **Load:** I applied a 37.5 lbf force in the Y direction on the end face of the handle, 16 in from the center of the drive. This gives the rated torque, 37.5 × 16 = 600 in-lbf.
5. **Results:** The outputs are the total deformation and the normal stress along the length of the handle (X axis).

<figure style="max-width: 700px; margin: 1.5rem auto; text-align: center;">
  <img src="{{ '/assets/images/torque-wrench/design-setup.png' | relative_url }}"
       alt="ANSYS model showing the zero displacement support on the top of the drive, labeled A, and the 37.5 lbf force on the end of the handle, labeled B"
       style="width: 100%; height: auto; border-radius: 8px;">
  <figcaption style="margin-top: 0.5rem; font-size: 0.9rem; color: #555;">
    Figure 6. Loads and boundary conditions in ANSYS. A: zero displacement on the top 0.4 in of the drive. B: 37.5 lbf force in the Y direction on the end face of the handle.
  </figcaption>
</figure>

**Checking the setup:** the reaction moment at the support should balance the applied torque. ANSYS gives 600 in-lbf about the axis of the drive (Z), which matches the rated torque of 37.5 × 16 = 600 in-lbf.

There is also a small moment of 20.6 in-lbf about the handle's axis (X). This is because the force acts at the middle of the handle's thickness, 0.55 in below the middle of the clamped part of the drive: 37.5 × 0.55 = 20.6 in-lbf.

### 4. Stress contour

<figure style="max-width: 700px; margin: 1.5rem auto; text-align: center;">
  <img src="{{ '/assets/images/torque-wrench/design-normal-stress.png' | relative_url }}"
       alt="ANSYS plot of normal stress along the handle of my torque wrench design, from -75824 to 76169 psi"
       style="width: 100%; height: auto; border-radius: 8px;">
  <figcaption style="margin-top: 0.5rem; font-size: 0.9rem; color: #555;">
    Figure 7. Normal stress along the length of the handle (X axis) for my design, in psi. The maximum is 76,169 psi in tension and the minimum is -75,824 psi in compression.
  </figcaption>
</figure>

As in the baseline, one side of the handle is in tension and the other is in compression. The maximum and minimum are on opposite sides of the handle, just past the head fillet, and the stress drops toward zero at the loaded end. The round head and the stub behind the drive carry much less stress.

### 5. FEM summary

**Maximum normal stress from FEM (anywhere): 76.2 ksi**

**Load point deflection from FEM: 1.37 in**

#### Deflection

<figure style="max-width: 700px; margin: 1.5rem auto; text-align: center;">
  <img src="{{ '/assets/images/torque-wrench/design-deformation.png' | relative_url }}"
       alt="ANSYS total deformation plot of my torque wrench design, with a maximum of 1.3678 inches at the loaded end"
       style="width: 100%; height: auto; border-radius: 8px;">
  <figcaption style="margin-top: 0.5rem; font-size: 0.9rem; color: #555;">
    Figure 8. Total deformation of my design in ANSYS, in inches. The maximum is 1.3678 in at the loaded end. The outline shows the undeformed shape.
  </figcaption>
</figure>

<div class="tw-table" markdown="1">

| Load point deflection | Hand (in) | FEM (in) | FEM vs. hand |
|:--|:-:|:-:|:-:|
| Baseline | 0.421 | 0.467 | 10.8% higher |
| My design | 1.40 | 1.37 | 2.5% lower |
| **My design vs. baseline** | **3.3 times** | **2.9 times** | |

</div>

My design meets the 1 inch requirement in both the hand calculation and the FEM model, while the baseline fails in both.

The baseline deflects more in FEM than by hand, but my design deflects slightly less. The hand calculation assumes a uniform handle all the way to the center of the drive. In my design, the round head is much wider than the handle, so the section next to the drive, where the bending moment is largest, is stiffer than the calculation assumes. This outweighs the extra deflection from the twist of the drive.

#### Normal stress

<div class="tw-table" markdown="1">

| Maximum normal stress | Hand (ksi) | FEM (ksi) | FEM vs. hand |
|:--|:-:|:-:|:-:|
| Baseline | 35.6 | 96.2 | 2.7 times |
| My design | 73.7 | 76.2 | 3.3% higher |

</div>

In the baseline, the maximum stress was at the sharp corner where the drive meets the handle, so it was much higher than the hand calculation. In my design, the fillets on the drive and the wider head spread the load out. The maximum is now in the handle, where beam theory applies, so the two methods agree closely. The FEM stress is slightly higher because of a small stress concentration where the head fillet meets the handle.

My handle carries about twice the stress of the baseline handle by design, because a thinner handle deflects more. Even so, the maximum stress anywhere in the FEM model is 21% lower than in the baseline.

To compare the two methods along the whole handle, I plotted the FEM normal stress along a path on the tension side, at mid-thickness, starting at the loaded end.

<figure style="max-width: 700px; margin: 1.5rem auto; text-align: center;">
  <img src="{{ '/assets/images/torque-wrench/design-path-stress.png' | relative_url }}"
       alt="ANSYS path on the side of the handle and a graph of normal stress rising in a straight line to 70134 psi, then dropping at the head"
       style="width: 100%; height: auto; border-radius: 8px;">
  <figcaption style="margin-top: 0.5rem; font-size: 0.9rem; color: #555;">
    Figure 9. Normal stress along a path on the side of the handle. The graph shows stress in psi against distance from the load in inches.
  </figcaption>
</figure>

Beam theory predicts a straight line, because the bending moment grows with the distance x from the load:

$$\sigma(x) = \frac{6Px}{bh^2} = \frac{6(37.5)\,x}{(0.50)(0.3125)^2} = 4608\,x \text{ psi}$$

<div class="tw-table" markdown="1">

| Distance from load, x (in) | Hand (psi) | FEM (psi) | Difference |
|:-:|:-:|:-:|:-:|
| 1.04 | 4,775 | 4,776 | < 0.1% |
| 5.18 | 23,877 | 23,878 | < 0.1% |
| 15.2 | 70,042 | 70,134 | 0.1% |

</div>

The two methods agree within about 0.1% at these points. The stress then drops sharply because the path enters the round head, which is wider and carries the load with much less stress. The overall maximum of 76.2 ksi is slightly higher than the 70.1 ksi on this graph because it is at the edge of the head fillet, between two of the points on the path.

#### Safety factors from the FEM stress

<div class="tw-table" markdown="1">

| Safety factor | Required | Hand | FEM |
|:--|:-:|:-:|:-:|
| Strength, $$X_o$$ = 239 / 76.2 | ≥ 2 | 3.24 | **3.14** |
| Crack growth, $$X_K$$ = 89 / 30.2 | ≥ 2 | 3.04 | **2.94** |
| Fatigue, $$X_S$$ = 124 / 76.2 | ≥ 1.5 | 1.68 | **1.63** |

</div>

All three safety factors meet the requirements.

**Checking against Granta's lowest values:** the supplier's yield strength and fracture toughness are higher than the low end of Granta's ranges, so I repeated the check with Granta's minimum values.

<div class="tw-table" markdown="1">

| Safety factor | Granta minimum | Required | FEM |
|:--|:-:|:-:|:-:|
| Strength, $$X_o$$ | 223 ksi | ≥ 2 | **2.93** |
| Crack growth, $$X_K$$ | 61.4 ksi√in | ≥ 2 | **2.03** |
| Fatigue, $$X_S$$ | 124 ksi | ≥ 1.5 | **1.63** |

</div>

The design still passes, but crack growth now has the smallest margin. This also supports my choice of h = 0.3125 in. At h = 0.300 in, the crack growth safety factor with Granta's minimum toughness would be only 1.93 from the hand calculation, which is below the requirement.

### 6. Weight, cost and environment

- **Weight:** about 0.81 lb for the whole part, including the head, drive and stub. The 16 inch handle section is 0.71 lb, compared with 1.04 lb for the baseline.
- **Material cost:** about **$3.12**. Granta lists Custom 465 H950 at $3.63 to $4.08 per lb [5], so 0.81 lb costs $2.94 to $3.30. This is about half the $6.26 material cost of the baseline.
- **Corrosion resistance:** Granta rates it excellent in both fresh and salt water [5], and the supplier describes it as close to Type 304 stainless [2].
- **Machinability:** difficult in the hardened H950 condition. Granta lists a machining speed of only 22 surface feet per minute and a hardness of 47 to 53 HRC [5]. It would be easier to machine in the softer annealed condition and then age at 950 °F.
- **Recyclability:** Granta lists it as recyclable, with a recycled fraction of 38% in current supply. It is not listed as functionally recyclable, so it would likely be recycled into a lower grade material [5].

Machinability is the main drawback of this material. Its low material cost and corrosion resistance are advantages.

## Reflection

**What other environmental, economic, safety or aesthetic factors would you consider in a design that you were going to manufacture and sell?**

I would consider adding a cover to the handle so that it is more comfortable to hold. My current design is a bare rectangular steel bar, so a cover would make it easier for the user to grip while applying the load.

**What additional information, knowledge and skills would you need to acquire to fully design, cost and manufacture such a torque wrench?**

I would need to know how machinable this torque wrench is and what the lead time would be, so that I could plan the manufacturing timeline.

**Beyond Google searching and AI queries, and if your job depended on it, how would you go about acquiring the requisite knowledge and skills and where might you find needed information?**

I would ask the machine shop engineers at my company. They work with these materials and processes directly, so they could tell me how difficult the design is to machine and how long it would take to make.

**Why do you think that lifelong learning is essential for engineers? How do you envision yourself approaching continuous learning throughout your career?**

Engineers need to keep learning because people specialize in different areas of engineering. Learning new skills outside my own area will broaden my views and help me consider parts of a design that I might otherwise overlook.

I also think it is important to reflect on past decisions to make sure I made the best one possible and, if I did not, to figure out how to improve it. Throughout my career, I plan to keep reflecting on my decision-making skills and to ask more experienced engineers about how they make their decisions.

## Sources

[1] United Performance Metals, [Custom 465 data sheet](https://www.upmet.com/sites/default/files/datasheets/custom-465.pdf).

[2] Carpenter Technology, [Custom 465 Advanced Stainless](https://www.carpentertechnology.com/blog/custom-465).

[3] Iowa State University, [ME 325 Lecture 24](https://www.engineering.iastate.edu/~gkstarns/me325/lecture24.pdf).

[4] Iowa State University, [ME 325 Lecture 23](https://www.engineering.iastate.edu/~gkstarns/me325/lecture23.PDF).

[5] Granta EduPack 2026 R1, Level 3, *Stainless steel, martensitic, Custom 465, H950*.
