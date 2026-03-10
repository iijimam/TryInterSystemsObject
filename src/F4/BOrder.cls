Class F4.BOrder Extends %Persistent [ CompileAfter = F4.Person ]
{

Relationship Person As F4.Person [ Cardinality = one, Inverse = BOrder ];

Index PersonIndex On Person;

Property OrderNum As %String;

/// Description
Relationship Items As F4.BOrderItem [ Cardinality = children, Inverse = MyOrder ];

Storage Default
{
<Data name="BOrderDefaultData">
<Value name="1">
<Value>%%CLASSNAME</Value>
</Value>
<Value name="2">
<Value>Person</Value>
</Value>
<Value name="3">
<Value>OrderNum</Value>
</Value>
</Data>
<DataLocation>^F4.BOrderD</DataLocation>
<DefaultData>BOrderDefaultData</DefaultData>
<IdLocation>^F4.BOrderD</IdLocation>
<IndexLocation>^F4.BOrderI</IndexLocation>
<StreamLocation>^F4.BOrderS</StreamLocation>
<Type>%Storage.Persistent</Type>
}

}
