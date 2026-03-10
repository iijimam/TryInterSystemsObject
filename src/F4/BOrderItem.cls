Class F4.BOrderItem Extends %Persistent [ CompileAfter = F4.BOrder ]
{

Property Num As %Numeric;

Property Book As F4.Book;

Relationship MyOrder As F4.BOrder [ Cardinality = parent, Inverse = Items ];

Storage Default
{
<Data name="BOrderItemDefaultData">
<Value name="1">
<Value>%%CLASSNAME</Value>
</Value>
<Value name="2">
<Value>Num</Value>
</Value>
<Value name="3">
<Value>Book</Value>
</Value>
</Data>
<DataLocation>{%%PARENT}("Items")</DataLocation>
<DefaultData>BOrderItemDefaultData</DefaultData>
<IdLocation>^F4.BOrderC("Items")</IdLocation>
<IndexLocation>^F4.BOrderItemI</IndexLocation>
<StreamLocation>^F4.BOrderItemS</StreamLocation>
<Type>%Storage.Persistent</Type>
}

}
