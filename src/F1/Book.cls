Class F1.Book Extends %Persistent
{

Property BID As %String;

Index BIDIndex On BID [ Unique ];

Property BookName As %String(MAXLEN = 200);

}
