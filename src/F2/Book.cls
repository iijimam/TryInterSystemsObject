Class F2.Book Extends %Persistent
{

Property BID As %String;

Index BIDIndex On BID [ Unique ];

Property BookName As %String(MAXLEN = 200);

Property Stock As Stock;

ForeignKey StockFK(Stock) References F2.Stock();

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
<DataLocation>^F2.BookD</DataLocation>
<DefaultData>BookDefaultData</DefaultData>
<IdLocation>^F2.BookD</IdLocation>
<IndexLocation>^F2.BookI</IndexLocation>
<StreamLocation>^F2.BookS</StreamLocation>
<Type>%Storage.Persistent</Type>
}

}
