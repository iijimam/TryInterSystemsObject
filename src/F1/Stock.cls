Class F1.Stock Extends %Persistent
{

Property StockVolume As %Integer;

/// 更新タイムスタンプ
Property UpdateTimeStamp As %TimeStamp [ SqlComputeCode = { set {*}=$ZDATETIME($system.Util.UTCtoLocalWithZTIMEZONE($ZTIMESTAMP),3)}, SqlComputed, SqlComputeOnChange = %%UPDATE ];


}
