Class F1.Address Extends %SerialObject
{

Property Zip As %String(PATTERN = "3N1""-""4N");

Property Pref As %String;

Property City As %String;

Property Other1 As %String;

Property Other2 As %String;

Storage Default
{
<Data name="AddressState">
<Value name="1">
<Value>Zip</Value>
</Value>
<Value name="2">
<Value>Pref</Value>
</Value>
<Value name="3">
<Value>City</Value>
</Value>
<Value name="4">
<Value>Other1</Value>
</Value>
<Value name="5">
<Value>Other2</Value>
</Value>
</Data>
<State>AddressState</State>
<StreamLocation>^F1.AddressS</StreamLocation>
<Type>%Storage.Serial</Type>
}

}
