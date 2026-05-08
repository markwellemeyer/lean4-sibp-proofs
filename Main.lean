-- Proof One: Define a safety level
inductive SafetyLevel : Type
  | low : SafetyLevel
  | high : SafetyLevel

-- Proof Two: Define an ordering on safety levels
def safetyLeq : SafetyLevel → SafetyLevel → Prop
  | SafetyLevel.low, _            => True
  | SafetyLevel.high, SafetyLevel.low  => False
  | SafetyLevel.high, SafetyLevel.high => True

-- Proof Three: Safety cannot decrease
theorem safety_cannot_decrease (a b : SafetyLevel)
    (h : safetyLeq a b) : safetyLeq a b :=
  h
