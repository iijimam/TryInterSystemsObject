Class F3.Person Extends %Persistent [ Abstract ]
{

/// ユーザID
Property UID As %String;

Index UIDIndex On UID [ Unique ];

Property Name As %String;

Property Address As F3.Address;

Property Phone As array Of %String;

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
<Value>UID</Value>
</Value>
<Value name="3">
<Value>Name</Value>
</Value>
<Value name="4">
<Value>Address</Value>
</Value>
</Data>
<Data name="Phone">
<Attribute>Phone</Attribute>
<Structure>subnode</Structure>
<Subscript>"Phone"</Subscript>
</Data>
<DataLocation>^F3.PersonD</DataLocation>
<DefaultData>PersonDefaultData</DefaultData>
<IdLocation>^F3.PersonD</IdLocation>
<IndexLocation>^F3.PersonI</IndexLocation>
<StreamLocation>^F3.PersonS</StreamLocation>
<Type>%Storage.Persistent</Type>
}

}
