import Tax.Section11
import Tax.Generated.USC000
import Tax.Generated.USC001
import Tax.Generated.USC002
import Tax.Generated.USC003
import Tax.Generated.USC004
import Tax.Generated.USC005
import Tax.Generated.USC006
import Tax.Generated.USC007
import Tax.Generated.USC008
import Tax.Generated.USC009
import Tax.Generated.USC010
import Tax.Generated.USC011
import Tax.Generated.USC012
import Tax.Generated.USC013
import Tax.Generated.USC014
import Tax.Generated.USC015
import Tax.Generated.USC016
import Tax.Generated.USC017
import Tax.Generated.USC018
import Tax.Generated.USC019
import Tax.Generated.USC020
import Tax.Generated.USC021
import Tax.Generated.USC022
import Tax.Generated.USC023
import Tax.Generated.USC024
import Tax.Generated.USC025
import Tax.Generated.USC026
import Tax.Generated.USC027
import Tax.Generated.USC028
import Tax.Generated.USC029
import Tax.Generated.USC030
import Tax.Generated.USC031
import Tax.Generated.USC032
import Tax.Generated.USC033
import Tax.Generated.USC034
import Tax.Generated.USC035
import Tax.Generated.USC036
import Tax.Generated.USC037
import Tax.Generated.USC038
import Tax.Generated.USC039
import Tax.Generated.USC040
import Tax.Generated.USC041
import Tax.Generated.USC042
import Tax.Generated.USC043
import Tax.Generated.USC044
import Tax.Generated.USC045
import Tax.Generated.USC046
import Tax.Generated.USC047
import Tax.Generated.USC048
import Tax.Generated.USC049
import Tax.Generated.USC050
import Tax.Generated.USC051
import Tax.Generated.USC052
import Tax.Generated.USC053
import Tax.Generated.USC054
import Tax.Generated.USC055
import Tax.Generated.USC056
import Tax.Generated.USC057
import Tax.Generated.USC058
import Tax.Generated.USC059
import Tax.Generated.USC060
import Tax.Generated.USC061
import Tax.Generated.USC062
import Tax.Generated.USC063
import Tax.Generated.USC064
import Tax.Generated.USC065
import Tax.Generated.USC066
import Tax.Generated.USC067
import Tax.Generated.USC068
import Tax.Generated.USC069
import Tax.Generated.USC070
import Tax.Generated.USC071
import Tax.Generated.USC072
import Tax.Generated.USC073
import Tax.Generated.USC074
import Tax.Generated.USC075
import Tax.Generated.USC076
import Tax.Generated.CFR000
import Tax.Generated.CFR001
import Tax.Generated.CFR002
import Tax.Generated.CFR003
import Tax.Generated.CFR004
import Tax.Generated.CFR005
import Tax.Generated.CFR006
import Tax.Generated.CFR007
import Tax.Generated.CFR008
import Tax.Generated.Lookup000
import Tax.Generated.Lookup001
import Tax.Generated.Lookup002
import Tax.Generated.Lookup003
import Tax.Generated.Lookup004
import Tax.Generated.Lookup005
import Tax.Generated.Lookup006
import Tax.Generated.Lookup007
import Tax.Generated.Lookup008
import Tax.Generated.Lookup009
import Tax.Generated.Lookup010
import Tax.Generated.Lookup011
import Tax.Generated.Lookup012
import Tax.Generated.Lookup013
import Tax.Generated.Lookup014
import Tax.Generated.Lookup015
import Tax.Generated.Lookup016
import Tax.Generated.Lookup017
import Tax.Generated.Lookup018
import Tax.Generated.Lookup019
import Tax.Generated.Lookup020
import Tax.Generated.Lookup021
import Tax.Generated.Lookup022
import Tax.Generated.Lookup023
import Tax.Generated.Lookup024
import Tax.Generated.Lookup025
import Tax.Generated.Lookup026
import Tax.Generated.Lookup027
import Tax.Generated.Lookup028
import Tax.Generated.Lookup029
import Tax.Generated.Lookup030
import Tax.Generated.Lookup031
import Tax.Generated.Lookup032
import Tax.Generated.Lookup033
import Tax.Generated.Lookup034
import Tax.Generated.Lookup035
import Tax.Generated.Lookup036
import Tax.Generated.Lookup037
import Tax.Generated.Lookup038
import Tax.Generated.Lookup039
import Tax.Generated.Lookup040
import Tax.Generated.Lookup041
import Tax.Generated.Lookup042
import Tax.Generated.Lookup043
import Tax.Generated.Lookup044
import Tax.Generated.Lookup045
import Tax.Generated.Lookup046
import Tax.Generated.Lookup047
import Tax.Generated.Lookup048
import Tax.Generated.Lookup049
import Tax.Generated.Lookup050
import Tax.Generated.Lookup051
import Tax.Generated.Lookup052
import Tax.Generated.Lookup053
import Tax.Generated.Lookup054
import Tax.Generated.Lookup055
import Tax.Generated.Lookup056
import Tax.Generated.Lookup057
import Tax.Generated.Lookup058
import Tax.Generated.Lookup059
import Tax.Generated.Lookup060
import Tax.Generated.Lookup061
import Tax.Generated.Lookup062
import Tax.Generated.Lookup063
import Tax.Generated.Lookup064
import Tax.Generated.Lookup065
import Tax.Generated.Lookup066
import Tax.Generated.Lookup067
import Tax.Generated.Lookup068
import Tax.Generated.Lookup069
import Tax.Generated.Lookup070
import Tax.Generated.Lookup071
import Tax.Generated.Lookup072
import Tax.Generated.Lookup073
import Tax.Generated.Lookup074
import Tax.Generated.Lookup075
import Tax.Generated.Lookup076
import Tax.Generated.Lookup077
import Tax.Generated.Lookup078
import Tax.Generated.Lookup079
import Tax.Generated.Lookup080
import Tax.Generated.Lookup081
import Tax.Generated.Lookup082
import Tax.Generated.Lookup083
import Tax.Generated.Lookup084
import Tax.Generated.Lookup085
import Tax.Generated.Lookup086
import Tax.Generated.Lookup087

set_option autoImplicit false
set_option maxRecDepth 6000
set_option maxHeartbeats 10000000

namespace Tax.Snapshot

def statutelllll : Outline := .join uscPart0 uscPart1
theorem statutelllll_ok : WellFormed false statutelllll 1 1537 ⟨1536,33,5,1492,0,1⟩ :=
  .join uscPart0_ok uscPart1_ok
def statutellllr : Outline := .join uscPart2 uscPart3
theorem statutellllr_ok : WellFormed false statutellllr 1537 3073 ⟨1536,14,2,1521,0,0⟩ :=
  .join uscPart2_ok uscPart3_ok
def statutellll : Outline := .join statutelllll statutellllr
theorem statutellll_ok : WellFormed false statutellll 1 3073 ⟨3072,47,7,3013,0,1⟩ :=
  .join statutelllll_ok statutellllr_ok
def statutelllrl : Outline := .join uscPart4 uscPart5
theorem statutelllrl_ok : WellFormed false statutelllrl 3073 4609 ⟨1536,33,9,1503,0,0⟩ :=
  .join uscPart4_ok uscPart5_ok
def statutelllrrr : Outline := .join uscPart7 uscPart8
theorem statutelllrrr_ok : WellFormed false statutelllrrr 5377 6913 ⟨1536,32,7,1490,0,0⟩ :=
  .join uscPart7_ok uscPart8_ok
def statutelllrr : Outline := .join uscPart6 statutelllrrr
theorem statutelllrr_ok : WellFormed false statutelllrr 4609 6913 ⟨2304,39,7,2250,0,0⟩ :=
  .join uscPart6_ok statutelllrrr_ok
def statutelllr : Outline := .join statutelllrl statutelllrr
theorem statutelllr_ok : WellFormed false statutelllr 3073 6913 ⟨3840,72,16,3753,0,0⟩ :=
  .join statutelllrl_ok statutelllrr_ok
def statutelll : Outline := .join statutellll statutelllr
theorem statutelll_ok : WellFormed false statutelll 1 6913 ⟨6912,119,23,6766,0,1⟩ :=
  .join statutellll_ok statutelllr_ok
def statutellrll : Outline := .join uscPart9 uscPart10
theorem statutellrll_ok : WellFormed false statutellrll 6913 8449 ⟨1536,48,9,1487,0,0⟩ :=
  .join uscPart9_ok uscPart10_ok
def statutellrlrr : Outline := .join uscPart12 uscPart13
theorem statutellrlrr_ok : WellFormed false statutellrlrr 9217 10753 ⟨1536,13,0,1519,0,0⟩ :=
  .join uscPart12_ok uscPart13_ok
def statutellrlr : Outline := .join uscPart11 statutellrlrr
theorem statutellrlr_ok : WellFormed false statutellrlr 8449 10753 ⟨2304,40,1,2258,0,0⟩ :=
  .join uscPart11_ok statutellrlrr_ok
def statutellrl : Outline := .join statutellrll statutellrlr
theorem statutellrl_ok : WellFormed false statutellrl 6913 10753 ⟨3840,88,10,3745,0,0⟩ :=
  .join statutellrll_ok statutellrlr_ok
def statutellrrl : Outline := .join uscPart14 uscPart15
theorem statutellrrl_ok : WellFormed false statutellrrl 10753 12289 ⟨1536,8,0,1528,0,0⟩ :=
  .join uscPart14_ok uscPart15_ok
def statutellrrrr : Outline := .join uscPart17 uscPart18
theorem statutellrrrr_ok : WellFormed false statutellrrrr 13057 14593 ⟨1536,40,8,1493,0,0⟩ :=
  .join uscPart17_ok uscPart18_ok
def statutellrrr : Outline := .join uscPart16 statutellrrrr
theorem statutellrrr_ok : WellFormed false statutellrrr 12289 14593 ⟨2304,72,17,2229,0,0⟩ :=
  .join uscPart16_ok statutellrrrr_ok
def statutellrr : Outline := .join statutellrrl statutellrrr
theorem statutellrr_ok : WellFormed false statutellrr 10753 14593 ⟨3840,80,17,3757,0,0⟩ :=
  .join statutellrrl_ok statutellrrr_ok
def statutellr : Outline := .join statutellrl statutellrr
theorem statutellr_ok : WellFormed false statutellr 6913 14593 ⟨7680,168,27,7502,0,0⟩ :=
  .join statutellrl_ok statutellrr_ok
def statutell : Outline := .join statutelll statutellr
theorem statutell_ok : WellFormed false statutell 1 14593 ⟨14592,287,50,14268,0,1⟩ :=
  .join statutelll_ok statutellr_ok
def statutelrlll : Outline := .join uscPart19 uscPart20
theorem statutelrlll_ok : WellFormed false statutelrlll 14593 16129 ⟨1536,53,7,1468,0,0⟩ :=
  .join uscPart19_ok uscPart20_ok
def statutelrllr : Outline := .join uscPart21 uscPart22
theorem statutelrllr_ok : WellFormed false statutelrllr 16129 17665 ⟨1536,20,6,1507,0,0⟩ :=
  .join uscPart21_ok uscPart22_ok
def statutelrll : Outline := .join statutelrlll statutelrllr
theorem statutelrll_ok : WellFormed false statutelrll 14593 17665 ⟨3072,73,13,2975,0,0⟩ :=
  .join statutelrlll_ok statutelrllr_ok
def statutelrlrl : Outline := .join uscPart23 uscPart24
theorem statutelrlrl_ok : WellFormed false statutelrlrl 17665 19201 ⟨1536,13,1,1522,0,0⟩ :=
  .join uscPart23_ok uscPart24_ok
def statutelrlrrr : Outline := .join uscPart26 uscPart27
theorem statutelrlrrr_ok : WellFormed false statutelrlrrr 19969 21505 ⟨1536,17,3,1513,0,0⟩ :=
  .join uscPart26_ok uscPart27_ok
def statutelrlrr : Outline := .join uscPart25 statutelrlrrr
theorem statutelrlrr_ok : WellFormed false statutelrlrr 19201 21505 ⟨2304,20,3,2278,0,0⟩ :=
  .join uscPart25_ok statutelrlrrr_ok
def statutelrlr : Outline := .join statutelrlrl statutelrlrr
theorem statutelrlr_ok : WellFormed false statutelrlr 17665 21505 ⟨3840,33,4,3800,0,0⟩ :=
  .join statutelrlrl_ok statutelrlrr_ok
def statutelrl : Outline := .join statutelrll statutelrlr
theorem statutelrl_ok : WellFormed false statutelrl 14593 21505 ⟨6912,106,17,6775,0,0⟩ :=
  .join statutelrll_ok statutelrlr_ok
def statutelrrll : Outline := .join uscPart28 uscPart29
theorem statutelrrll_ok : WellFormed false statutelrrll 21505 23041 ⟨1536,23,2,1507,0,0⟩ :=
  .join uscPart28_ok uscPart29_ok
def statutelrrlrr : Outline := .join uscPart31 uscPart32
theorem statutelrrlrr_ok : WellFormed false statutelrrlrr 23809 25345 ⟨1536,27,1,1499,0,0⟩ :=
  .join uscPart31_ok uscPart32_ok
def statutelrrlr : Outline := .join uscPart30 statutelrrlrr
theorem statutelrrlr_ok : WellFormed false statutelrrlr 23041 25345 ⟨2304,41,4,2251,0,0⟩ :=
  .join uscPart30_ok statutelrrlrr_ok
def statutelrrl : Outline := .join statutelrrll statutelrrlr
theorem statutelrrl_ok : WellFormed false statutelrrl 21505 25345 ⟨3840,64,6,3758,0,0⟩ :=
  .join statutelrrll_ok statutelrrlr_ok
def statutelrrrl : Outline := .join uscPart33 uscPart34
theorem statutelrrrl_ok : WellFormed false statutelrrrl 25345 26881 ⟨1536,74,10,1440,0,0⟩ :=
  .join uscPart33_ok uscPart34_ok
def statutelrrrrr : Outline := .join uscPart36 uscPart37
theorem statutelrrrrr_ok : WellFormed false statutelrrrrr 27649 29185 ⟨1536,36,4,1492,0,0⟩ :=
  .join uscPart36_ok uscPart37_ok
def statutelrrrr : Outline := .join uscPart35 statutelrrrrr
theorem statutelrrrr_ok : WellFormed false statutelrrrr 26881 29185 ⟨2304,83,9,2196,0,0⟩ :=
  .join uscPart35_ok statutelrrrrr_ok
def statutelrrr : Outline := .join statutelrrrl statutelrrrr
theorem statutelrrr_ok : WellFormed false statutelrrr 25345 29185 ⟨3840,157,19,3636,0,0⟩ :=
  .join statutelrrrl_ok statutelrrrr_ok
def statutelrr : Outline := .join statutelrrl statutelrrr
theorem statutelrr_ok : WellFormed false statutelrr 21505 29185 ⟨7680,221,25,7394,0,0⟩ :=
  .join statutelrrl_ok statutelrrr_ok
def statutelr : Outline := .join statutelrl statutelrr
theorem statutelr_ok : WellFormed false statutelr 14593 29185 ⟨14592,327,42,14169,0,0⟩ :=
  .join statutelrl_ok statutelrr_ok
def statutel : Outline := .join statutell statutelr
theorem statutel_ok : WellFormed false statutel 1 29185 ⟨29184,614,92,28437,0,1⟩ :=
  .join statutell_ok statutelr_ok
def statuterllll : Outline := .join uscPart38 uscPart39
theorem statuterllll_ok : WellFormed false statuterllll 29185 30721 ⟨1536,37,2,1489,0,0⟩ :=
  .join uscPart38_ok uscPart39_ok
def statuterlllr : Outline := .join uscPart40 uscPart41
theorem statuterlllr_ok : WellFormed false statuterlllr 30721 32257 ⟨1536,49,11,1476,0,0⟩ :=
  .join uscPart40_ok uscPart41_ok
def statuterlll : Outline := .join statuterllll statuterlllr
theorem statuterlll_ok : WellFormed false statuterlll 29185 32257 ⟨3072,86,13,2965,0,0⟩ :=
  .join statuterllll_ok statuterlllr_ok
def statuterllrl : Outline := .join uscPart42 uscPart43
theorem statuterllrl_ok : WellFormed false statuterllrl 32257 33793 ⟨1536,73,18,1446,0,0⟩ :=
  .join uscPart42_ok uscPart43_ok
def statuterllrrr : Outline := .join uscPart45 uscPart46
theorem statuterllrrr_ok : WellFormed false statuterllrrr 34561 36097 ⟨1536,60,7,1448,0,0⟩ :=
  .join uscPart45_ok uscPart46_ok
def statuterllrr : Outline := .join uscPart44 statuterllrrr
theorem statuterllrr_ok : WellFormed false statuterllrr 33793 36097 ⟨2304,88,11,2186,0,0⟩ :=
  .join uscPart44_ok statuterllrrr_ok
def statuterllr : Outline := .join statuterllrl statuterllrr
theorem statuterllr_ok : WellFormed false statuterllr 32257 36097 ⟨3840,161,29,3632,0,0⟩ :=
  .join statuterllrl_ok statuterllrr_ok
def statuterll : Outline := .join statuterlll statuterllr
theorem statuterll_ok : WellFormed false statuterll 29185 36097 ⟨6912,247,42,6597,0,0⟩ :=
  .join statuterlll_ok statuterllr_ok
def statuterlrll : Outline := .join uscPart47 uscPart48
theorem statuterlrll_ok : WellFormed false statuterlrll 36097 37633 ⟨1536,82,15,1422,0,0⟩ :=
  .join uscPart47_ok uscPart48_ok
def statuterlrlrr : Outline := .join uscPart50 uscPart51
theorem statuterlrlrr_ok : WellFormed false statuterlrlrr 38401 39937 ⟨1536,54,3,1462,0,0⟩ :=
  .join uscPart50_ok uscPart51_ok
def statuterlrlr : Outline := .join uscPart49 statuterlrlrr
theorem statuterlrlr_ok : WellFormed false statuterlrlr 37633 39937 ⟨2304,113,11,2159,0,0⟩ :=
  .join uscPart49_ok statuterlrlrr_ok
def statuterlrl : Outline := .join statuterlrll statuterlrlr
theorem statuterlrl_ok : WellFormed false statuterlrl 36097 39937 ⟨3840,195,26,3581,0,0⟩ :=
  .join statuterlrll_ok statuterlrlr_ok
def statuterlrrl : Outline := .join uscPart52 uscPart53
theorem statuterlrrl_ok : WellFormed false statuterlrrl 39937 41473 ⟨1536,86,15,1414,0,0⟩ :=
  .join uscPart52_ok uscPart53_ok
def statuterlrrrr : Outline := .join uscPart55 uscPart56
theorem statuterlrrrr_ok : WellFormed false statuterlrrrr 42241 43777 ⟨1536,37,3,1491,0,0⟩ :=
  .join uscPart55_ok uscPart56_ok
def statuterlrrr : Outline := .join uscPart54 statuterlrrrr
theorem statuterlrrr_ok : WellFormed false statuterlrrr 41473 43777 ⟨2304,92,14,2183,0,0⟩ :=
  .join uscPart54_ok statuterlrrrr_ok
def statuterlrr : Outline := .join statuterlrrl statuterlrrr
theorem statuterlrr_ok : WellFormed false statuterlrr 39937 43777 ⟨3840,178,29,3597,0,0⟩ :=
  .join statuterlrrl_ok statuterlrrr_ok
def statuterlr : Outline := .join statuterlrl statuterlrr
theorem statuterlr_ok : WellFormed false statuterlr 36097 43777 ⟨7680,373,55,7178,0,0⟩ :=
  .join statuterlrl_ok statuterlrr_ok
def statuterl : Outline := .join statuterll statuterlr
theorem statuterl_ok : WellFormed false statuterl 29185 43777 ⟨14592,620,97,13775,0,0⟩ :=
  .join statuterll_ok statuterlr_ok
def statuterrlll : Outline := .join uscPart57 uscPart58
theorem statuterrlll_ok : WellFormed false statuterrlll 43777 45313 ⟨1536,146,11,1346,0,0⟩ :=
  .join uscPart57_ok uscPart58_ok
def statuterrllrr : Outline := .join uscPart60 uscPart61
theorem statuterrllrr_ok : WellFormed false statuterrllrr 46081 47617 ⟨1536,77,6,1453,0,0⟩ :=
  .join uscPart60_ok uscPart61_ok
def statuterrllr : Outline := .join uscPart59 statuterrllrr
theorem statuterrllr_ok : WellFormed false statuterrllr 45313 47617 ⟨2304,193,12,2067,0,0⟩ :=
  .join uscPart59_ok statuterrllrr_ok
def statuterrll : Outline := .join statuterrlll statuterrllr
theorem statuterrll_ok : WellFormed false statuterrll 43777 47617 ⟨3840,339,23,3413,0,0⟩ :=
  .join statuterrlll_ok statuterrllr_ok
def statuterrlrl : Outline := .join uscPart62 uscPart63
theorem statuterrlrl_ok : WellFormed false statuterrlrl 47617 49153 ⟨1536,66,11,1455,0,0⟩ :=
  .join uscPart62_ok uscPart63_ok
def statuterrlrrr : Outline := .join uscPart65 uscPart66
theorem statuterrlrrr_ok : WellFormed false statuterrlrrr 49921 51457 ⟨1536,56,4,1472,0,0⟩ :=
  .join uscPart65_ok uscPart66_ok
def statuterrlrr : Outline := .join uscPart64 statuterrlrrr
theorem statuterrlrr_ok : WellFormed false statuterrlrr 49153 51457 ⟨2304,96,5,2187,0,0⟩ :=
  .join uscPart64_ok statuterrlrrr_ok
def statuterrlr : Outline := .join statuterrlrl statuterrlrr
theorem statuterrlr_ok : WellFormed false statuterrlr 47617 51457 ⟨3840,162,16,3642,0,0⟩ :=
  .join statuterrlrl_ok statuterrlrr_ok
def statuterrl : Outline := .join statuterrll statuterrlr
theorem statuterrl_ok : WellFormed false statuterrl 43777 51457 ⟨7680,501,39,7055,0,0⟩ :=
  .join statuterrll_ok statuterrlr_ok
def statuterrrll : Outline := .join uscPart67 uscPart68
theorem statuterrrll_ok : WellFormed false statuterrrll 51457 52993 ⟨1536,104,10,1415,0,0⟩ :=
  .join uscPart67_ok uscPart68_ok
def statuterrrlrr : Outline := .join uscPart70 uscPart71
theorem statuterrrlrr_ok : WellFormed false statuterrrlrr 53761 55297 ⟨1536,106,5,1417,0,0⟩ :=
  .join uscPart70_ok uscPart71_ok
def statuterrrlr : Outline := .join uscPart69 statuterrrlrr
theorem statuterrrlr_ok : WellFormed false statuterrrlr 52993 55297 ⟨2304,212,20,2055,0,0⟩ :=
  .join uscPart69_ok statuterrrlrr_ok
def statuterrrl : Outline := .join statuterrrll statuterrrlr
theorem statuterrrl_ok : WellFormed false statuterrrl 51457 55297 ⟨3840,316,30,3470,0,0⟩ :=
  .join statuterrrll_ok statuterrrlr_ok
def statuterrrrl : Outline := .join uscPart72 uscPart73
theorem statuterrrrl_ok : WellFormed false statuterrrrl 55297 56833 ⟨1536,26,0,1505,0,0⟩ :=
  .join uscPart72_ok uscPart73_ok
def statuterrrrrr : Outline := .join uscPart75 uscPart76
theorem statuterrrrrr_ok : WellFormed false statuterrrrrr 57601 58934 ⟨1333,38,3,1277,0,0⟩ :=
  .join uscPart75_ok uscPart76_ok
def statuterrrrr : Outline := .join uscPart74 statuterrrrrr
theorem statuterrrrr_ok : WellFormed false statuterrrrr 56833 58934 ⟨2101,85,4,1989,0,0⟩ :=
  .join uscPart74_ok statuterrrrrr_ok
def statuterrrr : Outline := .join statuterrrrl statuterrrrr
theorem statuterrrr_ok : WellFormed false statuterrrr 55297 58934 ⟨3637,111,4,3494,0,0⟩ :=
  .join statuterrrrl_ok statuterrrrr_ok
def statuterrr : Outline := .join statuterrrl statuterrrr
theorem statuterrr_ok : WellFormed false statuterrr 51457 58934 ⟨7477,427,34,6964,0,0⟩ :=
  .join statuterrrl_ok statuterrrr_ok
def statuterr : Outline := .join statuterrl statuterrr
theorem statuterr_ok : WellFormed false statuterr 43777 58934 ⟨15157,928,73,14019,0,0⟩ :=
  .join statuterrl_ok statuterrr_ok
def statuter : Outline := .join statuterl statuterr
theorem statuter_ok : WellFormed false statuter 29185 58934 ⟨29749,1548,170,27794,0,0⟩ :=
  .join statuterl_ok statuterr_ok
def statute : Outline := .join statutel statuter
theorem statute_ok : WellFormed false statute 1 58934 ⟨58933,2162,262,56231,0,1⟩ :=
  .join statutel_ok statuter_ok
def regulationsll : Outline := .join cfrPart0 cfrPart1
theorem regulationsll_ok : WellFormed true regulationsll 1 1537 ⟨1536,1453,60,0,57882,8⟩ :=
  .join cfrPart0_ok cfrPart1_ok
def regulationslr : Outline := .join cfrPart2 cfrPart3
theorem regulationslr_ok : WellFormed true regulationslr 1537 3073 ⟨1536,1440,43,0,41120,5⟩ :=
  .join cfrPart2_ok cfrPart3_ok
def regulationsl : Outline := .join regulationsll regulationslr
theorem regulationsl_ok : WellFormed true regulationsl 1 3073 ⟨3072,2893,103,0,99002,13⟩ :=
  .join regulationsll_ok regulationslr_ok
def regulationsrl : Outline := .join cfrPart4 cfrPart5
theorem regulationsrl_ok : WellFormed true regulationsrl 3073 4609 ⟨1536,1413,18,0,37361,4⟩ :=
  .join cfrPart4_ok cfrPart5_ok
def regulationsrrr : Outline := .join cfrPart7 cfrPart8
theorem regulationsrrr_ok : WellFormed true regulationsrrr 5377 6674 ⟨1297,1164,8,0,20537,3⟩ :=
  .join cfrPart7_ok cfrPart8_ok
def regulationsrr : Outline := .join cfrPart6 regulationsrrr
theorem regulationsrr_ok : WellFormed true regulationsrr 4609 6674 ⟨2065,1858,24,0,28641,5⟩ :=
  .join cfrPart6_ok regulationsrrr_ok
def regulationsr : Outline := .join regulationsrl regulationsrr
theorem regulationsr_ok : WellFormed true regulationsr 3073 6674 ⟨3601,3271,42,0,66002,9⟩ :=
  .join regulationsrl_ok regulationsrr_ok
def regulations : Outline := .join regulationsl regulationsr
theorem regulations_ok : WellFormed true regulations 1 6674 ⟨6673,6164,145,0,165004,22⟩ :=
  .join regulationsl_ok regulationsr_ok
def citationslllll : Book := .join 0x63667232362f34342e302d33 lookPart0 lookPart1
theorem citationslllll_ok : Verified bounds citationslllll 0 0x63667232362f312e3438322d32 ⟨7004,9,8,0,233,0,0⟩ :=
  .join (by decide) (by decide) lookPart0_ok lookPart1_ok
def citationsllllrr : Book := .join 0x63667232362f312e313235302d34 lookPart3 lookPart4
theorem citationsllllrr_ok : Verified bounds citationsllllrr 0x63667232362f312e3933322d31 0x63667232362f312e3438322d3954 ⟨12467,26,3,0,292,0,0⟩ :=
  .join (by decide) (by decide) lookPart3_ok lookPart4_ok
def citationsllllr : Book := .join 0x63667232362f312e3933322d31 lookPart2 citationsllllrr
theorem citationsllllr_ok : Verified bounds citationsllllr 0x63667232362f312e3438322d32 0x63667232362f312e3438322d3954 ⟨18188,28,5,0,328,0,0⟩ :=
  .join (by decide) (by decide) lookPart2_ok citationsllllrr_ok
def citationsllll : Book := .join 0x63667232362f312e3438322d32 citationslllll citationsllllr
theorem citationsllll_ok : Verified bounds citationsllll 0 0x63667232362f312e3438322d3954 ⟨25192,37,13,0,561,0,0⟩ :=
  .join (by decide) (by decide) citationslllll_ok citationsllllr_ok
def citationslllrlr : Book := .join 0x63667232362f34312e363639342d34 lookPart6 lookPart7
theorem citationslllrlr_ok : Verified bounds citationslllrlr 0x2f75732f7573632f7432362f733836 0x2f75732f7573632f7432362f73343135 ⟨9430,122,1,0,223,0,0⟩ :=
  .join (by decide) (by decide) lookPart6_ok lookPart7_ok
def citationslllrl : Book := .join 0x2f75732f7573632f7432362f733836 lookPart5 citationslllrlr
theorem citationslllrl_ok : Verified bounds citationslllrl 0x63667232362f312e3438322d3954 0x2f75732f7573632f7432362f73343135 ⟨15934,152,2,0,375,0,0⟩ :=
  .join (by decide) (by decide) lookPart5_ok citationslllrlr_ok
def citationslllrrr : Book := .join 0x63667232362f3330312e373730312d33 lookPart9 lookPart10
theorem citationslllrrr_ok : Verified bounds citationslllrrr 0x63667232362f312e3431312864292d32 0x2f75732f7573632f7432362f7334333731 ⟨8475,161,45,24,75,0,0⟩ :=
  .join (by decide) (by decide) lookPart9_ok lookPart10_ok
def citationslllrr : Book := .join 0x63667232362f312e3431312864292d32 lookPart8 citationslllrrr
theorem citationslllrr_ok : Verified bounds citationslllrr 0x2f75732f7573632f7432362f73343135 0x2f75732f7573632f7432362f7334333731 ⟨14693,259,75,24,156,0,0⟩ :=
  .join (by decide) (by decide) lookPart8_ok citationslllrrr_ok
def citationslllr : Book := .join 0x2f75732f7573632f7432362f73343135 citationslllrl citationslllrr
theorem citationslllr_ok : Verified bounds citationslllr 0x63667232362f312e3438322d3954 0x2f75732f7573632f7432362f7334333731 ⟨30627,411,77,24,531,0,0⟩ :=
  .join (by decide) (by decide) citationslllrl_ok citationslllrr_ok
def citationslll : Book := .join 0x63667232362f312e3438322d3954 citationsllll citationslllr
theorem citationslll_ok : Verified bounds citationslll 0 0x2f75732f7573632f7432362f7334333731 ⟨55819,448,90,24,1092,0,0⟩ :=
  .join (by decide) (by decide) citationsllll_ok citationslllr_ok
def citationsllrll : Book := .join 0x2f75732f7573632f7432362f7336393034 lookPart11 lookPart12
theorem citationsllrll_ok : Verified bounds citationsllrll 0x2f75732f7573632f7432362f7334333731 0x2f75732f7573632f7432362f733132312f62 ⟨6882,96,4,0,275,0,0⟩ :=
  .join (by decide) (by decide) lookPart11_ok lookPart12_ok
def citationsllrlrr : Book := .join 0x2f75732f7573632f7432362f733538342f62 lookPart14 lookPart15
theorem citationsllrlrr_ok : Verified bounds citationsllrlrr 0x2f75732f7573632f7432362f733338342f64 0x2f75732f7573632f7432362f733939352f65 ⟨3438,22,1,0,41,0,0⟩ :=
  .join (by decide) (by decide) lookPart14_ok lookPart15_ok
def citationsllrlr : Book := .join 0x2f75732f7573632f7432362f733338342f64 lookPart13 citationsllrlrr
theorem citationsllrlr_ok : Verified bounds citationsllrlr 0x2f75732f7573632f7432362f733132312f62 0x2f75732f7573632f7432362f733939352f65 ⟨4828,26,16,0,60,0,0⟩ :=
  .join (by decide) (by decide) lookPart13_ok citationsllrlrr_ok
def citationsllrl : Book := .join 0x2f75732f7573632f7432362f733132312f62 citationsllrll citationsllrlr
theorem citationsllrl_ok : Verified bounds citationsllrl 0x2f75732f7573632f7432362f7334333731 0x2f75732f7573632f7432362f733939352f65 ⟨11710,122,20,0,335,0,0⟩ :=
  .join (by decide) (by decide) citationsllrll_ok citationsllrlr_ok
def citationsllrrlr : Book := .join 0x2f75732f7573632f7432362f73333330362f63 lookPart17 lookPart18
theorem citationsllrrlr_ok : Verified bounds citationsllrrlr 0x2f75732f7573632f7432362f73313338312f62 0x2f75732f7573632f7432362f73343930312f62 ⟨1567,0,0,0,36,0,0⟩ :=
  .join (by decide) (by decide) lookPart17_ok lookPart18_ok
def citationsllrrl : Book := .join 0x2f75732f7573632f7432362f73313338312f62 lookPart16 citationsllrrlr
theorem citationsllrrl_ok : Verified bounds citationsllrrl 0x2f75732f7573632f7432362f733939352f65 0x2f75732f7573632f7432362f73343930312f62 ⟨3477,3,0,0,88,0,0⟩ :=
  .join (by decide) (by decide) lookPart16_ok citationsllrrlr_ok
def citationsllrrrr : Book := .join 0x2f75732f7573632f7432362f73363531332f63 lookPart20 lookPart21
theorem citationsllrrrr_ok : Verified bounds citationsllrrrr 0x2f75732f7573632f7432362f7335392f6a2f32 0x2f75732f7573632f7432362f73373531392f64 ⟨1564,0,0,0,60,0,0⟩ :=
  .join (by decide) (by decide) lookPart20_ok lookPart21_ok
def citationsllrrr : Book := .join 0x2f75732f7573632f7432362f7335392f6a2f32 lookPart19 citationsllrrrr
theorem citationsllrrr_ok : Verified bounds citationsllrrr 0x2f75732f7573632f7432362f73343930312f62 0x2f75732f7573632f7432362f73373531392f64 ⟨2019,0,0,0,68,0,0⟩ :=
  .join (by decide) (by decide) lookPart19_ok citationsllrrrr_ok
def citationsllrr : Book := .join 0x2f75732f7573632f7432362f73343930312f62 citationsllrrl citationsllrrr
theorem citationsllrr_ok : Verified bounds citationsllrr 0x2f75732f7573632f7432362f733939352f65 0x2f75732f7573632f7432362f73373531392f64 ⟨5496,3,0,0,156,0,0⟩ :=
  .join (by decide) (by decide) citationsllrrl_ok citationsllrrr_ok
def citationsllr : Book := .join 0x2f75732f7573632f7432362f733939352f65 citationsllrl citationsllrr
theorem citationsllr_ok : Verified bounds citationsllr 0x2f75732f7573632f7432362f7334333731 0x2f75732f7573632f7432362f73373531392f64 ⟨17206,125,20,0,491,0,0⟩ :=
  .join (by decide) (by decide) citationsllrl_ok citationsllrr_ok
def citationsll : Book := .join 0x2f75732f7573632f7432362f7334333731 citationslll citationsllr
theorem citationsll_ok : Verified bounds citationsll 0 0x2f75732f7573632f7432362f73373531392f64 ⟨73025,573,110,24,1583,0,0⟩ :=
  .join (by decide) (by decide) citationslll_ok citationsllr_ok
def citationslrlll : Book := .join 0x63667232362f3330312e363332332868292d31 lookPart22 lookPart23
theorem citationslrlll_ok : Verified bounds citationslrlll 0x2f75732f7573632f7432362f73373531392f64 0x2f75732f7573632f7432362f733134392f632f32 ⟨2012,2,0,0,39,0,0⟩ :=
  .join (by decide) (by decide) lookPart22_ok lookPart23_ok
def citationslrllrr : Book := .join 0x2f75732f7573632f7432362f733430312f612f34 lookPart25 lookPart26
theorem citationslrllrr_ok : Verified bounds citationslrllrr 0x2f75732f7573632f7432362f733235412f622f34 0x2f75732f7573632f7432362f733433332f692f32 ⟨1406,0,0,0,10,0,0⟩ :=
  .join (by decide) (by decide) lookPart25_ok lookPart26_ok
def citationslrllr : Book := .join 0x2f75732f7573632f7432362f733235412f622f34 lookPart24 citationslrllrr
theorem citationslrllr_ok : Verified bounds citationslrllr 0x2f75732f7573632f7432362f733134392f632f32 0x2f75732f7573632f7432362f733433332f692f32 ⟨2066,0,0,0,20,0,0⟩ :=
  .join (by decide) (by decide) lookPart24_ok citationslrllrr_ok
def citationslrll : Book := .join 0x2f75732f7573632f7432362f733134392f632f32 citationslrlll citationslrllr
theorem citationslrll_ok : Verified bounds citationslrll 0x2f75732f7573632f7432362f73373531392f64 0x2f75732f7573632f7432362f733433332f692f32 ⟨4078,2,0,0,59,0,0⟩ :=
  .join (by decide) (by decide) citationslrlll_ok citationslrllr_ok
def citationslrlrlr : Book := .join 0x2f75732f7573632f7432362f7336303530502f64 lookPart28 lookPart29
theorem citationslrlrlr_ok : Verified bounds citationslrlrlr 0x2f75732f7573632f7432362f733437352f662f31 0x2f75732f7573632f7432362f733835322f652f31 ⟨1406,0,0,0,12,1,0⟩ :=
  .join (by decide) (by decide) lookPart28_ok lookPart29_ok
def citationslrlrl : Book := .join 0x2f75732f7573632f7432362f733437352f662f31 lookPart27 citationslrlrlr
theorem citationslrlrl_ok : Verified bounds citationslrlrl 0x2f75732f7573632f7432362f733433332f692f32 0x2f75732f7573632f7432362f733835322f652f31 ⟨1815,0,0,0,14,2,0⟩ :=
  .join (by decide) (by decide) lookPart27_ok citationslrlrlr_ok
def citationslrlrrr : Book := .join 0x2f75732f7573632f7432362f73313237352f622f33 lookPart31 lookPart32
theorem citationslrlrrr_ok : Verified bounds citationslrlrrr 0x2f75732f7573632f7432362f733939322f642f36 0x2f75732f7573632f7432362f73313739432f632f31 ⟨1277,0,0,2,65,3,0⟩ :=
  .join (by decide) (by decide) lookPart31_ok lookPart32_ok
def citationslrlrr : Book := .join 0x2f75732f7573632f7432362f733939322f642f36 lookPart30 citationslrlrrr
theorem citationslrlrr_ok : Verified bounds citationslrlrr 0x2f75732f7573632f7432362f733835322f652f31 0x2f75732f7573632f7432362f73313739432f632f31 ⟨1912,0,0,2,82,3,0⟩ :=
  .join (by decide) (by decide) lookPart30_ok citationslrlrrr_ok
def citationslrlr : Book := .join 0x2f75732f7573632f7432362f733835322f652f31 citationslrlrl citationslrlrr
theorem citationslrlr_ok : Verified bounds citationslrlr 0x2f75732f7573632f7432362f733433332f692f32 0x2f75732f7573632f7432362f73313739432f632f31 ⟨3727,0,0,2,96,5,0⟩ :=
  .join (by decide) (by decide) citationslrlrl_ok citationslrlrr_ok
def citationslrl : Book := .join 0x2f75732f7573632f7432362f733433332f692f32 citationslrll citationslrlr
theorem citationslrl_ok : Verified bounds citationslrl 0x2f75732f7573632f7432362f73373531392f64 0x2f75732f7573632f7432362f73313739432f632f31 ⟨7805,2,0,2,155,5,0⟩ :=
  .join (by decide) (by decide) citationslrll_ok citationslrlr_ok
def citationslrrll : Book := .join 0x2f75732f7573632f7432362f73333132312f682f32 lookPart33 lookPart34
theorem citationslrrll_ok : Verified bounds citationslrrll 0x2f75732f7573632f7432362f73313739432f632f31 0x2f75732f7573632f7432362f733430382f702f3130 ⟨781,0,0,0,21,0,0⟩ :=
  .join (by decide) (by decide) lookPart33_ok lookPart34_ok
def citationslrrlrr : Book := .join 0x2f75732f7573632f7432362f73353036312f622f31 lookPart36 lookPart37
theorem citationslrrlrr_ok : Verified bounds citationslrrlrr 0x2f75732f7573632f7432362f73343631322f612f39 0x2f75732f7573632f7432362f73363034392f642f34 ⟨809,0,0,0,17,1,0⟩ :=
  .join (by decide) (by decide) lookPart36_ok lookPart37_ok
def citationslrrlr : Book := .join 0x2f75732f7573632f7432362f73343631322f612f39 lookPart35 citationslrrlrr
theorem citationslrrlr_ok : Verified bounds citationslrrlr 0x2f75732f7573632f7432362f733430382f702f3130 0x2f75732f7573632f7432362f73363034392f642f34 ⟨1165,0,0,0,54,1,0⟩ :=
  .join (by decide) (by decide) lookPart35_ok citationslrrlrr_ok
def citationslrrl : Book := .join 0x2f75732f7573632f7432362f733430382f702f3130 citationslrrll citationslrrlr
theorem citationslrrl_ok : Verified bounds citationslrrl 0x2f75732f7573632f7432362f73313739432f632f31 0x2f75732f7573632f7432362f73363034392f642f34 ⟨1946,0,0,0,75,1,0⟩ :=
  .join (by decide) (by decide) citationslrrll_ok citationslrrlr_ok
def citationslrrrlr : Book := .join 0x2f75732f7573632f7432362f7337322f732f362f42 lookPart39 lookPart40
theorem citationslrrrlr_ok : Verified bounds citationslrrrlr 0x2f75732f7573632f7432362f73363431372f632f31 0x2f75732f7573632f7432362f73373830392f622f34 ⟨658,0,0,0,11,2,0⟩ :=
  .join (by decide) (by decide) lookPart39_ok lookPart40_ok
def citationslrrrl : Book := .join 0x2f75732f7573632f7432362f73363431372f632f31 lookPart38 citationslrrrlr
theorem citationslrrrl_ok : Verified bounds citationslrrrl 0x2f75732f7573632f7432362f73363034392f642f34 0x2f75732f7573632f7432362f73373830392f622f34 ⟨1088,0,0,0,23,4,0⟩ :=
  .join (by decide) (by decide) lookPart38_ok citationslrrrlr_ok
def citationslrrrrr : Book := .join 0x2f75732f7573632f7432362f733134332f6d2f342f45 lookPart42 lookPart43
theorem citationslrrrrr_ok : Verified bounds citationslrrrrr 0x2f75732f7573632f7432362f73393833322f642f31 0x2f75732f7573632f7432362f733137312f622f342f41 ⟨858,0,0,0,28,0,0⟩ :=
  .join (by decide) (by decide) lookPart42_ok lookPart43_ok
def citationslrrrr : Book := .join 0x2f75732f7573632f7432362f73393833322f642f31 lookPart41 citationslrrrrr
theorem citationslrrrr_ok : Verified bounds citationslrrrr 0x2f75732f7573632f7432362f73373830392f622f34 0x2f75732f7573632f7432362f733137312f622f342f41 ⟨1210,0,0,0,37,0,0⟩ :=
  .join (by decide) (by decide) lookPart41_ok citationslrrrrr_ok
def citationslrrr : Book := .join 0x2f75732f7573632f7432362f73373830392f622f34 citationslrrrl citationslrrrr
theorem citationslrrr_ok : Verified bounds citationslrrr 0x2f75732f7573632f7432362f73363034392f642f34 0x2f75732f7573632f7432362f733137312f622f342f41 ⟨2298,0,0,0,60,4,0⟩ :=
  .join (by decide) (by decide) citationslrrrl_ok citationslrrrr_ok
def citationslrr : Book := .join 0x2f75732f7573632f7432362f73363034392f642f34 citationslrrl citationslrrr
theorem citationslrr_ok : Verified bounds citationslrr 0x2f75732f7573632f7432362f73313739432f632f31 0x2f75732f7573632f7432362f733137312f622f342f41 ⟨4244,0,0,0,135,5,0⟩ :=
  .join (by decide) (by decide) citationslrrl_ok citationslrrr_ok
def citationslr : Book := .join 0x2f75732f7573632f7432362f73313739432f632f31 citationslrl citationslrr
theorem citationslr_ok : Verified bounds citationslr 0x2f75732f7573632f7432362f73373531392f64 0x2f75732f7573632f7432362f733137312f622f342f41 ⟨12049,2,0,2,290,10,0⟩ :=
  .join (by decide) (by decide) citationslrl_ok citationslrr_ok
def citationsl : Book := .join 0x2f75732f7573632f7432362f73373531392f64 citationsll citationslr
theorem citationsl_ok : Verified bounds citationsl 0 0x2f75732f7573632f7432362f733137312f622f342f41 ⟨85074,575,110,26,1873,10,0⟩ :=
  .join (by decide) (by decide) citationsll_ok citationslr_ok
def citationsrllll : Book := .join 0x2f75732f7573632f7432362f733330372f622f312f41 lookPart44 lookPart45
theorem citationsrllll_ok : Verified bounds citationsrllll 0x2f75732f7573632f7432362f733137312f622f342f41 0x2f75732f7573632f7432362f733430382f6b2f352f42 ⟨704,0,0,0,15,0,0⟩ :=
  .join (by decide) (by decide) lookPart44_ok lookPart45_ok
def citationsrlllrr : Book := .join 0x2f75732f7573632f7432362f733435592f652f332f41 lookPart47 lookPart48
theorem citationsrlllrr_ok : Verified bounds citationsrlllrr 0x2f75732f7573632f7432362f733433312f622f322f45 0x2f75732f7573632f7432362f733531332f682f312f41 ⟨613,0,0,0,7,1,0⟩ :=
  .join (by decide) (by decide) lookPart47_ok lookPart48_ok
def citationsrlllr : Book := .join 0x2f75732f7573632f7432362f733433312f622f322f45 lookPart46 citationsrlllrr
theorem citationsrlllr_ok : Verified bounds citationsrlllr 0x2f75732f7573632f7432362f733430382f6b2f352f42 0x2f75732f7573632f7432362f733531332f682f312f41 ⟨1022,0,0,0,12,1,0⟩ :=
  .join (by decide) (by decide) lookPart46_ok citationsrlllrr_ok
def citationsrlll : Book := .join 0x2f75732f7573632f7432362f733430382f6b2f352f42 citationsrllll citationsrlllr
theorem citationsrlll_ok : Verified bounds citationsrlll 0x2f75732f7573632f7432362f733137312f622f342f41 0x2f75732f7573632f7432362f733531332f682f312f41 ⟨1726,0,0,0,27,1,0⟩ :=
  .join (by decide) (by decide) citationsrllll_ok citationsrlllr_ok
def citationsrllrlr : Book := .join 0x2f75732f7573632f7432362f733835362f632f332f48 lookPart50 lookPart51
theorem citationsrllrlr_ok : Verified bounds citationsrllrlr 0x2f75732f7573632f7432362f7336333234422f622f32 0x2f75732f7573632f7432362f733935342f682f352f43 ⟨710,0,0,0,24,0,0⟩ :=
  .join (by decide) (by decide) lookPart50_ok lookPart51_ok
def citationsrllrl : Book := .join 0x2f75732f7573632f7432362f7336333234422f622f32 lookPart49 citationsrllrlr
theorem citationsrllrl_ok : Verified bounds citationsrllrl 0x2f75732f7573632f7432362f733531332f682f312f41 0x2f75732f7573632f7432362f733935342f682f352f43 ⟨972,0,0,0,27,0,0⟩ :=
  .join (by decide) (by decide) lookPart49_ok citationsrllrlr_ok
def citationsrllrrr : Book := .join 0x2f75732f7573632f7432362f73313437332f312f412f69 lookPart53 lookPart54
theorem citationsrllrrr_ok : Verified bounds citationsrllrrr 0x2f75732f7573632f7432362f73313235302f662f342f41 0x2f75732f7573632f7432362f73333132312f612f372f41 ⟨423,0,0,1,15,2,0⟩ :=
  .join (by decide) (by decide) lookPart53_ok lookPart54_ok
def citationsrllrr : Book := .join 0x2f75732f7573632f7432362f73313235302f662f342f41 lookPart52 citationsrllrrr
theorem citationsrllrr_ok : Verified bounds citationsrllrr 0x2f75732f7573632f7432362f733935342f682f352f43 0x2f75732f7573632f7432362f73333132312f612f372f41 ⟨703,0,0,4,26,4,0⟩ :=
  .join (by decide) (by decide) lookPart52_ok citationsrllrrr_ok
def citationsrllr : Book := .join 0x2f75732f7573632f7432362f733935342f682f352f43 citationsrllrl citationsrllrr
theorem citationsrllr_ok : Verified bounds citationsrllr 0x2f75732f7573632f7432362f733531332f682f312f41 0x2f75732f7573632f7432362f73333132312f612f372f41 ⟨1675,0,0,4,53,4,0⟩ :=
  .join (by decide) (by decide) citationsrllrl_ok citationsrllrr_ok
def citationsrll : Book := .join 0x2f75732f7573632f7432362f733531332f682f312f41 citationsrlll citationsrllr
theorem citationsrll_ok : Verified bounds citationsrll 0x2f75732f7573632f7432362f733137312f622f342f41 0x2f75732f7573632f7432362f73333132312f612f372f41 ⟨3401,0,0,4,80,5,0⟩ :=
  .join (by decide) (by decide) citationsrlll_ok citationsrllr_ok
def citationsrlrll : Book := .join 0x2f75732f7573632f7432362f73343039412f622f312f42 lookPart55 lookPart56
theorem citationsrlrll_ok : Verified bounds citationsrlrll 0x2f75732f7573632f7432362f73333132312f612f372f41 0x2f75732f7573632f7432362f73343935322f652f322f41 ⟨562,0,0,0,9,0,0⟩ :=
  .join (by decide) (by decide) lookPart55_ok lookPart56_ok
def citationsrlrlrr : Book := .join 0x2f75732f7573632f7432362f73363430322f662f352f43 lookPart58 lookPart59
theorem citationsrlrlrr_ok : Verified bounds citationsrlrlrr 0x2f75732f7573632f7432362f73363033342f622f312f46 0x2f75732f7573632f7432362f73373530382f612f312f4b ⟨495,0,0,0,16,1,0⟩ :=
  .join (by decide) (by decide) lookPart58_ok lookPart59_ok
def citationsrlrlr : Book := .join 0x2f75732f7573632f7432362f73363033342f622f312f46 lookPart57 citationsrlrlrr
theorem citationsrlrlr_ok : Verified bounds citationsrlrlr 0x2f75732f7573632f7432362f73343935322f652f322f41 0x2f75732f7573632f7432362f73373530382f612f312f4b ⟨732,0,0,0,21,1,0⟩ :=
  .join (by decide) (by decide) lookPart57_ok citationsrlrlrr_ok
def citationsrlrl : Book := .join 0x2f75732f7573632f7432362f73343935322f652f322f41 citationsrlrll citationsrlrlr
theorem citationsrlrl_ok : Verified bounds citationsrlrl 0x2f75732f7573632f7432362f73333132312f612f372f41 0x2f75732f7573632f7432362f73373530382f612f312f4b ⟨1294,0,0,0,30,1,0⟩ :=
  .join (by decide) (by decide) citationsrlrll_ok citationsrlrlr_ok
def citationsrlrrlr : Book := .join 0x2f75732f7573632f7432362f733134392f622f322f422f69 lookPart61 lookPart62
theorem citationsrlrrlr_ok : Verified bounds citationsrlrrlr 0x2f75732f7573632f7432362f73393530332f642f312f42 0x2f75732f7573632f7432362f733430312f6f2f312f472f69 ⟨554,0,0,0,33,0,0⟩ :=
  .join (by decide) (by decide) lookPart61_ok lookPart62_ok
def citationsrlrrl : Book := .join 0x2f75732f7573632f7432362f73393530332f642f312f42 lookPart60 citationsrlrrlr
theorem citationsrlrrl_ok : Verified bounds citationsrlrrl 0x2f75732f7573632f7432362f73373530382f612f312f4b 0x2f75732f7573632f7432362f733430312f6f2f312f472f69 ⟨776,0,0,0,34,0,0⟩ :=
  .join (by decide) (by decide) lookPart60_ok citationsrlrrlr_ok
def citationsrlrrrr : Book := .join 0x2f75732f7573632f7432362f7336343238412f662f352f48 lookPart64 lookPart65
theorem citationsrlrrrr_ok : Verified bounds citationsrlrrrr 0x2f75732f7573632f7432362f73343636322f622f31302f43 0x656366722d6e6f64652f32363a31392e302e312e312e3136 ⟨503,2,0,0,31,0,0⟩ :=
  .join (by decide) (by decide) lookPart64_ok lookPart65_ok
def citationsrlrrr : Book := .join 0x2f75732f7573632f7432362f73343636322f622f31302f43 lookPart63 citationsrlrrrr
theorem citationsrlrrr_ok : Verified bounds citationsrlrrr 0x2f75732f7573632f7432362f733430312f6f2f312f472f69 0x656366722d6e6f64652f32363a31392e302e312e312e3136 ⟨793,2,0,0,40,0,0⟩ :=
  .join (by decide) (by decide) lookPart63_ok citationsrlrrrr_ok
def citationsrlrr : Book := .join 0x2f75732f7573632f7432362f733430312f6f2f312f472f69 citationsrlrrl citationsrlrrr
theorem citationsrlrr_ok : Verified bounds citationsrlrr 0x2f75732f7573632f7432362f73373530382f612f312f4b 0x656366722d6e6f64652f32363a31392e302e312e312e3136 ⟨1569,2,0,0,74,0,0⟩ :=
  .join (by decide) (by decide) citationsrlrrl_ok citationsrlrrr_ok
def citationsrlr : Book := .join 0x2f75732f7573632f7432362f73373530382f612f312f4b citationsrlrl citationsrlrr
theorem citationsrlr_ok : Verified bounds citationsrlr 0x2f75732f7573632f7432362f73333132312f612f372f41 0x656366722d6e6f64652f32363a31392e302e312e312e3136 ⟨2863,2,0,0,104,1,0⟩ :=
  .join (by decide) (by decide) citationsrlrl_ok citationsrlrr_ok
def citationsrl : Book := .join 0x2f75732f7573632f7432362f73333132312f612f372f41 citationsrll citationsrlr
theorem citationsrl_ok : Verified bounds citationsrl 0x2f75732f7573632f7432362f733137312f622f342f41 0x656366722d6e6f64652f32363a31392e302e312e312e3136 ⟨6264,2,0,4,184,6,0⟩ :=
  .join (by decide) (by decide) citationsrll_ok citationsrlr_ok
def citationsrrlll : Book := .join 0x2f75732f7573632f7432362f733137302f6d2f31302f442f69 lookPart66 lookPart67
theorem citationsrrlll_ok : Verified bounds citationsrrlll 0x656366722d6e6f64652f32363a31392e302e312e312e3136 0x2f75732f7573632f7432362f73343034412f642f312f412f69 ⟨475,0,0,0,45,0,0⟩ :=
  .join (by decide) (by decide) lookPart66_ok lookPart67_ok
def citationsrrllrr : Book := .join 0x2f75732f7573632f7432362f73363635342f642f322f422f69 lookPart69 lookPart70
theorem citationsrrllrr_ok : Verified bounds citationsrrllrr 0x2f75732f7573632f7432362f73343631322f652f322f422f69 0x2f75732f7573632f7432362f733938382f632f312f412f6969 ⟨387,0,0,0,26,0,0⟩ :=
  .join (by decide) (by decide) lookPart69_ok lookPart70_ok
def citationsrrllr : Book := .join 0x2f75732f7573632f7432362f73343631322f652f322f422f69 lookPart68 citationsrrllrr
theorem citationsrrllr_ok : Verified bounds citationsrrllr 0x2f75732f7573632f7432362f73343034412f642f312f412f69 0x2f75732f7573632f7432362f733938382f632f312f412f6969 ⟨583,0,0,0,40,0,0⟩ :=
  .join (by decide) (by decide) lookPart68_ok citationsrrllrr_ok
def citationsrrll : Book := .join 0x2f75732f7573632f7432362f73343034412f642f312f412f69 citationsrrlll citationsrrllr
theorem citationsrrll_ok : Verified bounds citationsrrll 0x656366722d6e6f64652f32363a31392e302e312e312e3136 0x2f75732f7573632f7432362f733938382f632f312f412f6969 ⟨1058,0,0,0,85,0,0⟩ :=
  .join (by decide) (by decide) citationsrrlll_ok citationsrrllr_ok
def citationsrrlrlr : Book := .join 0x2f75732f7573632f7432362f733433302f662f332f442f696969 lookPart72 lookPart73
theorem citationsrrlrlr_ok : Verified bounds citationsrrlrlr 0x2f75732f7573632f7432362f733139372f642f322f412f696969 0x2f75732f7573632f7432362f73363131302f672f352f422f6969 ⟨337,0,0,0,33,0,0⟩ :=
  .join (by decide) (by decide) lookPart72_ok lookPart73_ok
def citationsrrlrl : Book := .join 0x2f75732f7573632f7432362f733139372f642f322f412f696969 lookPart71 citationsrrlrlr
theorem citationsrrlrl_ok : Verified bounds citationsrrlrl 0x2f75732f7573632f7432362f733938382f632f312f412f6969 0x2f75732f7573632f7432362f73363131302f672f352f422f6969 ⟨569,8,0,0,42,0,0⟩ :=
  .join (by decide) (by decide) lookPart71_ok citationsrrlrlr_ok
def citationsrrlrrr : Book := .join 0x2f75732f7573632f7432362f733431362f692f312f422f692f4949 lookPart75 lookPart76
theorem citationsrrlrrr_ok : Verified bounds citationsrrlrrr 0x2f75732f7573632f7432362f73393832362f622f322f422f7669 0x2f75732f7573632f7432362f7337373032422f652f342f422f6976 ⟨253,0,0,0,14,0,0⟩ :=
  .join (by decide) (by decide) lookPart75_ok lookPart76_ok
def citationsrrlrr : Book := .join 0x2f75732f7573632f7432362f73393832362f622f322f422f7669 lookPart74 citationsrrlrrr
theorem citationsrrlrr_ok : Verified bounds citationsrrlrr 0x2f75732f7573632f7432362f73363131302f672f352f422f6969 0x2f75732f7573632f7432362f7337373032422f652f342f422f6976 ⟨424,0,0,0,42,1,0⟩ :=
  .join (by decide) (by decide) lookPart74_ok citationsrrlrrr_ok
def citationsrrlr : Book := .join 0x2f75732f7573632f7432362f73363131302f672f352f422f6969 citationsrrlrl citationsrrlrr
theorem citationsrrlr_ok : Verified bounds citationsrrlr 0x2f75732f7573632f7432362f733938382f632f312f412f6969 0x2f75732f7573632f7432362f7337373032422f652f342f422f6976 ⟨993,8,0,0,84,1,0⟩ :=
  .join (by decide) (by decide) citationsrrlrl_ok citationsrrlrr_ok
def citationsrrl : Book := .join 0x2f75732f7573632f7432362f733938382f632f312f412f6969 citationsrrll citationsrrlr
theorem citationsrrl_ok : Verified bounds citationsrrl 0x656366722d6e6f64652f32363a31392e302e312e312e3136 0x2f75732f7573632f7432362f7337373032422f652f342f422f6976 ⟨2051,8,0,0,169,1,0⟩ :=
  .join (by decide) (by decide) citationsrrll_ok citationsrrlr_ok
def citationsrrrll : Book := .join 0x2f75732f7573632f7432362f733432302f632f332f452f69692f4949 lookPart77 lookPart78
theorem citationsrrrll_ok : Verified bounds citationsrrrll 0x2f75732f7573632f7432362f7337373032422f652f342f422f6976 0x656366722d6e6f64652f32363a342e302e312e312e312e302e322e32 ⟨269,3,0,0,20,0,0⟩ :=
  .join (by decide) (by decide) lookPart77_ok lookPart78_ok
def citationsrrrlrr : Book := .join 0x656366722d6e6f64652f32363a362e302e312e312e312e302e332e3735 lookPart80 lookPart81
theorem citationsrrrlrr_ok : Verified bounds citationsrrrlrr 0x656366722d6e6f64652f32363a312e302e312e312e312e302e352e3637 0x656366722d6e6f64652f32363a31312e302e312e312e312e302e322e3331 ⟨82,4,0,0,3,0,0⟩ :=
  .join (by decide) (by decide) lookPart80_ok lookPart81_ok
def citationsrrrlr : Book := .join 0x656366722d6e6f64652f32363a312e302e312e312e312e302e352e3637 lookPart79 citationsrrrlrr
theorem citationsrrrlr_ok : Verified bounds citationsrrrlr 0x656366722d6e6f64652f32363a342e302e312e312e312e302e322e32 0x656366722d6e6f64652f32363a31312e302e312e312e312e302e322e3331 ⟨220,11,0,0,6,0,0⟩ :=
  .join (by decide) (by decide) lookPart79_ok citationsrrrlrr_ok
def citationsrrrl : Book := .join 0x656366722d6e6f64652f32363a342e302e312e312e312e302e322e32 citationsrrrll citationsrrrlr
theorem citationsrrrl_ok : Verified bounds citationsrrrl 0x2f75732f7573632f7432362f7337373032422f652f342f422f6976 0x656366722d6e6f64652f32363a31312e302e312e312e312e302e322e3331 ⟨489,14,0,0,26,0,0⟩ :=
  .join (by decide) (by decide) citationsrrrll_ok citationsrrrlr_ok
def citationsrrrrlr : Book := .join 0x2f75732f7573632f7432362f73393832362f622f322f412f692f58492f6161 lookPart83 lookPart84
theorem citationsrrrrlr_ok : Verified bounds citationsrrrrlr 0x656366722d6e6f64652f32363a322e302e312e312e312e302e342e313236 0x656366722d6e6f64652f32363a31372e302e312e312e322e372e31352e3231 ⟨28,3,0,0,4,0,0⟩ :=
  .join (by decide) (by decide) lookPart83_ok lookPart84_ok
def citationsrrrrl : Book := .join 0x656366722d6e6f64652f32363a322e302e312e312e312e302e342e313236 lookPart82 citationsrrrrlr
theorem citationsrrrrl_ok : Verified bounds citationsrrrrl 0x656366722d6e6f64652f32363a31312e302e312e312e312e302e322e3331 0x656366722d6e6f64652f32363a31372e302e312e312e322e372e31352e3231 ⟨28,3,0,0,4,0,0⟩ :=
  .join (by decide) (by decide) lookPart82_ok citationsrrrrlr_ok
def citationsrrrrrr : Book := .join 0x656366722d6e6f64652f32363a31352e302e312e312e312e302e32302e333938 lookPart86 lookPart87
theorem citationsrrrrrr_ok : Verified bounds citationsrrrrrr 0x656366722d6e6f64652f32363a392e302e312e312e312e302e31342e323630 0x2f75732f7573632f7432362f73373730312f612f35322f442f6969692f49562f64642f4344 ⟨109,7,0,0,0,0,0⟩ :=
  .join (by decide) (by decide) lookPart86_ok lookPart87_ok
def citationsrrrrr : Book := .join 0x656366722d6e6f64652f32363a392e302e312e312e312e302e31342e323630 lookPart85 citationsrrrrrr
theorem citationsrrrrr_ok : Verified bounds citationsrrrrr 0x656366722d6e6f64652f32363a31372e302e312e312e322e372e31352e3231 0x2f75732f7573632f7432362f73373730312f612f35322f442f6969692f49562f64642f4344 ⟨109,7,0,0,0,0,0⟩ :=
  .join (by decide) (by decide) lookPart85_ok citationsrrrrrr_ok
def citationsrrrr : Book := .join 0x656366722d6e6f64652f32363a31372e302e312e312e322e372e31352e3231 citationsrrrrl citationsrrrrr
theorem citationsrrrr_ok : Verified bounds citationsrrrr 0x656366722d6e6f64652f32363a31312e302e312e312e312e302e322e3331 0x2f75732f7573632f7432362f73373730312f612f35322f442f6969692f49562f64642f4344 ⟨137,10,0,0,4,0,0⟩ :=
  .join (by decide) (by decide) citationsrrrrl_ok citationsrrrrr_ok
def citationsrrr : Book := .join 0x656366722d6e6f64652f32363a31312e302e312e312e312e302e322e3331 citationsrrrl citationsrrrr
theorem citationsrrr_ok : Verified bounds citationsrrr 0x2f75732f7573632f7432362f7337373032422f652f342f422f6976 0x2f75732f7573632f7432362f73373730312f612f35322f442f6969692f49562f64642f4344 ⟨626,24,0,0,30,0,0⟩ :=
  .join (by decide) (by decide) citationsrrrl_ok citationsrrrr_ok
def citationsrr : Book := .join 0x2f75732f7573632f7432362f7337373032422f652f342f422f6976 citationsrrl citationsrrr
theorem citationsrr_ok : Verified bounds citationsrr 0x656366722d6e6f64652f32363a31392e302e312e312e3136 0x2f75732f7573632f7432362f73373730312f612f35322f442f6969692f49562f64642f4344 ⟨2677,32,0,0,199,1,0⟩ :=
  .join (by decide) (by decide) citationsrrl_ok citationsrrr_ok
def citationsr : Book := .join 0x656366722d6e6f64652f32363a31392e302e312e312e3136 citationsrl citationsrr
theorem citationsr_ok : Verified bounds citationsr 0x2f75732f7573632f7432362f733137312f622f342f41 0x2f75732f7573632f7432362f73373730312f612f35322f442f6969692f49562f64642f4344 ⟨8941,34,0,4,383,7,0⟩ :=
  .join (by decide) (by decide) citationsrl_ok citationsrr_ok
def citations : Book := .join 0x2f75732f7573632f7432362f733137312f622f342f41 citationsl citationsr
theorem citations_ok : Verified bounds citations 0 0x2f75732f7573632f7432362f73373730312f612f35322f442f6969692f49562f64642f4344 ⟨94015,609,110,30,2256,17,0⟩ :=
  .join (by decide) (by decide) citationsl_ok citationsr_ok
theorem every_included_query {q : Query} (hq : citations.containsQuery q) :
    classify (citations.find q.key) = q.verdict :=
  (citations_ok.sound hq).2.2.2
theorem all_outcomes : citations.totals = ⟨94015,609,110,30,2256,17,0⟩ := citations_ok.totals
theorem exact_lookup {k : Key} {t : Target} : t ∈ citations.find k ↔ citations.hasTarget k t :=
  citations_ok.lookup_iff
theorem repeated_code_addresses : citations.totals.duplicateStatute = 17 := by
  rw [all_outcomes]
theorem repeated_regulation_addresses : citations.totals.duplicateRegulation = 0 := by
  rw [all_outcomes]
def selectedOrdinals : Nat := 0xfffff7ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffdfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff7fbfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffeffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffdffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffbffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffeffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff1a01480001f98be924e14003ffffe1e000007ffe80ad77f8f001c8707f1af9f0003e001ffffffe7ffbe5fff8000043dfffffffc9ffeff72ffcffe3fdafffffdffe0d1b1fc02c0fc1000000000000007fd3fdfbffc30000c3f403fc00ffff82ec1800001fff6ff10000000000001ffffffcf3e7f3800180003f2fc80b00601ffff9007f98801bffffc0018ffe000003fffffffffff8fffc1ffffc1f03fc000fdfffff0c000000b5b904010000000003ff84108008440000000000001c040381648924009201200000000000000000000000007fd5e000000124000000351d61201201700000000c0804802002492480480000000000000000000000000000000000000000000000000000000000ff9e000492411094488100000124921249264808480490840080240010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001fffefffefffefffeefcffe12241220910110092480000000001000000000000000000000000000000000000000000049012412092492412492490000000000000000000000000000000000000000000000000067dfcf7f0000000000002210001d62000000ffff03fc003801f01e007e1fe00000009e403ffff9000f0007ffc00200000007ffbc0000000003e00000f80000000f7f9ffe000007fe8000000003f0c01f8000007fffb04080000fefc00003d81003ffe1f940002010001924000001e400003e7c8801f7ffffffc0ac040089124820000000000003ffdfffdffc8be0512248400000000077ffff7b7ff03e09000c00000000000000000000807fffffe1db7010000000fc009210000000ffe080040000003f800000000000000001000088021000400008000017fff6cdb97ffbf84002000006ff5744425b4000000000000000001000000000000000000000000000030003ffffc47fffff0809000000000ff7fbfaf7ff44103c844488002007efffdefffffdfbfe108000007fdfdf10f0800400000000ffffffffffffbffffdfc24809240124912484909121248124a020a92404848002410121244924925200000000000000000000000000000000000000001040000000000000000000000000007fff3b7fff5afdfff6eaa87faedfffd7fffffffbffdfffffffffe0237f3f3fffd7ffb6001fc90402000724000000001b90000020484000480100020400000000000000000000000007e7af3e0009200000680fc0120008000003fd4fffc0400879000000f10ffdfc220010003ff7efffffbdff24928000001a124024812080000000000000080000007fffff7fff8000000000800000011d40b2000992492492800000000000be4924928000000000001f924924a08000000000003f0f8000001fc08001fff3fc2fbf00007210007f90e7f5dff9020090100000000dfff00386f803e00e8000000003e0090c887e8240004007fdfffe4489249000000000001fff3fffffffffc0c104080848000f001103c004090000000000001fffdefef04908000000000000007ffffbd807c00800080080484000000003fc8000000000001ffff7fffc800007f80c904900000007c0009249049049240000000000000017ffe492000007ffe7f2201f900f8024921200000fc00f00480180000c9200000080407f03c03a420481000010800001ffe0001249240800002e0040124824100000000000101244904000001fff8840064012100000000001ffef8012100b08002000000000000000000001ff77efffffffeefffc1fffc000402048000000000000003ceba53feefffeda004009208000006f8000000000000000000000000000400000039e000000000ffe1f0000000000001004180dffe0501e3f08000cbb8772422400004000fff2ffa1004010224000000000c00000fbf1f3bff00000003ffffff882100000007ffffffc06849000002fffe000ebe100412442124890481249000200000000000001fe7d4924924400000000040000ffffc009ff20101e20207c0783200060000001ff81ffe0040ffe79f8087e00100024800049001e600007f80840007203ffe00000006fdc130724924000001c06020900208000003ffe008040000004100124890000001e7000000f001f2400001e001e0025003fb104921092a504924900000000000000000000000003fdf864924928e0000000010124924a00000000f01e4200000039e24800001800003ffffffe202103ff849400000001ffc07882490000001ffe00003c4822000003f0707f8009000001ffa7e00700324000067201fcc840000003fffff08900000c003fcf3ff900001ff0ce7c08010000000323000000200510018001bf848405e9ffffc79284449248ba2492249124922492484b4a249200000000000000000000000000000000000000000000000000000000007fffeffffff7deffffedfffffffd20a4892480000080007fffffffc8490924800000000400000ffffdffffc0fc082070e3f900c83e3c10ffa040003ff4c803f4877e3ff407c142070000feffa120000ffe38ca01800ffc9001fff00077ff9000003f092020001000fff0000124800010003ffe009222000000fff8ffda007fe49048212200004000003ffc800000007ffff2449124889248200000000000007ffdc7c7803a001e0a000e92a8000740400902000000f0000090922400000007c00000484b800007fc810000000007249200000001f80f84800006040000000fffffc000000004080000000000000000000fffffffdfffffff38f9a49210000000fffffff0510001fffc010c22182448920000000000040002000000003fffff6fffffff7e1f00100a00788600000804000000007ff840104240b2480000000000000000000000000200005449021124908800240495240000010000000000000000000000000000001ff6bf5fffffddfffd555f7be400b824a0040c800124921222040904910100240000000000000000000000000000000000000001ffbffffff7f24921084491224100080000000000c9212a49248490927b091249241044921222248482a492492a4800000000000000000000000000000001000000000000000000003fe7ffffdffffffff22421020040900800000010000000003fdadf775fc008001ffce7f00c300021220440400000000000000fbfe1e640030492124924911242440000000000000000000003ffff9e03fc801c00124c924a924909249249120124922484a9089000002000000000010000000000000000fffffff381ff1492400007df8f7f0fe4952000003e0e49200000ffff24849249240910000000000000015fff9026049049690924908892482224a89240c08400000000000000000000000000000000003ffcf33affffffffff952492492492400000000000000003ffe02132a484924951249120449000000000000000000000000000000000ffffffbffe111000000e0924200492492424924924824492212548924882220022424911249209212440800000000000000000000000000000000000000000000000000000000000000003ffffffffffffffdfffc7e3bfc011fffffdfffbffffbfff00002804379e7fffbe800144000ff00000ffffffbffffffc0000037fe4b208000430060ffff000000000000003ffc970fff900004890902421091244a1022224922249104924921221112424d249249248000000000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000fffef7f7bfeffffdbf5fffc3fffff3f7ffffb8000014449012424930924248480000000000000000000000003ffd7dffff12492549000000001ff0001003f20925480010020000000009e484884912492522249248924400000000000000000000000200000000000000001feff7fffcff7921249249000000000800000001e7bfe0d24100000d44dff9ffdff924001ffffdfffffbfbffff93ffefd8006424852420492490492449089224092090000000000000000000000000040000000000000000000000000000000ffffffb7eff7dc24880003e0220000085248000000000000000000000fffda7f7fc0110081244920124c00000000000000000000000000000000001f90924224889122208000000000000003fffef0000000000000000007ffffff2000009009100000000007f20400044000020000000000000007fff900000010002202810000000000000000000000000001d5ffffffe5ec324924489504809000000000000000000787fff000000000002424800001f8484800000001fffffffc001f0000e4001fc8003e00030008400000ffc100008020812000000000000000002000000001e7fffffb902484800000000fff081108000000000000000800000003b7fffdeffe1fffd028200000000005fff7ffc9c00000001024000000007fff22000dde40003ffdffffc9200001ffe18400c8480000000004000003efffffffffffc040007ff002003fdf93a4008080180000244000000e001001fe007f0c03000000001f9c000000e802001e000409248000101221000000000000000000ffde0000fe1ffd000000000000001ffffff806880007b7fd100000fa0007fa0000fcffddfc2800001ecfd00000000000001fdd100000001ffeffffa20000007fffffffffcf001400036c8001fcf0f900240007e492124920920800020000001f81242481249249049244924912124248951249249248000000000000000000000000000000000000000001fffffdffffffffff9092a484924924921244000800000000000000efffc9212492491122496491240892000000000000000000000000000ffe7f0007f2492480000001ff0240000ff00080124909249248040000000000000fb8007f000ffb248003fefe00a12025540000004002000005ffffefffbfffffffffffbfffff048001ff02420007821242481248000000003ffc03fc20120800000007f800010492402000000057fc4000000801c000000040000100120003000003ffe0000ca4f201c3fff9500007f812400003800230000040000fffffe2ffffffebfff600042024840084000000100000000000f997f015e6007d0000e100006c908489242121209220000000000000000000000000bffffff7fffffffffdfffffe00000480000000000000102090924908048414200094830212000000040002020224810891000080000200051004081001020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000080000000000240200000000000000000000000000000000000000000000007fffebfcbfffbe7d5392f7f9ff0d3fa7d6db77be317effe73ff08fe796ffd5d77fbdffbfffffdff99277e7fffffe7f1ffffbdf060000000ffbbf80409249249200000000001cc81249242005000000003ffffc01000003c0481240000007f0080025484800400003ffc2640000c003f8004c0007ff8800c208a4400003ff000002924000001ffa000820000007ffcf92240020012403fff7890007ffe206002010000077ffffd003e0090851842a249242126490140000000000000000000000003fffffffdfffff3fff9fe1e37bc7fc7c3de010000ff81ff8f21feb41080000000007f7fc8001f900f0000ffa40390003c9000cff8449001e407f8210849000000fe7fce04424000000003feff28000f51490000007c0801c20252000f4801e012092c2492249121000000400000000000000001fbfffffffffffcf088000007f7ffe494924891249260000000000007fffffa403f848020000000fdfff17fe807f008412480410122000000000000000001f7ffff7ffe49200000007ffff0f2400001ff0922400000003f9090000ffff80152492040092000000000000000fffff8000000000000000001ffffffffff9200073f1fe447fffc00000d1e00617f948000006fc8c3fe4007e4288444000400007a10001fc040949000020001dc21ffc5fdfdf22200003ff8222122800000000fffff7fff81094448800000000004000000ff5efdf5d7e920400757801800fe048005d6f92000001fe4924921088a9100095090000000000000018000000000007ffbfffff47feffff7ffffffffffffff9c124849200000000000fdffc1008000000000000007ff87ffff8001f822000e04800002ec92489249000011000003e0e00c00240000000000000000007fffffffffffeffc8491540001f20100803c212481210849000000000200000000001fe1fcfffff00241012492492449091202400000000010000000000003ffffffaff003f80040004092480084121010000000100000000000003ffffc1f2000e7ffcffffffffff87bffc2003f0060000ec001c6000202030101f8200cf800060001800000009000000000c1013fe62050001c30000d000073000210001f80ce1ff92500000e4940000f24889424010000000000ffdc0f6000ffe400120048007801f2400000320840640a8000a000df81f24000065400025400003ca90000325480001920000e0a00000018000000801000012092140000000092124440000000000ffff924924600000000000000000007f80080002100200002124000000000000000000000000001fe0007fff8004000010000c020c4000793222004001fe08014800000ff0ffe000600400d00303f80100201e404401102044081020080204444408888000fc02020248406208100101800003fc0220c800003c000014900008003fc3fff87c000000202000202000800040100014900000367ffc0000000340019c00ffe0000003001f0e102000040000040320001d00001ef8001c8000690000d9ce400001a006180001be000c001900032000001c8001240000003f3fa004ff00060000000800000100010001800248000003fa4000201fff000007200008040014001e7f3e11000880100007fc200004203f48020000000007cd0003c9e00000000210080000f8001800783fd008020c00000050000f009000080008000492000000d00009fc8000064900000fa0009c00292480000003092490000000001c7ff0000c008080003a0200ff3e48000001f800066000900008000c00140001fc3c80001c3ffff0000c80003920000007fe400f001740000612000000ec0000490000007b6f0000852000000ee01fff00008001100220000444f242420060001c02500000810000e409000003e0792020010008001f40000210000a120400000007c0020008801e000c0e007c00000000000000000c9a4900000fe0001404002000001f0000024900000004a481090900000000000000bfffffe007fe4800200080001248a00000003ff92000000007c800350902000000000000000003fffbffdcfc1200007e4a0000f0007a2048200000000000000000000000000000000ffffffc7f0fc000000000000000002001790900001bfc00a52490000000000003ffffe4802003f8400001e4924000000001fffff924000000f90001f5ff92000400000f800000008608408420000000020000000000ffffddff00ffe7cfffffe007dfe03a9c2811801001820008100000000040000d082fbf79bffff900000f74c7800000000000000000007dfe410400a00000007ffffff7efc8001f7ff8700000400000120006cfdd601e040007fffffff001bfe00000dfbffffdc1ffffff00000001240020240040000000000000000000006ffff544fdffbfffff9dfffffffdfc002000200900000007ffffffff7ffc924a0000017faefe5620003fff4080844892000000003ffffff2510001b728888000002ff920004180104924924412242509090004106000000000000000000000000000000000002f7fffdffe603e4ffffffff7fffaefffff7fffef7b7fce88fbfe722200000dfffe424804912489124922492411000000000000000000000000000fffffffffdfffff2082882042448000000000000001bffffffff0489248409110c00000000000000002ffffffff7ffff80000001fefffe1001ffc7dfc57efffcc000ebefffb6908003ffd48900403c003fc0e00bfffff1c1200000007d7d7fdbfefbeb9fffe1cc07fffcff9c0bff498007ffffbfff003fffffff24800007fefffffe4000013ffffff21224870000000bffffedffe460005ffa000020d80000007fecff3f3fd9fbf7f3defffff042112124801b000000000075f77dff5ffed5bfffffffffa1282240600000007b7fffff20000000785808920000000005ffffffe1ff00003fffe1ffc07fddfffeffe000000000000000000000000000000320000042588240003fe9003c000211081000000000fdfffff2400003f801440001fe120017fcc48800000007fffbffdfd9fffffeb08000074800000000fffff10400080400000000800000067ffe0007fc0080000000000000060000000000081fffe1000900000180c4902424900920000000000000000f9fdffc492480209000000000000000070010c02261249000000000000000000021e1007c0088000000006041020201fe01082078300003fbfd00e427938108005fe43c0c24000190c000fffe03c08fc1fc48201000188007f1249200000019f000000000000000000000000000000000000000007e0002492120200000f0044800087c00084007e80020002070403a924924924924924924900000000004000000000000000000003f39008000003ec81000000077fe5009020249041092492492492492424200000000000000000000000000080000000000000000000000000001fffffffffc039e400020006048908000000010000001fffffe48000020007e0124208000000000000000000000000030103e8000400000000000103ff248000018002080240800ff92424889210000400000007cf202492484922449480126490092640080002000000000000000000000000000001bafffffc007f0022492002000001f84494000ffff404090048400000010000000ffffffe1fc0000040000bf38020448001ff878020004000001000000fff99c480600000000003ffc9001c0000003841000000000001f80000012603e900324001092524901090240490000000000000000003f7f8007e000000000000000000000794922424800000000000000003ff7fc09094244909248200000000000000000007ffff17840084000a30249124220ca24924848484000000000102402480000000000000000000000000000000000000000000000000000000000000000000003bfffeffe001e01e2000388000002481002092012400000000000000000000001f03c000000000d0000000000000000000000039c00fffe004000c004800000007bfffe40890920124000000000000007fce0000384901849000002000001bfc008401006900900984908841110000104002410e101200800000000000000000000000000000000000000000000000000000000000000000000000000000000a1ffb3ffffffdbf7f801e000000000000000000000000002208fc0000000000000000000007fff7ffffffc005ba03ffffc2003ffe40003ffa400e0000008c0000038000000003ffc0000001282482b00000c0003e9f77fdffdffdfbffd7ffff7ffbef93848904248900000000800007ffcfdfffb800000000102124801000840810842484408501251200000000000000000000000400000000000180000000000000000003febfffffffffeffffffffff8000001280049249092489244924882249249241200000000000000000000000000000007fe7ffdfe78077f00400100480010c0400001ce900900004000fbd7a8ca0924800500121249200109009212004092a40240124882440124219249208180120000000000000000000000000000700000000000000000000000018bffff98de2d3cfbeff33fbf9e01000001fefc7ec00002000000000000000680000000000000000000000000000000000000000041a800000000000000000404000000000001000010000010000000094000000000000040000000000000002000003000020008844044400c0c008078000000000010000000000000000000000000000000fdaffffec810902000000bfffffc00084804020400000000000000000000036ffd6ffffd2aaf9ffff20000000000000000000000703ffc7c041710480492424880092092490000000000000000000000000000000003fd9fae06ffb67f2544c1212492484920010000000000000001d98cc1210924924901000000000001cfc8492000000003ffff780000064000920010000000001dcfff000003fffffe0afe7f7feb77ffffc6f82000f057f6ffffe38ffe0200f057f6fe19f97ff63c0024000200efffc4c4000024800000800001ff01004920000920926000000000000000003ff810000000000000000000124800200140000003f40080800004008880810080000010400048049021285280f00480000124000112480000010009008849240204a0024924008900001800000000020000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000fb3a3fffffba3fc9dbe47b7c53d2bf1dc09f49825b7fff5fcee7ff7f0801ff40c000000000000000000089920924924904924000000000000000000000001fffbffffc7874848c8000000007fffffe1fc205c90492404924800000000000000000007fe7fc01fff9087ffc03f9800efc04000007fffffffdfef82c0329a7c1f622100007fd3fb1200003ffec4007fd8080000000000b7ffffffffe53ec000ffbfffec480801fa74b079500780984580000b100006c002780a0f125000600202100003cfffe49109042088000002000001ffffbffd9248492a492000000000000001ffff7ffff03e800fc08001b800000414002039000007f2000c910000c003ff90912000010003fe4900008001fc84091044800040000ff3fce4900000003c042001524400000000000037fffe07ffc00445a4003f407e03c04248400003ff200824000001fe0000003ffe807a491200000033ffffff892492492240000000000017fffe488400000003ffc8491214000000ce4920000003ffc9224000003f9ff1fe000000828202000000007bfffffffff7fffe40210c088cc822240000000000003bfebffffff000924249200020049204924800000000004000000000000000001001ffbff7ffffbfffcc2129225400000000ffffff7000800000ffc1881a10fe01e09003f848440000070924081092040480000000000000002490001801801b00000000f8481200000000f7fe0202026498101021240000000000008000004b7f9f6fdffffdbffd79fbffff7febff8050003241000000000fbffff9f00ffffe48001c801fc9200000f3fffca89000001fffff9384800001fbfff8000092492240000240000fff807f98000099024c211003200000000000007fffffcfff807ff8052400000003fff57fbffffbffffc808a4924920924889200000000000000f807c80180000007f308093264240924402245a240800000800000000036fffbfe424920111017100000000007f9fff980007ff8010000004ff9ff59ff00dfffdff801f0000101000407e10400007fff7fe044092421200000000000000ffffbffafffffff403c800f2484922449000000000af3fffffe124084924922489248000000000000002000000000000fbffffeffb7f807e7e1fefffe4001e00088000010001000000808001000800000000092092409201200240c81000048000001240000000000000000000000000000100000000000000000000000003fd7fcfdfffbf7fadfffe7fffc44000120000041200040000101210000000000000000000ffc0000fff7ffffff0000003ef80000000000000000010000000800000000000000000001944801dedf97dfb9c003000000001a1bc100012001fefce494404007fff24000fe03afc8800000f77f3e020000000000001ffffffd9dff00f8002fff6c000920000000000000001ffddfff0f92d499740000000f7ffffffff36a001fcda01fec80000dfffe12007c387a80000e14000001a080001ffff624880000000007dfe5224888800240000000000000003ff5ffff00340000c945d04000000000007dff87e59124000001defff88800000000001f6bad60b1248881000000003ffffaebf0512a1100000003ffffc0ac4884020800000000000001effaa6fd3fffef040401580382488924440100404200000000000000000000000f9fefffffed556ffffffc7c070fd00680000007ffce8801ff403e39ff21249220000007fffffe10000008202120007002afbdbf98000104124800007f83c07f00ffff3e10000000000000000000000000003e4003fca22449100000100000007ffbfffff4412000010080003eefffffce8901001fffff7fff24900344003fff449001003bfbfff911224920000000000001ffafffffffffcfa01ffd01f22120000001fffffe5007ffe500bc8200fffca445400000037fffe5244800007fd7948a8000002d9ffffe522200001ffffcae8100fffd2a04480000001fffff9403f28480007de44044120000003fcfcf2007fffa200001fdfee1003fffc8000f84029044422c12080000000000000001f3b7effffffbfe895220000007ff249000019ffffd224000001e124800000f000490924921242248924448894892000000000000000a6480000000000003fbf57fdeffffffffffffffff7fffd7924001e42408449082a2200000000000402000001ffffff3ffffe000000242425492408924892489749112124424800000000000000006000000000000007ffffffffff80448800037fffd20002801200108040000000003fbe00042400001ec84800003f024890000017fc10001b6880800001f00210000007d848121000000003ffffd000000024801242480000000005fff5ffe0000000001ffffffffc8240888922491249080000000000000000effc9ff2481240000006124824100000000b7ff3c2408409241244200000000000003fffeffff6dfdfd84900000c24a48048001100000000000000000000ffffffffffff7fffffff7900000000000187e1000000013080211092480000000000000000001fffff7fffff3dfbf8400001ce00000000084140000024e9ffe4fff48900403ffc3810422250000000080001bffbf7fecf0a048f4a03e01580000003fffa007ff802000007fb012120491049000000000000005ffffffffffc2000fd0124480000003f80042440001e7ffc9000037efc03709100020006f80000002120012124b8002484900000000000000000000000fffffffffff20072400800800000000000000007fffff8100000003fffca661000000600084060249122200000001f6cffeeea12092049249249242492488495249249244cba524926424924924912492404900004200080100000000000000000000000000000000000000007ffbff7fff90fffe13ff8ff20490040003fffe009241104492400001300000003fefff9f920001ffc07080007fff00849112000001f980017f212922400001fffe6649240000fffffff812425484910440000000000003effe7ffaffff078000024000000003ab7edfef5f5ff24800001fffff8081078401f3f449200000fa411080000003fffffcff7f7f7fffffa01a200001ef867c201ffc80407fc9000f9fc3d000006fffddefffffffbffffffef6fffffffffffd48100000000ffdfff4002491000001ffe000007ffff000810925c00000001fffffffff0024800000000ebfe7fffff924423000006d5ff784920000005ff804849124000000000003ffe06ffc0000480c00082242444804490842010108424800000000000000080000000000000000000000000007ffdffdff887ffeffffbdfeffffe1fe484112492490000000000000000000007ffffffffffffff6bfffffffe440924410490000000000000dfffefff243ffa4800003fffff848448921024806000000000003fffe0007ffff00000000ff7f8000000001004109248900000001ff280c0a2000007ff020924f04000000028007fe000000000002000000300000000020000a081204b10122044402244480002000000000000200000000001ffffffffff3fdf7fffddffe807200ff901ff024811212044891000000000000000000ffcffffffcb2244000013f9204000003fb80240927842490c081200092455480202420012440821224024924921c84922040924909181324200000000000000000000000000000000000000000000000100000000000000000000fffff3ffbffffdfffffe7fffffefffabff77fffffffff5ff9120001800000902249524924924809244920811248209040000200000000000000000000000000003fffffbefffbcffffdf3ffffff000ff8000003ffe40007ef000090418244a8915112000080424400000000000000000000000001fbdfff7fffff9cf7ffffc07280240003e01c040001e48000c00ff8288003bf201007e0a1a400006007fbffbfe0091100000001ef18249210889524000000000077ffff209084922492249000000000000000074ff77d5fefefc3f420005f80308100fe07d77fffffffffff25241244112000000005200000007ffffffdfffe00f0130924000007e492000007bd0492224000000049241249257c0924910248381244924490024c20484908100000000000000000000000000000000000000000bfffffeffffefffffbbf7ffdffefef9e5dfee007fe78412105c090000000000fedffeff204a921102000492009090884008040000000000000000000000000000002fff7f9f7ffffeaffffebffffd5040c91100000000fffaa0924924440000000fe000fe0a40900924924810900249222e88010000000000000000000000000000000007dfffffa1f0bf000101124000000000007eff7f000005ff6209240000000fbffffde00007fc00fffce060807f81248020007fc93ffff95c2001e9100000fa490240092a48924920910920488110008091240400000004000000000000500000000000000000000000000007ffffffff77fffffffffffff7fff7ffffffee042480049240400900049c22000000002e4009040200000000000000000000000000000000000000000000000dffffafbfbfffdfffffffff6fbfff7fef7fffffdfe7fbbfffffffff7ffffdfebfffe07c92412800000003f92424922460808000000000001fdfffe48000001ffffc92220000001dffc02010812a4109209095200904804211200000080000000000000000000000000000007ffffeffbeffffffef7ffffbfffe152d2402092520000000000000000000003bffdfffffffa807e01f24921200000001f5fbffe7f000044200007ff800e000c0192488900000000fffbf249200003fc0000ffa4804001ffe4924600200007fffffc00100044800004fffc60000649092481108912220000000000000000000001dffffffff5adffdf5b7ffffbff092110924000000100000ffeff5ff027e491240400040001002000000000011000003801fbf7fffff5f203fac02800800000007fefed802512200003bfe7c0000000a0007ffffe0009448124894000000000003a44000000ffc3bc0008000000128900007dd00251212480000000000000003fefffffffff00009449244894800000000000000003feff3febfffff4800000103fc01fc00002000449220000000200003fc3c0000001922424000007f003efe0cc092490249248849212240000000000000007ffffffffe480000018fff013d20001ff20007f08003fe100001dfff980001ffffffca4000ffffdfc3f8007f20031002080f3fe12003e030900880000077ff9102241000000001bfffff8003f84901908200000001bfff8249249244000000006ff902440892000000001bc3fe1e0040012120000000001fbf2024921209254912492240100000000000000000fffffffffff0c8040ff2001c07c8124001fc007c844400000005ffffde4000df9000fe03806440017fe10003209000007ff409ff809020007ffcc8048a00003ffff7ffffffc924000001e7b2400a4400000000000fbad03f3242200000000400000fffffdffdaffffffff900000ff05fc000787839f2c81d99ffffca1f20720003c1849100022491121000000000000000003ffffffe4848421204c92492252110000000002600000000007ffffffff83fc904400000001fdff801fff9200cc00402040000001f8702152492000000001fffffdffff9200001fff0000012401000000fff12049024424210004809000000000000004000000000001ffffffffe7f3f3c73e0490200012109240000000000000000007fdffff9801801effe00104000200000000033ec00c8007920491092106420000000000000000007fffeffffffdfbfffffffffe0800000003fc04c248800000003effff840924448304800000000000003ffff824c002491200000000003fb80103f307fc07e4480001f248084000000007efc801ff8800000000000000100ffffcc812492492491248000000000000007fffffe4003ffffc8090210122112080000000000000000000efffffffafffffff00224242490040000000000003ffffdfcfffff2492480000003fe124000001ff392492484804811240000000000000007fffffffff20003ff32440001f924800007fcf87f9ffffffffca24904448000000000000000006fe6feeffffffbc02002410000002001e7ffcffffe111124400022400000000000000000000000000000104cffbff3fffffffec001e0401000075481008124100010000000000000000007f5fbffe6fbffffbfc342a400170cf2492160244908820800000700000000000000007ff5ae7ff7d7f7ffffebfff004800048484001000000ff7ffffffe1090248492a2a080084012248004480200800000000000000004000000000000000fffffffffeffffffff3fffffffffffe73bef9f849c24920072000003ffff87c288100006e7debbfffffffea4000001ffffffffc2003fffff37fce07f9210224811200000000017fff210017f811249000000000001fe7f7c83c0024000049249809109000204048804081012492041040000902040e49100000000000000000000000000000000000000000000000000000000000000000000ebffbbdfeffff87f7fffff62fffffffffefff4fffffc361be7ffffdffeffffffbf000fc0003ffe1284490000000003fffc935000090c24900100000fffe7902200000fffffdffffffaf7c20fe07fe00003fefde12410000fe01f04003fffffbf000490089105c40890489492000000000000000000000ffffffffffff7fffffffffe012440000000fff250000000000ffffffc9400000f7ffc011524880000403ffbffeffc00080192240424ba480f8000800000003ffaefdddefbfffffefffff7ffd2a42224000a00001ff28018004009e112491000080000000000020000022000000000001ffffffdfdffd7f80007ffc0800611025012492480000000000000000000000bff7fbaffffffffffc03fff807fe009202204010440248492048012480924840000000000000000004000000000fff3ffffff7fffbffffffffffffff900fe403e001f4000020020a49248ca8880002000077ffc284444490000040003f7fff7e6c210884ad9844400000000000000000000003ffffffffffffff00010080400088100000000000000000000003f0cffffdfff6200003fff020800100fffff7f3d50400900248220800000000000001fff8010ff08003ffffe2490484412400000000007efff0389249200000003feffe7f80100408200000006fffffbffeffff300221ffef5f7ffffff7a3f7fff800000a00000000000000000000000400badfcbef7fb421bffb7e3cfefe535ffdbfb7ffffff6fffefffffffebfffff3fdffefe00800000000017fffffffffadff7ffa7fe0016000000040000040012242000000000000000028000003f5fff76bfbfffffffe3ffffffffffdffffffd7f7ffbffffffff5eff5ff86e729004440000088000003feeffc92092480000003ffc204004110000009000001ffffe4242000000000fffff03f88004020848000000000000000000000000000000000ffffffffbfffffffffbfffffbc12440000000001fbbfff7cffc9308900000f7ffe20000000ce7fed00003c8400422220900089000000008000003ffff3feffffffe4c4010482484422000000000002400002f77fe7bffcfff7f092120424841200924f8054492441200008249109204108089110201000000000000000000000000000000000000000000000000080000000000001ffffffb7fffdffe57dffffdc3fff7fb75ffe7fffff3ffffffeff83ffeff9204000800000412480024010444850004092224481010848220220901241208020010000000000000000000000000000000000000000000000000140002000000000000000007ff3fdf7ffafe7beffffb7fffffffffff8ffeb6ef7ff7fffffffffff7ffffddfffbffffdfdfdfefe1fdfffffbbfffffdfefffff7f890890000000027e9efffff7ffffffff820a20000000924010000000011000450011005438110000000000000000000000000000000000000000007ff7ff7f7ceffff7f0124003000200082002480200108808800890002002000220080000000000000000000000000000007fffff4fffff7fffffff5ffe7fffffff1fd7fff1004a009201244480000000000005fff7ffffffffeff7b003fe0100822010003ef7eeff7fff981040912108801910211200000000000000000000001200000006fffffffffffbf7baffffff5fff888884012024910000000000000003000000fe7ffdfffffffff7eeee0124214a0029248108849204889242209242104489212480911252412209004024499220492000000000000000000000000000000000000000000000000000100000000000000000ffefffffffdfffffffbffafffffffff3c0ffffffffef7ff9f7fbfffbffffffffeffffffff6ffbfff924a48492488892000000000007ff2fff92472486264909112400400000000007ff37ffc20000243c089100007f6fff966001242492484248492402215248240905d09204102025209248841242444248020000000000000000000000000000000000000001000000000000000000fb3dfff5dbffabfef1ff737cbfffbffffffefffff7fffffff6012420000438492490900900883022a492090044448442449248892421212480408000000000000000000000000000000000000000000001ffcefef7f77ffeeffffff7ffff3fffffbff0800800006007dfffbffa87ff7feeffe00049000012492108400908012401220090048023f0924e1088212404920249080248042050800000000000000000000000000000000000000000000000000000000000000300000000000000000003ffe6fffeffffffffffff1fe3dfffffefff7fcdfffdfffefffff87000000000000000801004000010000f0000000242100933004249212440101200224400049200200810008180400404020110082100040002004800020409210008090020040022041001040202000000000000000000400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001fdffff7ffffffffdffffefffef7fffbdffdf2ff73bfefffeefbffffabeffffffdff7fbfffbffedfefffffffffbe7ffd9ff6fefffeff7f7ffdbffdfffff7ffffb639e7fffff7fffdffbbdffffeffffffff8000001fff007e1f8000800000c8220001fffef62664249241229245229249000005fff00400010200000400412484928000000000000000000000000ffff7ffffad3ffffffffafffffff907090212a492124a92492449124912200c0180000000003000000000000000fcfcfe7fffd2dc200f800040400020100090108220108292220000000000000000000000faaaef7be3fffddffc12109846144480000000080000007ffffeffc1248440000000fffffc912400003fffe01c204922a480000000007ffffc912490000000007ffffff210000ffffffc24888924022480000000000000003ffff7fffddfff3bfffeffffffe4248240000000076fefffe120181101000000000000007ff5ffffff94400460800000000020402200950100000000000000031cfe7ff6ff7e7bfd90000000003fff8200000bfffc384925442070000003e8049454000000befff12400016781f02444800000007fffff87c9400003fffc81249249249254481842254922225d2892492000000000000000000000000000003fffffff9bff9e010804502a00030000000007c1fe0808248800000001ffffffff7ff80412400000000ffff942208044824000000000057fffcbffbffff92500001fd6fffd2011000000fdffebfffffb00921248492091811122400000000000000000019fffffc00ff242446102424922480000010000000000e7f9dffe7ffff20400001ffcd001ffe492220000000001f3d7ff7fffe408920ba02210800000000000000000003fffeffffff8041249500049124492249120224924920000000000000000000000000bf7fbfffbe11000006001248080000000007bdfffffd00020000377adffbfbf500284480001c00007a124924924928000001200000001fe00590120080002401242200088408000000000000000000000000000000000001ffeb76ffffeffffefffffe000380ff4200800ff203c20000fe43fe24120224881249000000000000000fffbdfeffffffffc048481240900420000044000003fffffff7ffffe00112200000100007ffffff9fffffe001bc000889240810000000000000ffffffffffffddf90484801002492092212049244a000000000000000000000003fffff9fcffe020000000003fffffffe80000000000ffdfff848400007924000800017e3fff2112444a00000007eaffc909249212441091082422524900000004000000000000003ffdffdfebffc3ffd781261048110900000020000001fffeffc9000242400924924811222401400000000000000001fffff60000003fff24925515540000000d1ef20fff440242520000000000002010000003ffefeffbfcfff80277b2f7fff602000000144424924924800000000a0000007fffcffc029010924a4000000000000000c0002000007fffd7ffdfefeffafff7ffeef0920110812482bc091048644801240882490888892421249484800000000000000000000000000000000e0000000000000007e5ffffe7fe7effff400a0121000040005ff3fc00804400000000003ffffe408000801244921249248000000000000001000000000bffdd3ffff080c000000000ffffa2400000c0fffde3fedfdfffffffffeffefffe0400000402000200000fd7e19003ffdff7ffffffbfe404912e924492480000000000003fffffc0200001fe4074924000801fe4400348400000fbe7f0010020003a0002004003fe0020061248800000fbc008c0002000000000000027fbee03800000003800100000001000003fff7e7ffc0003fff82003fffc0009092491248b88000020010000000000000000000000000002000000000000007ffeffffffffffc912400200480001000000001fbff30ffe10491242000000000fe09120000078420000022010210009210090104122121248082412039111212089212100000000000000000000000000000000000000000000000000000000000000000000ef3dfdfffffffc0900248000000001ffffe1402000004810909087e1002490000049100a8489205d00084004242402214000800000000008100801082000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000047ffffffff9bfffff7bfdffbfffffffffefeffffffffff3f7b7cffffdffffffff7ffffefffffffff7fffffffffbbffffc01100000000009ffc3e0000000000201024eb80a8300e012022496090001d011001102606001045d201000490482000408090020000000000c0200009111000000400090002000000092000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f3ffdfbbfd7fffeca4e1ffddef4733fc3e7ffffbfffdd5fffffffbfffbfdffc9dfffd9fe1effffc0000024912010200484804241092404a40904000000000000000800000000000000000000000001b9a7ffffbfffe7df7fe12102108000000007cc000003830048000002400442404924004000000000000000000000000000001ffffffffefffffffc100249254208080480000000000000000000000000000001ffffef7fff8082581024924244841100208202448420810200100008000000000000000000000000000000000000000000000000000000003fffffffffffffffffffe7ffffdfeffff7fffffffffff000040000080010242402002002101500600448840200004049004120011008100000000000000000000000000000000000000000000000000000000001f61ffed7eeffbf6bd7fec0fff7ff9effdfffdff808000000000000000003ffbfffffffff249008001e10084924912400000010000000ffffffffffffc1008422124880121200000000020000000001fffe788000001ff7dffefc8804048000000000007fffefffe3f77df8404904202004200000000001000037fefdf7fdbffffffffffffffffff94822e200004000000400003ffffdfffffffff92220124924800000010000000fbbfffd57ffff7e488ba0010000bff77ec08008000000000000001ffffef3fffff7efffe0108011100010000000000000030002000000000fffffffffffffffffbfffffffef7df3bfb00222a0490000000092400000000000000000000000037fffffffefdf3fffffffdedbbfff936fe8000000c0e02ca9445557e011200000000f5fbffffd01fe1e12200a840145500000000000000000300feb08c6400007f0000000000c100fa00690005e001210080001f804007fffba88924489249200000002010000003aebfc040739444922491124924900000018000001ffffbff0100000080017f9000000121340224222120000400002448000000000000000000a0000000000027fdf57e5fbf780040fc001007240944249224422240000000000000080000007dfffffbcc000ff20004184924444000900000000000400000003fdff92200400007f000820408204822524444920004400020000000008200000000001bcffff9f68f7ff7f204e120203800042301100008004489000000000100020000000001faf2e1fffffdfdffff80000000010884000000001ff08040000000000ebfc20000004821085092488800000000000067e7f0000008000802078400000080000000003e4200007fffc03f20423fe12090889242491742104000000008000000000000000000000000000000000000001fbffffeaddc89fdfbbbdff57efcfdbbebffffbfa01212492801240900000000000003fffbdffc0008001084000441212488404000000000000000003f9ffbdf9ff812100480000000000003fdf7fe5a000000000000080000000400000084900000802402400041da020420440000000000000000000000000000000000000000fc07f02649249244089000802000000000000000000002fffefec7fffbfff9cfe000000000000000000000007fffffbffffffff007820051004a01490001e108101126404492480000020000000007c9ff842054848000000600c00084204489000000007efbffffffdca00600024007ff21842102e0010000000003ff6ff7f926000b04201fff890842000000fd980920000484924924820400206008248104802028512444000022102491f8001000421002008000000000000000000000000000000000000000000000000000000020100000000000000000000fffddfdf0bf7ff7ffffffffbffffeffffde7ffffffffffe7fffffffffb2f7efffcfe1f9fff80ffffffe7ffffefbffef800000000007ffdffa0424002000108888000000000fff3ffbe48000f0e492492249204411084849126402000000000000000000800000000007fffffffff812484e4909c92048109064484873090000812905020100000000000000000000000100000000000000000000000100043ffffc2a70727ff8100001800062000007f807f7c0c88080000003f7fbdffff5fffffeff98092220904924440224924000000000020000007ffdcfffffcfffffcdfe01444800000000001ffe012892492249180000000000000000000003bf57ff0ffff003fffe4ffe1001c124405024480248042422409008100840c8924042449249000000000000000000000000000020000000000000104c000000000000000ffffff9ffffffd9ffffffc1ff80824118422e24992412082002092490000012048212480000000000000000000000000000002000000000000001fffbffd7f7fdfffff3f920800000000008000000410880010922024c840008000000000000000001ebfca4497488000000001ffdf4000000200000881040080011200020020010049c0008000000000040000000000000000000000000000000000000000000000000000007faf1ebef8d1f1fefc03c00000000000052af12209240000000000000075fbfffdffffbffffff7ee0926122e8aa8200000000007ffdff9f90400001fbfff41e5ffffffdbffff7ffe5e580003dffe7fffdfd9000000007fbf29bd28000fbfa00002800000000e07fff77fbf77dc002104000129902490020124848126480080124801520444111012048a498c402492445c4801908448048040924e0004000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000ffdf41b95f8ffdfdfc3fffeffffdafbfeda24900499092a2420a2245c4000000000000080000000017ffffcfffc0002492a0499008490248024204942052424088a88294905c2445c4c820000000000000000000000000000000000000000000000000000000000000040000003ffe1dfc0000000fe7debf79ffc5de900001ffffffbffdff9fe8e7deaae00000ff7febffff01badfe007ffff2ff2001fefffb8fe0800000177a5fbffec80010fffaf7ffffc40640000000000000ffd6bdffe96ffe92fff8000000af0000bbe000000000070008000000000000001affff900848241040084090020000000080000000007feceebfffff44400001fffffa001ffe80001ffff9400000000000000fd00002ebfffffd0000807ffff3f8124000000000000000000fffffe7f9fffc8212124918492124924924020000020000000000000007fe23b84300013e80000000000200000017fff17ef010918442448007824240810924f80000000000000000000000000000000000000220000000000007ffffffbff8fffff7f9fcffffffffbfeffffefbffc014000affc0406007fffff80002009110040b820001010801004000000000000000000000000000000000000000000000000000000000030100000000009000000000003fffefffffffffe57fff9ffeffffdddbfffefffffffffffffffddfd9fffffffffeeff1577ff7ffeffdfe488021021244222492109242420224649242448040200000000000000000000340000000000000000efffbfffbdefffff7fffffffd7ffc7effe0d4f01010000840000000000000000019ffffdfe7df09242040700401000000200000000100000000000000002000000000000001efffffffbfffffcfff92512249212122490200000000c00000003dfffffb4060084801004249424844bb266102432190192492490098030060495212212492492498000000000000000000000000000000000020000000000000000001ffa76efffffe7fffffffffffffc0000000000000ffffffffff0000080002018801008000000007000000016f84f4fffe3ffe5c667ffbff8829900000000403fdffffffeffff8381840020b4013480080000000000600000000000ffefffdbff77d727c50b49241091288000001000000000001ff8a0000801000102401212490420004248032082020012488048000000004000000000000000000000000000800004000000000000000003ff1ffffc3ffffebdfc0e00000003e0040ffca484800000000000000000001e43e5bffff3cffd5bffc21a1201200080000000040000000ffffeffff7912109220040000000000001f87fbfbfb9f9ff5ff7cff80000000000800280000130400c000000ff082524924881039249212409006c84921242099200000000000000000800000000000007ffcf7fbf8ffffff803ddffd0110481000000000000000000077f7ffc08001090000000000000000000000000bf7f7ef8922481049249249000000060000001ffffff8004849249010091200000000010000002f9bff9fe7c9211124409224924208924924000000000000200000000007db5fff3ffed6fff0442409204641012040220890101002493000001200000000000000000000000020000000000007fffffff7dffffffdff02642048046401046484000000000000010000000ffeb7fffe0001c921024000000080000000003fff909424000408000004000002000000007fffbfffff80000000000002007ff800000dff0014249244000800000003b9892492480000003c952040804484000100000000000000000001ff010324124000000000fe0002702024802800000007fa90090000000000003d7fe7ffe000000000000000000019840249001248084848808401c22180211c1380003101902800800800018808482c20804c0000064001844800004c0a000000000c0048001040080400300021400800000180042180030080004c0081400001321984981f3e006010bd0002608120092000042420c0010c08000103060800902900000000000000000000000000000048000000000000007bfcfaffffefffffffffffffffffffffffffffffffc3780003bf800000007fffffffffffc00fffffffffffffffffffffffffffffffffffff00017ff01f00
set_option maxHeartbeats 0 in
theorem no_occurrence_lost_or_repeated : citations.coverage = ⟨selectedOrdinals, true⟩ := by decide

/-- Two distinct source rows occupy this one paragraph address. -/
theorem two_paragraphs_45X_d_4 : citations.find (encodeKey "/us/usc/t26/s45X/d/4") =
    [⟨0,0,4676⟩,⟨0,0,4677⟩] := by decide
theorem ambiguous_45X_d_4 : classify (citations.find (encodeKey "/us/usc/t26/s45X/d/4")) = .multiple := by
  rw [two_paragraphs_45X_d_4]
  rfl

#print axioms statute_ok
#print axioms regulations_ok
#print axioms citations_ok
#print axioms every_included_query
#print axioms exact_lookup
#print axioms repeated_code_addresses
#print axioms no_occurrence_lost_or_repeated
#print axioms all_outcomes
#print axioms two_paragraphs_45X_d_4
#print axioms Tax.Section11.additive
#print axioms Tax.Section11.rate
#print axioms Tax.Section11.splitWithoutLoss
#print axioms Tax.Section11.fractionalBound

end Tax.Snapshot
