Class F4.Stock Extends %Persistent
{

Property StockVolume As %Integer;

/// 更新タイムスタンプ
Property UpdateTimeStamp As %TimeStamp [ SqlComputeCode = { set {*}=$ZDATETIME($system.Util.UTCtoLocalWithZTIMEZONE($ZTIMESTAMP),3)}, SqlComputed, SqlComputeOnChange = %%UPDATE ];

Storage Default
{
<Data name="StockDefaultData">
<Value name="1">
<Value>%%CLASSNAME</Value>
</Value>
<Value name="2">
<Value>StockVolume</Value>
</Value>
<Value name="3">
<Value>UpdateTimeStamp</Value>
</Value>
</Data>
<DataLocation>^F4.StockD</DataLocation>
<DefaultData>StockDefaultData</DefaultData>
<IdLocation>^F4.StockD</IdLocation>
<IndexLocation>^F4.StockI</IndexLocation>
<StreamLocation>^F4.StockS</StreamLocation>
<Type>%Storage.Persistent</Type>
}

}
