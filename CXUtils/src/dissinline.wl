(* ::Package:: *)

(* dissinline.wl *)

(* (c) Liwei Ji, 02/2025 *)

(******************)
(* Configurations *)
(******************)

Needs["xAct`xCoba`", FileNameJoin[{Environment["GENERATO"], "src/Generato.wl"}]]

SetVerbose[False];

SetPrintDate[False];


(******************)
(* Print to Files *)
(******************)

Generate["CarpetXGPU", "dissinline.hxx", {
  "#include <loop_device.hxx>",
  "",
  "#include <array>",
  "#include <cmath>",
  "",
  "#include \"derivsinline.hxx\"",
  "",
  "namespace CXUtils {",
  "using namespace Arith;",
  "using namespace Loop;",
  "",
  "template <int deriv_order, typename T>",
  "CCTK_DEVICE CCTK_HOST CCTK_ATTRIBUTE_ALWAYS_INLINE inline T",
  "calc_diss(const GF3D2layout &layout, const T *gf, int i, int j, int k,",
  "          const std::array<T, 3> &invDx) {",
  "  constexpr int diss_order = deriv_order + 2;",
  "  constexpr int sign = diss_order % 4 == 0 ? -1 : +1;",
  Table[
    {
      If[aOrd == 2, "  ", "  } else "]
        <> "if constexpr (deriv_order == " <> ToString[aOrd] <>") {",
      "    return sign / T(pown(2, deriv_order + 2)) *",
      "           (diss_" <>  ToString[aOrd + 2] <> "_o" <> ToString[aOrd + 2]
                             <> "<1>(layout, gf, i, j, k, invDx) +",
      "            diss_" <>  ToString[aOrd + 2] <> "_o" <> ToString[aOrd + 2]
                             <> "<2>(layout, gf, i, j, k, invDx) +",
      "            diss_" <>  ToString[aOrd + 2] <> "_o" <> ToString[aOrd + 2]
                             <> "<3>(layout, gf, i, j, k, invDx));"
    },
    {aOrd, 2, 8, 2}
  ],
  "  } else {",
  "    assert(0);",
  "  }",
  "}",
  "",

  "} // namespace CXUtils"
}];
