Class F3.Utils
{

ClassMethod CreatePersons()
{
    set g=##class(F3.General).%New() // General オブジェクト
    set g.UID="P0001",g.Name="テスト太郎"
    set st=g.%Save()
    set m=##class(F3.Member).%New() // Member オブジェクト
    set m.UID="P0002",m.Name="山田太郎",m.AdditionalDays=2
    set st=m.%Save()
}

/// Flg:　1の場合はPersonも作成
ClassMethod CreateAll(Flg As %Integer = 1)
{
    if Flg=1 {
        do ..CreatePersons()
    }
    do ..InitBook()
    do ..AddAddress()
    do ..AddPhone()
}

/// Flg:　1の場合はPersonも削除
ClassMethod DestroyAll(Flg As %Integer = 1)
{
    do ##class(F3.Stock).%KillExtent()
    do ##class(F3.Book).%KillExtent()
    do ##class(F3.BOrder).%KillExtent()
    if Flg=1{
        do ##class(F3.Person).%KillExtent()
    }
}

ClassMethod InitBook()
{
    set s1=##class(F3.Stock).%New()
    set s1.StockVolume=10
    set b1=##class(F3.Book).%New()
    set b1.BID="B0001",b1.BookName="騎士団長殺し :第 1 部 顕れるイデア編"
    set b1.Stock=s1
    set st=b1.%Save()
    kill
    set s1=##class(F3.Stock).%New()
    set s1.StockVolume=10
    set b1=##class(F3.Book).%New()
    set b1.BID="B0002",b1.BookName="応仁の乱 - 戦国時代を生んだ大乱"
    set b1.Stock=s1
    set st=b1.%Save()
    kill
}

ClassMethod AddAddress()
{
    set p1=##class(F3.Person).UIDIndexOpen("P0001")
    // P0001：埋め込みオブジェクトの生成
    set ad1=##class(F3.Address).%New()
    set ad1.Zip="160-0023",ad1.Pref="東京都",ad1.City="新宿区",ad1.Other1="西新宿"
    set p1.Address=ad1 // 埋め込みオブジェクトの代入
    set st=p1.%Save()

    // P0002
    set p2=##class(F3.Person).%OpenId(2)
    set p2.Address.Zip="111-2222",p2.Address.Pref="北海道",p2.Address.City="札幌市"
    set st=p2.%Save()
}

ClassMethod AddPhone()
{
    // UID が P0001 のオブジェクトをロードし、Phone プロパティに Home と Mobile を登録する
    set p=##class(F3.Person).UIDIndexOpen("P0001")
    do p.Phone.SetAt("03-5321-6200","Home")
    do p.Phone.SetAt("090-111-2222","Mobile")
    set st=p.%Save()
}

ClassMethod AddBOrder()
{
    set bo1=##class(F3.BOrder).%New()
    set bo1.OrderNum="BON0001"
    set book1=##class(F3.Book).BIDIndexOpen("B0001") // 登録済の本を 1 件割り当てます
    set book1.Stock.StockVolume=book1.Stock.StockVolume-1 // 在庫を減らす
    set item1=##class(F3.BOrderItem).%New()
    set item1.Book=book1,item1.Num=1
    do bo1.Items.Insert(item1)
    set st=bo1.%Save() // 子オブジェクトも一緒に保存
    set st=book1.%Save()
    
    set bo2=##class(F3.BOrder).%New()
    set bo2.OrderNum="BON0002"
    set book2=##class(F3.Book).BIDIndexOpen("B0002")
    set book2.Stock.StockVolume=book2.Stock.StockVolume-1 // 在庫を減らす
    set item2=##class(F3.BOrderItem).%New()
    set item2.Book=book2,item2.Num=1
    set item2.MyOrder=bo2 // 子から親を割り当てる
    set st=item2.%Save() // 子の保存は親の保存も必須なので親子一緒に保存
    set st=book2.%Save()
}

}
