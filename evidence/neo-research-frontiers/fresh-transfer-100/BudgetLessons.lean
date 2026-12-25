import Lean

set_option maxHeartbeats 50000 in
theorem budget_lesson_0 : ∀ x y bound : Nat, x + y + 2 ≤ bound → x ≤ bound ∧ y ≤ bound := by
  grind
#print axioms budget_lesson_0

set_option maxHeartbeats 50000 in
theorem budget_lesson_1 : ∀ x y bound : Nat, x + y ≤ bound → x + 2 ≤ bound + 2 ∧ y ≤ bound := by
  grind
#print axioms budget_lesson_1

set_option maxHeartbeats 50000 in
theorem budget_lesson_2 : ∀ x y z bound : Nat, x + y + z ≤ bound → x + y ≤ bound ∧ z + 2 ≤ bound + 2 := by
  grind
#print axioms budget_lesson_2

set_option maxHeartbeats 50000 in
theorem budget_lesson_3 : ∀ x y bound : Nat, 2*x + y ≤ bound → x ≤ bound ∧ y ≤ bound := by
  grind
#print axioms budget_lesson_3

set_option maxHeartbeats 50000 in
theorem budget_lesson_4 : ∀ x y bound : Nat, x + y ≤ bound → y + 2 ≤ bound + 2 ∧ x ≤ bound := by
  grind
#print axioms budget_lesson_4

set_option maxHeartbeats 50000 in
theorem budget_lesson_5 : ∀ x y bound : Nat, x + y + 3 ≤ bound → x ≤ bound ∧ y ≤ bound := by
  grind
#print axioms budget_lesson_5

set_option maxHeartbeats 50000 in
theorem budget_lesson_6 : ∀ x y bound : Nat, x + y ≤ bound → x + 3 ≤ bound + 3 ∧ y ≤ bound := by
  grind
#print axioms budget_lesson_6

set_option maxHeartbeats 50000 in
theorem budget_lesson_7 : ∀ x y z bound : Nat, x + y + z ≤ bound → x + y ≤ bound ∧ z + 3 ≤ bound + 3 := by
  grind
#print axioms budget_lesson_7

set_option maxHeartbeats 50000 in
theorem budget_lesson_8 : ∀ x y bound : Nat, 3*x + y ≤ bound → x ≤ bound ∧ y ≤ bound := by
  grind
#print axioms budget_lesson_8

set_option maxHeartbeats 50000 in
theorem budget_lesson_9 : ∀ x y bound : Nat, x + y ≤ bound → y + 3 ≤ bound + 3 ∧ x ≤ bound := by
  grind
#print axioms budget_lesson_9

set_option maxHeartbeats 50000 in
theorem budget_lesson_10 : ∀ x y bound : Nat, x + y + 4 ≤ bound → x ≤ bound ∧ y ≤ bound := by
  grind
#print axioms budget_lesson_10

set_option maxHeartbeats 50000 in
theorem budget_lesson_11 : ∀ x y bound : Nat, x + y ≤ bound → x + 4 ≤ bound + 4 ∧ y ≤ bound := by
  grind
#print axioms budget_lesson_11

set_option maxHeartbeats 50000 in
theorem budget_lesson_12 : ∀ x y z bound : Nat, x + y + z ≤ bound → x + y ≤ bound ∧ z + 4 ≤ bound + 4 := by
  grind
#print axioms budget_lesson_12

set_option maxHeartbeats 50000 in
theorem budget_lesson_13 : ∀ x y bound : Nat, 4*x + y ≤ bound → x ≤ bound ∧ y ≤ bound := by
  grind
#print axioms budget_lesson_13

set_option maxHeartbeats 50000 in
theorem budget_lesson_14 : ∀ x y bound : Nat, x + y ≤ bound → y + 4 ≤ bound + 4 ∧ x ≤ bound := by
  grind
#print axioms budget_lesson_14

set_option maxHeartbeats 50000 in
theorem budget_lesson_15 : ∀ x y bound : Nat, x + y + 5 ≤ bound → x ≤ bound ∧ y ≤ bound := by
  grind
#print axioms budget_lesson_15

set_option maxHeartbeats 50000 in
theorem budget_lesson_16 : ∀ x y bound : Nat, x + y ≤ bound → x + 5 ≤ bound + 5 ∧ y ≤ bound := by
  grind
#print axioms budget_lesson_16

set_option maxHeartbeats 50000 in
theorem budget_lesson_17 : ∀ x y z bound : Nat, x + y + z ≤ bound → x + y ≤ bound ∧ z + 5 ≤ bound + 5 := by
  grind
#print axioms budget_lesson_17

set_option maxHeartbeats 50000 in
theorem budget_lesson_18 : ∀ x y bound : Nat, 5*x + y ≤ bound → x ≤ bound ∧ y ≤ bound := by
  grind
#print axioms budget_lesson_18

set_option maxHeartbeats 50000 in
theorem budget_lesson_19 : ∀ x y bound : Nat, x + y ≤ bound → y + 5 ≤ bound + 5 ∧ x ≤ bound := by
  grind
#print axioms budget_lesson_19

set_option maxHeartbeats 50000 in
theorem budget_lesson_20 : ∀ x y bound : Nat, x + y + 6 ≤ bound → x ≤ bound ∧ y ≤ bound := by
  grind
#print axioms budget_lesson_20

set_option maxHeartbeats 50000 in
theorem budget_lesson_21 : ∀ x y bound : Nat, x + y ≤ bound → x + 6 ≤ bound + 6 ∧ y ≤ bound := by
  grind
#print axioms budget_lesson_21

set_option maxHeartbeats 50000 in
theorem budget_lesson_22 : ∀ x y z bound : Nat, x + y + z ≤ bound → x + y ≤ bound ∧ z + 6 ≤ bound + 6 := by
  grind
#print axioms budget_lesson_22

set_option maxHeartbeats 50000 in
theorem budget_lesson_23 : ∀ x y bound : Nat, 6*x + y ≤ bound → x ≤ bound ∧ y ≤ bound := by
  grind
#print axioms budget_lesson_23

set_option maxHeartbeats 50000 in
theorem budget_lesson_24 : ∀ x y bound : Nat, x + y ≤ bound → y + 6 ≤ bound + 6 ∧ x ≤ bound := by
  grind
#print axioms budget_lesson_24

set_option maxHeartbeats 50000 in
theorem budget_lesson_25 : ∀ x y bound : Nat, x + y + 7 ≤ bound → x ≤ bound ∧ y ≤ bound := by
  grind
#print axioms budget_lesson_25

set_option maxHeartbeats 50000 in
theorem budget_lesson_26 : ∀ x y bound : Nat, x + y ≤ bound → x + 7 ≤ bound + 7 ∧ y ≤ bound := by
  grind
#print axioms budget_lesson_26

set_option maxHeartbeats 50000 in
theorem budget_lesson_27 : ∀ x y z bound : Nat, x + y + z ≤ bound → x + y ≤ bound ∧ z + 7 ≤ bound + 7 := by
  grind
#print axioms budget_lesson_27

set_option maxHeartbeats 50000 in
theorem budget_lesson_28 : ∀ x y bound : Nat, 7*x + y ≤ bound → x ≤ bound ∧ y ≤ bound := by
  grind
#print axioms budget_lesson_28

set_option maxHeartbeats 50000 in
theorem budget_lesson_29 : ∀ x y bound : Nat, x + y ≤ bound → y + 7 ≤ bound + 7 ∧ x ≤ bound := by
  grind
#print axioms budget_lesson_29

set_option maxHeartbeats 50000 in
theorem budget_lesson_30 : ∀ x y bound : Nat, x + y + 8 ≤ bound → x ≤ bound ∧ y ≤ bound := by
  grind
#print axioms budget_lesson_30

set_option maxHeartbeats 50000 in
theorem budget_lesson_31 : ∀ x y bound : Nat, x + y ≤ bound → x + 8 ≤ bound + 8 ∧ y ≤ bound := by
  grind
#print axioms budget_lesson_31

set_option maxHeartbeats 50000 in
theorem budget_lesson_32 : ∀ x y z bound : Nat, x + y + z ≤ bound → x + y ≤ bound ∧ z + 8 ≤ bound + 8 := by
  grind
#print axioms budget_lesson_32

set_option maxHeartbeats 50000 in
theorem budget_lesson_33 : ∀ x y bound : Nat, 8*x + y ≤ bound → x ≤ bound ∧ y ≤ bound := by
  grind
#print axioms budget_lesson_33

set_option maxHeartbeats 50000 in
theorem budget_lesson_34 : ∀ x y bound : Nat, x + y ≤ bound → y + 8 ≤ bound + 8 ∧ x ≤ bound := by
  grind
#print axioms budget_lesson_34

set_option maxHeartbeats 50000 in
theorem budget_lesson_35 : ∀ x y bound : Nat, x + y + 9 ≤ bound → x ≤ bound ∧ y ≤ bound := by
  grind
#print axioms budget_lesson_35

set_option maxHeartbeats 50000 in
theorem budget_lesson_36 : ∀ x y bound : Nat, x + y ≤ bound → x + 9 ≤ bound + 9 ∧ y ≤ bound := by
  grind
#print axioms budget_lesson_36

set_option maxHeartbeats 50000 in
theorem budget_lesson_37 : ∀ x y z bound : Nat, x + y + z ≤ bound → x + y ≤ bound ∧ z + 9 ≤ bound + 9 := by
  grind
#print axioms budget_lesson_37

set_option maxHeartbeats 50000 in
theorem budget_lesson_38 : ∀ x y bound : Nat, 9*x + y ≤ bound → x ≤ bound ∧ y ≤ bound := by
  grind
#print axioms budget_lesson_38

set_option maxHeartbeats 50000 in
theorem budget_lesson_39 : ∀ x y bound : Nat, x + y ≤ bound → y + 9 ≤ bound + 9 ∧ x ≤ bound := by
  grind
#print axioms budget_lesson_39

set_option maxHeartbeats 50000 in
theorem budget_lesson_40 : ∀ x y bound : Nat, x + y + 10 ≤ bound → x ≤ bound ∧ y ≤ bound := by
  grind
#print axioms budget_lesson_40

set_option maxHeartbeats 50000 in
theorem budget_lesson_41 : ∀ x y bound : Nat, x + y ≤ bound → x + 10 ≤ bound + 10 ∧ y ≤ bound := by
  grind
#print axioms budget_lesson_41

set_option maxHeartbeats 50000 in
theorem budget_lesson_42 : ∀ x y z bound : Nat, x + y + z ≤ bound → x + y ≤ bound ∧ z + 10 ≤ bound + 10 := by
  grind
#print axioms budget_lesson_42

set_option maxHeartbeats 50000 in
theorem budget_lesson_43 : ∀ x y bound : Nat, 10*x + y ≤ bound → x ≤ bound ∧ y ≤ bound := by
  grind
#print axioms budget_lesson_43

set_option maxHeartbeats 50000 in
theorem budget_lesson_44 : ∀ x y bound : Nat, x + y ≤ bound → y + 10 ≤ bound + 10 ∧ x ≤ bound := by
  grind
#print axioms budget_lesson_44

set_option maxHeartbeats 50000 in
theorem budget_lesson_45 : ∀ x y bound : Nat, x + y + 11 ≤ bound → x ≤ bound ∧ y ≤ bound := by
  grind
#print axioms budget_lesson_45

set_option maxHeartbeats 50000 in
theorem budget_lesson_46 : ∀ x y bound : Nat, x + y ≤ bound → x + 11 ≤ bound + 11 ∧ y ≤ bound := by
  grind
#print axioms budget_lesson_46

set_option maxHeartbeats 50000 in
theorem budget_lesson_47 : ∀ x y z bound : Nat, x + y + z ≤ bound → x + y ≤ bound ∧ z + 11 ≤ bound + 11 := by
  grind
#print axioms budget_lesson_47

set_option maxHeartbeats 50000 in
theorem budget_lesson_48 : ∀ x y bound : Nat, 11*x + y ≤ bound → x ≤ bound ∧ y ≤ bound := by
  grind
#print axioms budget_lesson_48

set_option maxHeartbeats 50000 in
theorem budget_lesson_49 : ∀ x y bound : Nat, x + y ≤ bound → y + 11 ≤ bound + 11 ∧ x ≤ bound := by
  grind
#print axioms budget_lesson_49

set_option maxHeartbeats 50000 in
theorem budget_lesson_50 : ∀ x y bound : Nat, x + y + 12 ≤ bound → x ≤ bound ∧ y ≤ bound := by
  grind
#print axioms budget_lesson_50

set_option maxHeartbeats 50000 in
theorem budget_lesson_51 : ∀ x y bound : Nat, x + y ≤ bound → x + 12 ≤ bound + 12 ∧ y ≤ bound := by
  grind
#print axioms budget_lesson_51

set_option maxHeartbeats 50000 in
theorem budget_lesson_52 : ∀ x y z bound : Nat, x + y + z ≤ bound → x + y ≤ bound ∧ z + 12 ≤ bound + 12 := by
  grind
#print axioms budget_lesson_52

set_option maxHeartbeats 50000 in
theorem budget_lesson_53 : ∀ x y bound : Nat, 12*x + y ≤ bound → x ≤ bound ∧ y ≤ bound := by
  grind
#print axioms budget_lesson_53

set_option maxHeartbeats 50000 in
theorem budget_lesson_54 : ∀ x y bound : Nat, x + y ≤ bound → y + 12 ≤ bound + 12 ∧ x ≤ bound := by
  grind
#print axioms budget_lesson_54

set_option maxHeartbeats 50000 in
theorem budget_lesson_55 : ∀ x y bound : Nat, x + y + 13 ≤ bound → x ≤ bound ∧ y ≤ bound := by
  grind
#print axioms budget_lesson_55

set_option maxHeartbeats 50000 in
theorem budget_lesson_56 : ∀ x y bound : Nat, x + y ≤ bound → x + 13 ≤ bound + 13 ∧ y ≤ bound := by
  grind
#print axioms budget_lesson_56

set_option maxHeartbeats 50000 in
theorem budget_lesson_57 : ∀ x y z bound : Nat, x + y + z ≤ bound → x + y ≤ bound ∧ z + 13 ≤ bound + 13 := by
  grind
#print axioms budget_lesson_57

set_option maxHeartbeats 50000 in
theorem budget_lesson_58 : ∀ x y bound : Nat, 13*x + y ≤ bound → x ≤ bound ∧ y ≤ bound := by
  grind
#print axioms budget_lesson_58

set_option maxHeartbeats 50000 in
theorem budget_lesson_59 : ∀ x y bound : Nat, x + y ≤ bound → y + 13 ≤ bound + 13 ∧ x ≤ bound := by
  grind
#print axioms budget_lesson_59

set_option maxHeartbeats 50000 in
theorem budget_lesson_60 : ∀ x y bound : Nat, x + y + 14 ≤ bound → x ≤ bound ∧ y ≤ bound := by
  grind
#print axioms budget_lesson_60

set_option maxHeartbeats 50000 in
theorem budget_lesson_61 : ∀ x y bound : Nat, x + y ≤ bound → x + 14 ≤ bound + 14 ∧ y ≤ bound := by
  grind
#print axioms budget_lesson_61

set_option maxHeartbeats 50000 in
theorem budget_lesson_62 : ∀ x y z bound : Nat, x + y + z ≤ bound → x + y ≤ bound ∧ z + 14 ≤ bound + 14 := by
  grind
#print axioms budget_lesson_62

set_option maxHeartbeats 50000 in
theorem budget_lesson_63 : ∀ x y bound : Nat, 14*x + y ≤ bound → x ≤ bound ∧ y ≤ bound := by
  grind
#print axioms budget_lesson_63

set_option maxHeartbeats 50000 in
theorem budget_lesson_64 : ∀ x y bound : Nat, x + y ≤ bound → y + 14 ≤ bound + 14 ∧ x ≤ bound := by
  grind
#print axioms budget_lesson_64

set_option maxHeartbeats 50000 in
theorem budget_lesson_65 : ∀ x y bound : Nat, x + y + 15 ≤ bound → x ≤ bound ∧ y ≤ bound := by
  grind
#print axioms budget_lesson_65

set_option maxHeartbeats 50000 in
theorem budget_lesson_66 : ∀ x y bound : Nat, x + y ≤ bound → x + 15 ≤ bound + 15 ∧ y ≤ bound := by
  grind
#print axioms budget_lesson_66

set_option maxHeartbeats 50000 in
theorem budget_lesson_67 : ∀ x y z bound : Nat, x + y + z ≤ bound → x + y ≤ bound ∧ z + 15 ≤ bound + 15 := by
  grind
#print axioms budget_lesson_67

set_option maxHeartbeats 50000 in
theorem budget_lesson_68 : ∀ x y bound : Nat, 15*x + y ≤ bound → x ≤ bound ∧ y ≤ bound := by
  grind
#print axioms budget_lesson_68

set_option maxHeartbeats 50000 in
theorem budget_lesson_69 : ∀ x y bound : Nat, x + y ≤ bound → y + 15 ≤ bound + 15 ∧ x ≤ bound := by
  grind
#print axioms budget_lesson_69

set_option maxHeartbeats 50000 in
theorem budget_lesson_70 : ∀ x y bound : Nat, x + y + 16 ≤ bound → x ≤ bound ∧ y ≤ bound := by
  grind
#print axioms budget_lesson_70

set_option maxHeartbeats 50000 in
theorem budget_lesson_71 : ∀ x y bound : Nat, x + y ≤ bound → x + 16 ≤ bound + 16 ∧ y ≤ bound := by
  grind
#print axioms budget_lesson_71

set_option maxHeartbeats 50000 in
theorem budget_lesson_72 : ∀ x y z bound : Nat, x + y + z ≤ bound → x + y ≤ bound ∧ z + 16 ≤ bound + 16 := by
  grind
#print axioms budget_lesson_72

set_option maxHeartbeats 50000 in
theorem budget_lesson_73 : ∀ x y bound : Nat, 16*x + y ≤ bound → x ≤ bound ∧ y ≤ bound := by
  grind
#print axioms budget_lesson_73

set_option maxHeartbeats 50000 in
theorem budget_lesson_74 : ∀ x y bound : Nat, x + y ≤ bound → y + 16 ≤ bound + 16 ∧ x ≤ bound := by
  grind
#print axioms budget_lesson_74

set_option maxHeartbeats 50000 in
theorem budget_lesson_75 : ∀ x y bound : Nat, x + y + 17 ≤ bound → x ≤ bound ∧ y ≤ bound := by
  grind
#print axioms budget_lesson_75

set_option maxHeartbeats 50000 in
theorem budget_lesson_76 : ∀ x y bound : Nat, x + y ≤ bound → x + 17 ≤ bound + 17 ∧ y ≤ bound := by
  grind
#print axioms budget_lesson_76

set_option maxHeartbeats 50000 in
theorem budget_lesson_77 : ∀ x y z bound : Nat, x + y + z ≤ bound → x + y ≤ bound ∧ z + 17 ≤ bound + 17 := by
  grind
#print axioms budget_lesson_77

set_option maxHeartbeats 50000 in
theorem budget_lesson_78 : ∀ x y bound : Nat, 17*x + y ≤ bound → x ≤ bound ∧ y ≤ bound := by
  grind
#print axioms budget_lesson_78

set_option maxHeartbeats 50000 in
theorem budget_lesson_79 : ∀ x y bound : Nat, x + y ≤ bound → y + 17 ≤ bound + 17 ∧ x ≤ bound := by
  grind
#print axioms budget_lesson_79

set_option maxHeartbeats 50000 in
theorem budget_lesson_80 : ∀ x y bound : Nat, x + y + 18 ≤ bound → x ≤ bound ∧ y ≤ bound := by
  grind
#print axioms budget_lesson_80

set_option maxHeartbeats 50000 in
theorem budget_lesson_81 : ∀ x y bound : Nat, x + y ≤ bound → x + 18 ≤ bound + 18 ∧ y ≤ bound := by
  grind
#print axioms budget_lesson_81

set_option maxHeartbeats 50000 in
theorem budget_lesson_82 : ∀ x y z bound : Nat, x + y + z ≤ bound → x + y ≤ bound ∧ z + 18 ≤ bound + 18 := by
  grind
#print axioms budget_lesson_82

set_option maxHeartbeats 50000 in
theorem budget_lesson_83 : ∀ x y bound : Nat, 18*x + y ≤ bound → x ≤ bound ∧ y ≤ bound := by
  grind
#print axioms budget_lesson_83

set_option maxHeartbeats 50000 in
theorem budget_lesson_84 : ∀ x y bound : Nat, x + y ≤ bound → y + 18 ≤ bound + 18 ∧ x ≤ bound := by
  grind
#print axioms budget_lesson_84

set_option maxHeartbeats 50000 in
theorem budget_lesson_85 : ∀ x y bound : Nat, x + y + 19 ≤ bound → x ≤ bound ∧ y ≤ bound := by
  grind
#print axioms budget_lesson_85

set_option maxHeartbeats 50000 in
theorem budget_lesson_86 : ∀ x y bound : Nat, x + y ≤ bound → x + 19 ≤ bound + 19 ∧ y ≤ bound := by
  grind
#print axioms budget_lesson_86

set_option maxHeartbeats 50000 in
theorem budget_lesson_87 : ∀ x y z bound : Nat, x + y + z ≤ bound → x + y ≤ bound ∧ z + 19 ≤ bound + 19 := by
  grind
#print axioms budget_lesson_87

set_option maxHeartbeats 50000 in
theorem budget_lesson_88 : ∀ x y bound : Nat, 19*x + y ≤ bound → x ≤ bound ∧ y ≤ bound := by
  grind
#print axioms budget_lesson_88

set_option maxHeartbeats 50000 in
theorem budget_lesson_89 : ∀ x y bound : Nat, x + y ≤ bound → y + 19 ≤ bound + 19 ∧ x ≤ bound := by
  grind
#print axioms budget_lesson_89

set_option maxHeartbeats 50000 in
theorem budget_lesson_90 : ∀ x y bound : Nat, x + y + 20 ≤ bound → x ≤ bound ∧ y ≤ bound := by
  grind
#print axioms budget_lesson_90

set_option maxHeartbeats 50000 in
theorem budget_lesson_91 : ∀ x y bound : Nat, x + y ≤ bound → x + 20 ≤ bound + 20 ∧ y ≤ bound := by
  grind
#print axioms budget_lesson_91

set_option maxHeartbeats 50000 in
theorem budget_lesson_92 : ∀ x y z bound : Nat, x + y + z ≤ bound → x + y ≤ bound ∧ z + 20 ≤ bound + 20 := by
  grind
#print axioms budget_lesson_92

set_option maxHeartbeats 50000 in
theorem budget_lesson_93 : ∀ x y bound : Nat, 20*x + y ≤ bound → x ≤ bound ∧ y ≤ bound := by
  grind
#print axioms budget_lesson_93

set_option maxHeartbeats 50000 in
theorem budget_lesson_94 : ∀ x y bound : Nat, x + y ≤ bound → y + 20 ≤ bound + 20 ∧ x ≤ bound := by
  grind
#print axioms budget_lesson_94

set_option maxHeartbeats 50000 in
theorem budget_lesson_95 : ∀ x y bound : Nat, x + y + 21 ≤ bound → x ≤ bound ∧ y ≤ bound := by
  grind
#print axioms budget_lesson_95

set_option maxHeartbeats 50000 in
theorem budget_lesson_96 : ∀ x y bound : Nat, x + y ≤ bound → x + 21 ≤ bound + 21 ∧ y ≤ bound := by
  grind
#print axioms budget_lesson_96

set_option maxHeartbeats 50000 in
theorem budget_lesson_97 : ∀ x y z bound : Nat, x + y + z ≤ bound → x + y ≤ bound ∧ z + 21 ≤ bound + 21 := by
  grind
#print axioms budget_lesson_97

set_option maxHeartbeats 50000 in
theorem budget_lesson_98 : ∀ x y bound : Nat, 21*x + y ≤ bound → x ≤ bound ∧ y ≤ bound := by
  grind
#print axioms budget_lesson_98

set_option maxHeartbeats 50000 in
theorem budget_lesson_99 : ∀ x y bound : Nat, x + y ≤ bound → y + 21 ≤ bound + 21 ∧ x ≤ bound := by
  grind
#print axioms budget_lesson_99

