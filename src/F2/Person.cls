Class F2.Person Extends %Persistent [ Abstract ]
{

/// ユーザID
Property UID As %String;

Index UIDIndex On UID [ Unique ];

Property Name As %String;

Property Address As F2.Address;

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
<DataLocation>^F2.PersonD</DataLocation>
<DefaultData>PersonDefaultData</DefaultData>
<IdLocation>^F2.PersonD</IdLocation>
<IndexLocation>^F2.PersonI</IndexLocation>
<StreamLocation>^F2.PersonS</StreamLocation>
<Type>%Storage.Persistent</Type>
}

}
