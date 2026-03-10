Class F4.Book Extends %Persistent
{

Property BID As %String;

Index BIDIndex On BID [ Unique ];

Property BookName As %String(MAXLEN = 200);

Property Stock As Stock;

/// Description
ForeignKey StockFK(Stock) References F4.Stock();

Storage Default
{
<Data name="BookDefaultData">
<Value name="1">
<Value>%%CLASSNAME</Value>
</Value>
<Value name="2">
<Value>BID</Value>
</Value>
<Value name="3">
<Value>BookName</Value>
</Value>
<Value name="4">
<Value>Stock</Value>
</Value>
</Data>
<DataLocation>^F4.BookD</DataLocation>
<DefaultData>BookDefaultData</DefaultData>
<IdLocation>^F4.BookD</IdLocation>
<IndexLocation>^F4.BookI</IndexLocation>
<StreamLocation>^F4.BookS</StreamLocation>
<Type>%Storage.Persistent</Type>
}

}
