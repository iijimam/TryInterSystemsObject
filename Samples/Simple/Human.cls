Class Simple.Human Extends %Persistent
{

Parameter VERSIONPROPERTY = "Version";

Property Name As %String;

Property Phone As %String;

Property Prefecture As %String;

Property Version As %Integer;

Method Print()
{
    write ..Name,!
    write ..Phone,!
    write ..Prefecture,!
}

Storage Default
{
<Data name="HumanDefaultData">
<Value name="1">
<Value>%%CLASSNAME</Value>
</Value>
<Value name="2">
<Value>Name</Value>
</Value>
<Value name="3">
<Value>Phone</Value>
</Value>
<Value name="4">
<Value>Prefecture</Value>
</Value>
<Value name="5">
<Value>Version</Value>
</Value>
</Data>
<DataLocation>^Simple.HumanD</DataLocation>
<DefaultData>HumanDefaultData</DefaultData>
<IdLocation>^Simple.HumanD</IdLocation>
<IndexLocation>^Simple.HumanI</IndexLocation>
<StreamLocation>^Simple.HumanS</StreamLocation>
<Type>%Storage.Persistent</Type>
}

}
