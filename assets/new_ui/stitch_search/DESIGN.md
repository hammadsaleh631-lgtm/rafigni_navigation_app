# Design System Specification: The Kinetic Oasis

## 1. Overview & Creative North Star
**The Creative North Star: "The Modern Nomad’s Digital Canvas"**

This design system rejects the clinical coldness of modern SaaS templates in favor of a "Kinetic Oasis"—a high-energy, editorial-first experience that feels like a premium travel journal crossed with a high-end concierge app. We move beyond "standard" UI by embracing **intentional asymmetry**, **layered translucency**, and **cultural geometry**. 

To break the "template" look, designers must prioritize breathing room over density. Instead of rigid grids, elements should feel like they are floating over a shifting desert landscape. Use the contrast between the bold, architectural lines of the typography and the soft, organic curves of the containers to create a visual rhythm that is both youthful and authoritative.

---

## 2. Color & Surface Philosophy
The palette is inspired by the vibrant transition from the Algerian coast to the deep Sahara. It is designed to feel "lit from within" through the use of mesh gradients and tonal layering.

### The "No-Line" Rule
**Explicit Instruction:** Prohibit the use of 1px solid borders for sectioning or containment. Boundaries must be defined solely through:
1.  **Tonal Shifts:** A `surface-container-low` card sitting on a `surface` background.
2.  **Soft Shadows:** Diffused, colored shadows that imply elevation without a hard edge.
3.  **Material Shifts:** Moving from an opaque surface to a glassmorphic element.

### Surface Hierarchy & Nesting
Treat the UI as a series of physical layers—like stacked sheets of frosted glass.
- **Base Level:** `surface` (#f7f6f5) with a subtle mesh gradient overlay.
- **Sectioning:** Use `surface-container` tiers to define priority. An inner container (e.g., a search bar) should use a `surface-container-highest` (#dcdddc) to "recede" or a `surface-container-lowest` (#ffffff) to "pop" forward.

### The "Glass & Gradient" Rule
Standard primary buttons are forbidden. Use the **Golden Sahara Gradient** (#F4A261 to #FFD166) or **Mediterranean Blue** (#2EC4B6 to #3A86FF) for high-impact CTAs. For floating headers or navigation bars, use **Glassmorphism**: 
- Background: `surface` at 70% opacity.
- Backdrop Blur: `20px` to `40px`.
- Edge: A "Ghost Border" (see Elevation section).

---

## 3. Typography: The Editorial Voice
We use a high-contrast type scale to create an authoritative, premium feel.

*   **Headlines (Plus Jakarta Sans):** These are our architectural anchors. Use `display-lg` and `headline-lg` with tight letter-spacing (-2%) to create a "bold editorial" look. Do not be afraid of massive scale—large titles should drive the layout's energy.
*   **Body & Labels (Manrope):** Chosen for its technical precision and high legibility at small sizes. Manrope balances the expressive nature of Plus Jakarta Sans with a "trustworthy" and "functional" tone.

**Key Rule:** Typography should never feel crowded. Use the `16` (5.5rem) or `20` (7rem) spacing tokens to separate major headline groups from body content.

---

## 4. Elevation & Depth
Depth in this system is organic, not mechanical.

### The Layering Principle
Stacking tokens is the primary method of creating hierarchy. 
- **Tier 1:** `surface` (The Desert Floor).
- **Tier 2:** `surface-container-low` (Secondary content blocks).
- **Tier 3:** `surface-container-lowest` (Interactive cards/Active states).

### Ambient Shadows
For floating elements (like a FAB or a premium card), shadows must be **extra-diffused**:
- **Blur:** `32px` to `64px`.
- **Opacity:** 4%–8%.
- **Tint:** Instead of black, use a 10% opacity version of the `primary` (#8a4b11) or `secondary` (#29664c) color to mimic the way light reflects off sand or water.

### The "Ghost Border" Fallback
If accessibility requires a container edge, use a **Ghost Border**:
- Token: `outline-variant` (#adadac).
- Opacity: **15% max**.
- Width: `1.5px` (slightly thicker but softer).

---

## 5. Components & Signature Patterns

### Cards (The "Sahara Slab")
- **Radius:** Always `lg` (2.0rem / 32px) for a soft, premium feel.
- **Style:** Light glassmorphism (surface at 80% + blur) or `surface-container-lowest`.
- **Constraint:** Strictly no dividers. Use `3` (1rem) or `4` (1.4rem) spacing to separate internal card content.

### Buttons (The "Energy Capsule")
- **Primary:** Golden Sahara Gradient with a soft `primary-container` shadow.
- **Secondary:** `secondary-container` (#b1f0ce) with `on-secondary-container` (#1d5c42) text.
- **Shape:** `full` (9999px) roundedness to contrast with the `lg` card corners.

### Cultural Geometry Overlays
Modernized Algerian patterns should be used as "ghost patterns" (2%–4% opacity) inside `surface-container` elements or as a masking layer on top of `primary` gradients. They should feel like a watermark, not a foreground decoration.

### Input Fields
- **Background:** `surface-container-high` (#e2e2e1).
- **State:** On focus, the background transitions to `surface-container-lowest` (#ffffff) with a Mediterranean Blue "Ghost Border."

---

## 6. Do’s and Don’ts

### Do:
- **Do** use asymmetrical margins (e.g., more padding on the left than the right in a hero section) to create a custom, high-end editorial feel.
- **Do** use the Mediterranean Blue gradient for "Success" or "Trust" moments instead of standard green.
- **Do** allow typography to overlap the edges of images or patterns slightly to create depth.

### Don’t:
- **Don’t** use a flat #FFFFFF background. Always use the `surface` token with a mesh gradient.
- **Don’t** use 1px solid, high-contrast dividers between list items. Use vertical white space (`spacing-3` or `spacing-4`).
- **Don’t** use standard Material shadows. Shadows must always be tinted and highly diffused.
- **Don’t** use a border-radius smaller than `md` (1.5rem) for any main container. We are soft, not sharp.