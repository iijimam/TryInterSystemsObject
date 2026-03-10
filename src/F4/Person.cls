Class F4.Person Extends %Persistent [ Abstract ]
{

Relationship BOrder As F4.BOrder [ Cardinality = many, Inverse = Person ];

Property Phone As array Of %String;

Property Address As F4.Address;

/// ユーザID
Property UID As %String;

Index UIDIndex On UID [ Unique ];

Property Name As %String;

/// Description
Method GetPeriod() As %Integer
{
    // 通常7日間の貸出期間
    Return 7
}

Storage Default
{
<Data name="PersonDefaultData">
<Value name="1">
<Value>%%CLASSNAME</Value>
</Value>
<Value name="2">
<Value>Address</Value>
</Value>
<Value name="3">
<Value>UID</Value>
</Value>
<Value name="4">
<Value>Name</Value>
</Value>
</Data>
<Data name="Phone">
<Attribute>Phone</Attribute>
<Structure>subnode</Structure>
<Subscript>"Phone"</Subscript>
</Data>
<DataLocation>^F4.PersonD</DataLocation>
<DefaultData>PersonDefaultData</DefaultData>
<IdLocation>^F4.PersonD</IdLocation>
<IndexLocation>^F4.PersonI</IndexLocation>
<StreamLocation>^F4.PersonS</StreamLocation>
<Type>%Storage.Persistent</Type>
}

}
