Class F1.Member Extends F1.Person
{

/// Description
Method GetPeriod() As %Integer
{
	set base=##super()
    set period=base+..AdditionalDays
    write ..Name,"さんはメンバーなので",period,"日間レンタルできます",!
    return period
}

Property AdditionalDays As %Integer;

Storage Default
{
<Data name="MemberDefaultData">
<Subscript>"Member"</Subscript>
<Value name="1">
<Value>AdditionalDays</Value>
</Value>
</Data>
<DefaultData>MemberDefaultData</DefaultData>
<Type>%Storage.Persistent</Type>
}

}
