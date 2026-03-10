Class F3.Book Extends %Persistent
{

Property BID As %String;

Index BIDIndex On BID [ Unique ];

Property BookName As %String(MAXLEN = 200);

Property Stock As Stock;

ForeignKey StockFK(Stock) References F3.Stock();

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
<DataLocation>^F3.BookD</DataLocation>
<DefaultData>BookDefaultData</DefaultData>
<IdLocation>^F3.BookD</IdLocation>
<IndexLocation>^F3.BookI</IndexLocation>
<StreamLocation>^F3.BookS</StreamLocation>
<Type>%Storage.Persistent</Type>
}

}
