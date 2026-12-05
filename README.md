# CarpetXUtils

**This repository is retired and no longer maintained.** Its code has moved to [UtilForge](https://github.com/lwJi/UtilForge), where it lives in three thorns: `CFormX`, `FiniteDiffX` and `TestFiniteDiffX`. Use those instead; nothing here will be updated.

| In this repository | In UtilForge |
|---|---|
| Thorn `CXUtils`, header `cx_powerinline.hxx` (`Power`) | Thorn `CFormX`, header `cformx.hxx` |
| Thorn `CXUtils`, headers `cx_utils.hxx`, `cx_derivsGF3D5.hxx`, `cx_derivsinline.hxx` and `cx_dissinline.hxx` | Thorn `FiniteDiffX`, headers `finitediffx_gf3d5factory.hxx`, `finitediffx_derivsGF3D5.hxx`, `finitediffx_derivsinline.hxx` and `finitediffx_dissinline.hxx` |
| Thorn `TestCXUtils` | Thorn `TestFiniteDiffX` |

The capability and the C++ namespace of each new thorn carry the thorn's name. `REQUIRES CXUtils` becomes `REQUIRES CFormX FiniteDiffX`, and `namespace CXUtils` is split into `CFormX` (`Power`) and `FiniteDiffX` (everything else).
