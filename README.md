<div align="center">

<img src="./assets/nexyra-orbit.gif" alt="Nexyra animated banner. Build bold. Stay in control. Security, creativity and performance." width="100%" />

### SOFTWARE THAT WORKS FOR YOU. NOT THE OTHER WAY AROUND.

**We build native desktop tools for private access, independent work, and more capable creative workflows.**

[**Explore the apps ↓**](#built-at-nexyra) · [**How we build ↓**](#the-nexyra-approach) · [**Measured performance ↓**](#real-numbers-no-magic) · [**Browse the source ↗**](https://github.com/nexyra-builds?tab=repositories)

</div>

---

## BUILT AT NEXYRA

Three distinct applications. One idea: **you should be able to do important work on your own computer, with tools you understand and control.**

<a href="https://github.com/nexyra-builds/nexyra-desktop-authenticator"><img src="./assets/auth-signal.gif" alt="Nexyra Authenticator — offline verification codes and encrypted backups" width="100%" /></a>

### 01 / NEXYRA AUTHENTICATOR

**A home for the sign-in codes you use every day.**

Use standard time-based authentication codes without reaching for your phone. Import a QR code or setup key, unlock locally, and view the current code—even without an internet connection.

**WHAT IT HELPS YOU DO:** Offline verification codes · Multiple accounts · Local encrypted vault · Portable encrypted backup. Optional device protection (hardware encryption backed by TPM 2.0 or Enclave on MacOS) depends on hardware and platform.

**[Explore Authenticator →](https://github.com/nexyra-builds/nexyra-desktop-authenticator)**

<br />

<a href="https://github.com/nexyra-builds/passw-mgr"><img src="./assets/passw-signal.gif" alt="Nexyra Passw — generate, save, copy and rotate passwords locally" width="100%" /></a>

### 02 / NEXYRA PASSW

**Strong passwords. Less friction. No account required.**

Generate a unique password, save it in a local encrypted vault, retrieve it without exposing it on screen, or stage a replacement when it's time to rotate. The setup flow includes backup and optional device protection (hardware encryption by TPM 2.0 or Enclave on MacOS).

**WHAT IT HELPS YOU DO:** Generate · Save · Copy · Rotate · Delete · Recover. Passw and Authenticator keep separate vaults and encryption material.

> [!IMPORTANT]
> Passw is a **security-sensitive development preview**, not an independently audited password manager. Review its current build and validation status before putting important credentials in it.

**[Explore Passw →](https://github.com/nexyra-builds/passw-mgr)**

<br />

<a href="https://github.com/nexyra-builds/content-creator"><img src="./assets/creator-signal.gif" alt="Nexyra Content Creator Pro — creative workspace with project handling and device-aware media analysis" width="100%" /></a>

### 03 / NEXYRA CONTENT CREATOR PRO

**A creative workspace that pays attention to your machine.**

A native Rust desktop project for importing media, inspecting sampled motion and audio, recovering moved source files, and creating portable project snapshots. Its performance controls let you choose CPU and memory budgets and explore eligible acceleration.

**WORKING IN THE DEVELOPMENT BUILD:** Media inspection and sampled analysis · Named local projects · Relinking · Portable snapshots · Performance tuning.

**ON THE ROADMAP:** Interactive playback, timeline editing, recording, speech tools, and finished export. These are **not** presented as completed features.

**[Explore Content Creator Pro →](https://github.com/nexyra-builds/content-creator)** · [**Performance notes →**](https://github.com/nexyra-builds/content-creator/blob/main/docs/PERFORMANCE.md)

---

## THE NEXYRA APPROACH

| YOU SHOULD HAVE… | SO WE BUILD FOR… |
| :--- | :--- |
| **Control** | Your files and core workflows stay on your computer wherever practical. |
| **Clarity** | Straightforward everyday actions; technical details available when you want them. |
| **Resilience** | Local backups, explicit recovery, and careful handling of interrupted work. |
| **Performance** | Workloads that measure actual hardware capability before choosing how to run. |
| **Choice** | Windows, Linux, and Apple Silicon macOS targets where supported by each project. |
| **Transparency** | Honest distinctions among implemented code, measured results, and work still planned. |

<details>
<summary><strong>HOW THE PRODUCTS STAY INDEPENDENT</strong></summary>
<br />

Nexyra Passw and Nexyra Authenticator are separate applications: **no shared vault, keys, backups, or sign-in state**. Hardware-assisted protection is optional and product-specific; it is not a guarantee that every installed device uses hardware-backed encryption. The normal desktop threat model still applies: an infected or compromised unlocked computer can expose secrets.

</details>

## REAL NUMBERS, NO MAGIC

**Content Creator Pro has measured development results**, but sampled media analysis is not the same as full-frame video editing or export. Here is the context behind one local Linux test:

| DEVELOPMENT OBSERVATION | MEASUREMENT | WHAT WAS TESTED |
| :--- | ---: | :--- |
| HD sampled media request | **357 ms** | 9-second 1080p reference, 36 sampled frames |
| Repeated cached HD lookup | **276 μs** | Same process, lookup after header inspection |
| UHD CPU-only request | **1.685 s** | Separate 9-second 4K reference at reduced CPU/RAM budgets |

These are **individual observations on development fixtures**, not benchmarks across machines, promises about export time, or directly comparable speedups. Decode, capture, playback and delivery have different performance requirements. [**Read the build record →**](https://github.com/nexyra-builds/content-creator/blob/main/docs/BUILD_RECORD.md)

<details>
<summary><strong>WHAT IS DEVICE-AWARE ANALYSIS?</strong></summary>
<br />

The current analysis stage checks available CPU and memory, applies user-selected budgets, and may test eligible acceleration for one specific scene-scoring operation. It compares that operation against a CPU path and can fall back if the device is unsuitable. This does **not** mean the entire editor is GPU-accelerated, or that video recording and export are complete. [Technical scope](https://github.com/nexyra-builds/content-creator/blob/main/docs/ACCELERATORS.md).

</details>

---

<div align="center">

### BUILD OPENLY. MEASURE HONESTLY. KEEP MOVING.

Have an idea, a bug report, or a question about a project? Start in the relevant repository.

[**AUTHENTICATOR ↗**](https://github.com/nexyra-builds/nexyra-desktop-authenticator) &nbsp;·&nbsp; [**PASSW ↗**](https://github.com/nexyra-builds/passw-mgr) &nbsp;·&nbsp; [**CONTENT CREATOR PRO ↗**](https://github.com/nexyra-builds/content-creator)

<img src="./assets/nexyra-wordmark.svg" alt="Nexyra" width="205" />

<sub>DESKTOP-FIRST · RUST · PRIVATE BY DESIGN</sub>

</div>
