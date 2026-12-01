/// Core data structures for Liquid values

///|
#derive(ToJson)
pub enum LiquidValue {
  String(String)
  Number(Double)
  Float(Double) // Preserves floating-point semantics even for integral values.
  Bool(Bool)
  Array(Array[LiquidValue])
  Object(Map[String, LiquidValue])
  Null
}

///|
pub extend LiquidValue with ToJson::{to_json}
