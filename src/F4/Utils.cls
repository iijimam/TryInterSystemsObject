Class F4.Utils
{

/// 演習サンプルデータ一括消去
ClassMethod DestroyAll() [ SqlName = DestroyAll, SqlProc ]
{
	kill ^F4.PersonUID
	//Bookの参照先のStockを削除
	do ##class(F4.Stock).%KillExtent()
	do ##class(F4.Book).%KillExtent()
	//リレーションシップ1対多は多い方から削除＋BOrderは親子なので、親：BOrderを消すと子：BOrderItemも消える
	do ##class(F4.BOrder).%KillExtent()
	
	//人情報削除
	do ##class(F4.Person).%KillExtent()
}

/// 演習サンプルデータ一式作成メソッド
ClassMethod CreateMasterData() [ SqlName = CreateMasterData, SqlProc ]
{
	#dim ex As %Exception.AbstractException
	
	try {	
	&sql(start transaction)
	// 注文番号用グローバル初期化
	kill ^F4.UtilsGlo("BOrder")
	
	// User
	for i=1:1:6
	{
		set zip(i)=##class(Nothing.PopulateUtilsJPN).ZipCodeJPN()
		set pref(i)=##class(Nothing.PopulateUtilsJPN).PrefJPN()
		set city(i)=##class(Nothing.PopulateUtilsJPN).CityJPN()
		set other(i)=##class(Nothing.PopulateUtilsJPN).StreetJPN()
		set phone(i)=##class(Nothing.PopulateUtilsJPN).PhoneJPN()
	}
	&sql(insert into F4.Member (UID,Name,AdditionalDays,Address_Zip,Address_Pref,Address_City,Address_Other1) values('P0011','池田',5,:zip(1),:pref(1),:city(1),:other(1)))
	set member=%ROWID
	&sql(insert into F4.Member_Phone (Member,Phone,element_key) values(:member,:phone(1),'Mobile'))
	&sql(insert into F4.Member_Phone (Member,Phone,element_key) values(:member,'03-5321-6200','Home'))

	&sql(insert into F4.General (UID,Name,Address_Zip,Address_Pref,Address_City,Address_Other1) values('P0012','田中',:zip(2),:pref(2),:city(2),:other(2)))
	&sql(insert into F4.General_Phone (General,Phone,element_key) values(:%ROWID,:phone(2),'Mobile'))

	&sql(insert into F4.Member (UID,Name,AdditionalDays,Address_Zip,Address_Pref,Address_City,Address_Other1) values('P0013','山本',3,:zip(3),:pref(3),:city(3),:other(3)))
	&sql(insert into F4.Member_Phone (Member,Phone,element_key) values(:%ROWID,:phone(3),'Mobile'))

	&sql(insert into F4.General (UID,Name,Address_Zip,Address_Pref,Address_City,Address_Other1) values('P0014','長谷川',:zip(4),:pref(4),:city(4),:other(4)))
	set member=%ROWID
	&sql(insert into F4.General_Phone (General,Phone,element_key) values(:member,:phone(4),'Mobile'))
	&sql(insert into F4.General_Phone (General,Phone,element_key) values(:member,'03-5555-1111','Home'))

	&sql(insert into F4.Member (UID,Name,AdditionalDays,Address_Zip,Address_Pref,Address_City,Address_Other1) values('P0015','武田',3,:zip(5),:pref(5),:city(5),:other(5)))
	&sql(insert into F4.Member_Phone (Member,Phone,element_key) values(:%ROWID,:phone(5),'Mobile'))

	&sql(insert into F4.Member (UID,Name,AdditionalDays,Address_Zip,Address_Pref,Address_City,Address_Other1) values('P0016','川岸',4,:zip(6),:pref(6),:city(6),:other(6)))
	&sql(insert into F4.Member_Phone (Member,Phone,element_key) values(:%ROWID,:phone(6),'Mobile'))

	// Bookの登録（在庫がそれぞれ10冊ずつあるとする）
	&sql(insert into F4.Stock (StockVolume) values(10))
	&sql(insert into F4.Book (BID,BookName,Stock) values('B0011','騎士団長殺し :第1部 顕れるイデア編',:%ROWID))

	&sql(insert into F4.Stock (StockVolume) values(10))
	&sql(insert into F4.Book (BID,BookName,Stock) values('B0012','応仁の乱 - 戦国時代を生んだ大乱',:%ROWID))

	&sql(insert into F4.Stock (StockVolume) values(10))
	&sql(insert into F4.Book (BID,BookName,Stock) values('B0013','騎士団長殺し :第2部 遷ろうメタファー編',:%ROWID))

	&sql(insert into F4.Stock (StockVolume) values(10))
	&sql(insert into F4.Book (BID,BookName,Stock) values('B0014','会話もメールも 英語は3語で伝わります',:%ROWID))

	&sql(insert into F4.Stock (StockVolume) values(10))
	&sql(insert into F4.Book (BID,BookName,Stock) values('B0015','お金の「引き寄せ力」を知りたいあなたへ Keiko的Lunalogy',:%ROWID))

	&sql(insert into F4.Stock (StockVolume) values(10))
	&sql(insert into F4.Book (BID,BookName,Stock) values('B0016','九十歳。何がめでたい',:%ROWID))

	&sql(insert into F4.Stock (StockVolume) values(10))
	&sql(insert into F4.Book (BID,BookName,Stock) values('B0017','ビブリア古書堂の事件手帖7 ~栞子さんと果てない舞台~',:%ROWID))

	&sql(insert into F4.Stock (StockVolume) values(10))
	&sql(insert into F4.Book (BID,BookName,Stock) values('B0018','TOEIC L & R TEST 出る単特急 金のフレーズ',:%ROWID))
	
	
	&sql(commit)

	// 本の注文
	do ##class(F4.Utils).CreateBOrderBase()
	}
	catch ex {
		&sql(rollback)
		w ex.DisplayString()
	}
}

ClassMethod CreateBOrderBase()
{
	#dim ex As %Exception.AbstractException
	
	try {

		// P0011の池田さんが　B0011とB0016を貸し出し
		set p=##class(F4.Person).UIDIndexOpen("P0011")
		set bo=##class(F4.BOrder).%New()
		set bo.OrderNum=..CreateBOrder()
		set bo.Person=p
		
		set bitem1=##class(F4.BOrderItem).%New()
		set bitem1.Num=1
		set bitem2=##class(F4.BOrderItem).%New()
		set bitem2.Num=1

		set b1=##class(F4.Book).BIDIndexOpen("B0011")
		set b1.Stock.StockVolume=b1.Stock.StockVolume-1
		
		set b2=##class(F4.Book).BIDIndexOpen("B0016")
		set b2.Stock.StockVolume=b2.Stock.StockVolume-1
		
		set bitem1.Book=b1
		set bitem2.Book=b2
		
		set st=bo.Items.Insert(bitem1)
		set st=bo.Items.Insert(bitem2)
		
		tstart
		set st=bo.%Save()
		$$$THROWONERROR(ex,st)
		tcommit
		kill

		// P0015の武田さんが　B0013と、B0017とB0018を貸し出し
		set p=##class(F4.Member).UIDIndexOpen("P0015")
		set bo=##class(F4.BOrder).%New()
		set bo.OrderNum=..CreateBOrder()
		set bo.Person=p  // スーパークラスがNoExetentのものはリレーションシップできない
		
		set bitem1=##class(F4.BOrderItem).%New()
		set bitem1.Num=1
		set bitem2=##class(F4.BOrderItem).%New()
		set bitem2.Num=1
		set bitem3=##class(F4.BOrderItem).%New()
		set bitem3.Num=1

		set b1=##class(F4.Book).BIDIndexOpen("B0013")
		set b1.Stock.StockVolume=b1.Stock.StockVolume-1
		
		set b2=##class(F4.Book).BIDIndexOpen("B0017")
		set b2.Stock.StockVolume=b2.Stock.StockVolume-1

		set b3=##class(F4.Book).BIDIndexOpen("B0018")
		set b3.Stock.StockVolume=b3.Stock.StockVolume-1
			
		set bitem1.Book=b1
		set bitem2.Book=b2
		set bitem3.Book=b3
		
		set st=bo.Items.Insert(bitem1)
		set st=bo.Items.Insert(bitem2)
		set st=bo.Items.Insert(bitem3)
		
		tstart
		set st=bo.%Save()
		$$$THROWONERROR(ex,st)
		tcommit
	
	}
	catch ex {
		trollback
		do ex.DisplayString()
	}
}

/// 追加で
ClassMethod AddPerson(n As %Integer = 10)
{
	set lastbid=$order(^F4.BookD(""),-1)
	// 演習どおりに行くと2件までしか登録がないので、2件以下だったら10件追加、そうでない場合は追加無し
	if lastbid<3 {
		do ..AddBook()
	}
	// 既存のF4.BookのIDを調査
	#dim rset As %SQL.StatementResult
	set stmt=##class(%SQL.Statement).%New()
	set st=stmt.%PrepareClassQuery("F4.Book","Extent")
	set rset=stmt.%Execute()
	set i=1
	while rset.%Next()
	{
		set $LIST(bookidlist,i)=rset.%Get("ID"),i=i+1
	}
	
	// personのUIDの最後の発番を調査
	set ^F4.PersonUID=$Order(^F4.PersonD(""),-1)+10
	
	// 指定件数のPerson作成
	for i=1:1:n {
		// bookのランダムオープン
		set bookid=$LIST(bookidlist,$random($LISTLENGTH(bookidlist))+1)
		set book=##class(F4.Book).%OpenId(bookid)
		//　ランダムデータ作成（住所）
		set zip=##class(Nothing.PopulateUtilsJPN).ZipCodeJPN()
		set pref=##class(Nothing.PopulateUtilsJPN).PrefJPN()
		set city=##class(Nothing.PopulateUtilsJPN).CityJPN()
		set other=##class(Nothing.PopulateUtilsJPN).StreetJPN()
		set phone=##class(Nothing.PopulateUtilsJPN).PhoneJPN()
		// ランダムデータ作成（人）
		set name=##class(Nothing.PopulateUtilsJPN).LastNameJPN()
		set uid="P"_$TR($JUSTIFY($I(^F4.PersonUID),4)," ","0")
		if $random(2)=0 {
			// F4.Generalとして作成
			set g=##class(F4.General).%New()
			set g.UID=uid
			set g.Name=name
			set g.Address.Zip=zip
			set g.Address.Pref=pref
			set g.Address.City=city
			set g.Address.Other1=other
			set st=g.%Save()
			kill g
		}
		else {
			// F4.Memberとして作成
			set addDays=$random(10)+1
			set m=##class(F4.Member).%New()
			set m.UID=uid
			set m.Name=name
			set m.AdditionalDays=addDays
			set m.Address.Zip=zip
			set m.Address.Pref=pref
			set m.Address.City=city
			set m.Address.Other1=other
			set st=m.%Save()
			kill m
		}
	}
}

ClassMethod AddBook()
{
	// F4.Bookの追加登録（在庫がそれぞれ10冊ずつあるとする）
	&sql(insert into F4.Stock (StockVolume) values(10))
	&sql(insert into F4.Book (BID,BookName,Stock) values('B0011','伊勢白山道問答集 第3巻 神さまとの正しい向き合い方編',:%ROWID))

	&sql(insert into F4.Stock (StockVolume) values(10))
	&sql(insert into F4.Book (BID,BookName,Stock) values('B0012','いのちの車窓から',:%ROWID))

	&sql(insert into F4.Stock (StockVolume) values(10))
	&sql(insert into F4.Book (BID,BookName,Stock) values('B0013','騎士団長殺し :第2部 遷ろうメタファー編',:%ROWID))

	&sql(insert into F4.Stock (StockVolume) values(10))
	&sql(insert into F4.Book (BID,BookName,Stock) values('B0014','会話もメールも 英語は3語で伝わります',:%ROWID))

	&sql(insert into F4.Stock (StockVolume) values(10))
	&sql(insert into F4.Book (BID,BookName,Stock) values('B0015','お金の「引き寄せ力」を知りたいあなたへ Keiko的Lunalogy',:%ROWID))

	&sql(insert into F4.Stock (StockVolume) values(10))
	&sql(insert into F4.Book (BID,BookName,Stock) values('B0016','九十歳。何がめでたい',:%ROWID))

	&sql(insert into F4.Stock (StockVolume) values(10))
	&sql(insert into F4.Book (BID,BookName,Stock) values('B0017','ビブリア古書堂の事件手帖7 ~栞子さんと果てない舞台~',:%ROWID))

	&sql(insert into F4.Stock (StockVolume) values(10))
	&sql(insert into F4.Book (BID,BookName,Stock) values('B0018','TOEIC L & R TEST 出る単特急 金のフレーズ',:%ROWID))
}

/// 演習で作成したデータに付け足すメソッド
ClassMethod AddData()
{
	do ##class(F4.Utils).CreateMasterData()
	do ##class(F4.Utils).CreateBOrderBase()
	set list=$LB("B0011","B0013")
	do ##class(F4.Utils).CreateBOrderFree("P0011",list)
	set list=$LB("B0016","B0013")
	do ##class(F4.Utils).CreateBOrderFree("P0014",list)
	quit
}

/// 指定のPIDで
ClassMethod CreateBOrderFree(pid, bid As %List)
{
	set p=##class(F4.Person).UIDIndexOpen(pid)
	if $get(p)="" write "指定した人が存在しません >> "_pid,! quit
	
	for i=1:1:$ListLength(bid) {
		set b(i)=##class(F4.Book).BIDIndexOpen($LIST(bid,i))
		if $get(b(i))="" write "指定した本が存在しません　>>",$LIST(bid,i) return
		set b(i).Stock.StockVolume=b(i).Stock.StockVolume-1
	}

	set bo=##class(F4.BOrder).%New()
	set bo.OrderNum=..CreateBOrder()
	set bo.Person=p
	
	for i=1:1:$ListLength(bid) {
		set bitem(i)=##class(F4.BOrderItem).%New()
		set bitem(i).Num=1
		set bitem(i).Book=b(i)
		set st=bo.Items.Insert(bitem(i))
	}

	set st=bo.%Save()
}

ClassMethod CreateBOrder()
{
	quit "BON"_$REPLACE($JUSTIFY($I(^F4.UtilsGlo("BOrder")),4)," ",0)
}

ClassMethod QuerySample1()
{
	/*　// 本ごとの在庫数を取得
select Book->BookName,Book->Stock->StockVolume ,Book->Stock->UpdateTimeStamp  from F4.BOrderItem
 group by Book
 order by Book->Stock->UpdateTimeStamp  desc,Book->Stock->StockVolume
 	*/

	/* // レンタル冊数多い人順の表示
select MyOrder->Person->Name,Sum(Num) as レンタル冊数 from F4.BOrderItem
 group by MyOrder->Person
 order by レンタル冊数 desc	
	*/
	
	/*  // レンタル回数多い人順の表示
select Person->Name, Count(%ID) as レンタル回数 from F4.BOrder
 group by Person
 order by レンタル回数 desc

	*/
	
	/*  // ある本を借りた人は誰
select Book->BookName,MyOrder->Person->Name
from F4.BOrderItem
where Book->BID='B0011'
	*/
}

/// 親子リレーションシップの演習を行う前に、BookとStockの関係を修復するため実行<br>
/// 　Stock削除の演習を行っていない場合は不要<br>
/// （B0001のBookオブジェクトにStockオブジェクトを再割り当てするだけのメソッド）
ClassMethod Stock()
{
	set stock=##class(F4.Stock).%New()
	set stock.StockVolume=10
	set book=##class(F4.Book).BIDIndexOpen("B0001")
	set book.Stock=stock
	set st=book.%Save()
}

}
