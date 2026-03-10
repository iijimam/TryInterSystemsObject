Class F1.Person Extends %Persistent [ Abstract ]
{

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
<Value>UID</Value>
</Value>
<Value name="3">
<Value>Name</Value>
</Value>
<Value name="4">
<Value>PropertyName</Value>
</Value>
</Data>
<DataLocation>^F1.PersonD</DataLocation>
<DefaultData>PersonDefaultData</DefaultData>
<IdLocation>^F1.PersonD</IdLocation>
<IndexLocation>^F1.PersonI</IndexLocation>
<StreamLocation>^F1.PersonS</StreamLocation>
<Type>%Storage.Persistent</Type>
}

}
