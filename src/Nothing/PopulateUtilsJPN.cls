Class Nothing.PopulateUtilsJPN [ ClassType = "", Not ProcedureBlock ]
{

/// Returns a random city name.
ClassMethod CityJPN() As %String
{
 n t1
 s t1=$lb("大阪市","名古屋市","横浜市","さいたま市","仙台市","熊本市","那覇市","苫小牧市","新潟市","秋田市","山口市","松江市","高知市","富士市","長野市","広島市","三田市","札幌市","長浜市","青森市","茨木市","山形市","甲府市","枚方市","長岡京市")
 Quit $li(t1,$r($ll(t1))+1)
}

/// Returns a random company name.
ClassMethod CompanyJPN() As %String
{
 New c1,c2,c3

  Set c1=$LB("日本","システム","ロイヤル","山陽","東海","北陸","四国","九州","第一","東京","サイバー","住井","三友","丸田","タクト","電金","東川","富士","ディジタル","コスモ","プライス","暗電","総芝","ラックス","東経","セコミ","SES","IDGG","小文社","ミック","ストラテス")
 Set c2=$LB("商事","証券","銀行","損保","製造","機械","石油","情報","研究所","サービス","医療システム","ジャパン","システムズ","コミュニケーションズ","データ","ウェア","総業","工業","建設","技研","薬品")
 Set c3=$LB("株式会社","商会","有限会社","組合","協同組合","グループ","製作所","興業","商事","証券","銀行","組","コーポレーション","研究所")

 Quit $LI(c1,$Random($LL(c1))+1)_$LI(c2,$random($LL(c2))+1)_$LI(c3,$random($LL(c3))+1)
}

/// Returns a string containing a random last name.
ClassMethod LastNameJPN() As %String
{
 New list,x
 Set list= $LB( 
 "相原","青木","秋山","浅野","天野","新井","荒井","荒木","安藤",
 "飯島","飯田","飯塚","五十嵐","池田","石井","石川","石塚","石原","石渡","市川","伊藤","伊東","井上","今井","岩崎","岩田","岩本",
 "上田","上野","上原","内田","内山",
 "榎本","遠藤",
 "大川","大久保","大島","太田","大谷","大塚","大野","大橋","大森","岡田","岡本","小川","小沢","小澤","落合","小野","小野寺",
 "加藤","金井","金子","川上","川口","川崎","川島","川村","菅野",
 "菊地","岸","北村","木下","木村",
 "工藤","久保","久保田","熊谷","栗原",
 "小池","小泉","河野","小島","小林","小松","小山","近藤","後藤",
 "斉藤","斎藤","齋藤","酒井","坂本","佐久間","桜井","佐々木","佐藤","佐野",
 "柴田","渋谷","島田","清水","志村","白井",
 "菅原","杉本","杉山","鈴木","須藤",
 "関","関口","瀬戸",
 "高木","高野","高橋","田口","竹内","田代","田中","田辺","谷口","田村",
 "千葉","土屋","角田",
 "内藤","中川","中島","中野","中村","中山","永井","成田",	
 "西村","西山",
 "根本",
 "野口","野村",
 "萩原","橋本","長谷川","服部","浜田","早川","林","原","原田","馬場",
 "樋口","平井","平田","平野","広瀬",
 "福島","福田","藤井","藤田","藤本","古川",
 "星野","本田","本間",
 "前田","増田","松井","松尾","松岡","松下","松田","松本","丸山",
 "三浦","水野","宮崎","宮田","宮本",
 "武藤","村上","村田",
 "望月","森","森田",
 "八木","安田","矢野","山内","山口","山崎","山下","山田","山中","山本",
 "横田","横山","吉川","吉田",
 "渡辺","渡部","和田") 

 Quit $LI(list,$Random($LL(list))+1)
}

ClassMethod FirstNameJPN(gender As %String = "") As %String
{
 New list	
 #; gender is 1:MALE,2:FEMALE
 s:$g(gender)="" gender=$r(2)+1
 
 If (gender = 1) {
	Set list = $LB("瑛大","悠太","葵","大地","龍之介","太一","大輔","健人","仁","優輝","亮介","遼太")
 }
 Else {
	Set list = $lb("ひなの","優衣","優菜","真央","凛","彩乃","美空","千尋","百花","梨乃","詩織","菜穂")
	}
 Quit $LI(list,$Random($LL(list))+1)
}

ClassMethod NameJPN(gender As %String = "") As %String
{
 //Quit ..LastNameJPN()_..FirstNameJPN($g(gender))
 Quit ..LastNameJPN()_","_..FirstNameJPN($g(gender))
}

ClassMethod PetNameJPN() As %String
{
 new t1	
 Set t1=$LB("ポチ","タロウ","レオ","コロ","ハナ","ラッキー","モモ","チャッピー","チビ","ジョン","リリー")
 Quit $LI(t1,$Random($LL(t1))+1)
}

ClassMethod TitleJPN() As %String
{
 new t1,t2	
 Set t1=$LB("","上級","副","アシスタント","戦略","国際","研究","エグゼクティブ")
 Set t2=$LB("エンジニア","営業担当","サポートエンジニア","開発担当","マーケティングマネージャ","アカウント担当","リソースディレクタ","ディレクタ","製品マネージャ","リサーチアシスタント","システムエンジニア","テクニシャン","ウェブマスタ","管理者","製品スペシャリスト","会計士","衛生士")
 Quit $LI(t1,$Random($LL(t1))+1)_$LI(t2,$random($LL(t2))+1)
}

ClassMethod DeptJPN() As %String
{
 new t1,t2	
 Set t1=$LB("","営業部","カスタマーサポート部","教育部","マーケティング部","総務部","人事部","広報部")
 Quit $LI(t1,$Random($LL(t1))+1)
}

/// Returns a random JPN phone number.
ClassMethod PhoneJPN() As %String
{
 if $r(2)=1 quit 0_($Random(9)+1)_"-"_($Random(8999)+1000)_"-"_($Random(8999)+1000)
 else  quit 0_($Random(799)+200)_"-"_($Random(89)+10)_"-"_($Random(8999)+1000)
}

ClassMethod ZipCodeJPN() As %String
{
 quit ($Random(799)+100)_"-"_0_0_($Random(89)+10)
}

ClassMethod PrefJPN() As %String
{
	
	new JpPref
		Set JpPref(1)="三重県"
		Set JpPref(2)="京都府"
		Set JpPref(3)="佐賀県"
		Set JpPref(4)="兵庫県"
		Set JpPref(5)="北海道"
		Set JpPref(6)="千葉県"
		Set JpPref(7)="和歌山県"
		Set JpPref(8)="埼玉県"
		Set JpPref(9)="大分県"
		Set JpPref(10)="大阪府"
		Set JpPref(11)="奈良県"
		Set JpPref(12)="宮城県"
		Set JpPref(13)="宮崎県"
		Set JpPref(14)="富山県"
		Set JpPref(15)="山口県"
		Set JpPref(16)="山形県"
		Set JpPref(17)="山梨県"
		Set JpPref(18)="岐阜県"
		Set JpPref(19)="岡山県"
		Set JpPref(20)="岩手県"
		Set JpPref(21)="島根県"
		Set JpPref(22)="広島県"
		Set JpPref(23)="徳島県"
		Set JpPref(24)="愛媛県"
		Set JpPref(25)="愛知県"
		Set JpPref(26)="新潟県"
		Set JpPref(27)="東京都"
		Set JpPref(28)="栃木県"
		Set JpPref(29)="沖縄県"
		Set JpPref(30)="滋賀県"
		Set JpPref(31)="熊本県"
		Set JpPref(32)="石川県"
		Set JpPref(33)="神奈川県"
		Set JpPref(34)="福井県"
		Set JpPref(35)="福岡県"
		Set JpPref(36)="福島県"
		Set JpPref(37)="秋田県"
		Set JpPref(38)="群馬県"
		Set JpPref(39)="茨城県"
		Set JpPref(40)="長崎県"
		Set JpPref(41)="長野県"
		Set JpPref(42)="青森県"
		Set JpPref(43)="静岡県"
		Set JpPref(44)="香川県"
		Set JpPref(45)="高知県"
		Set JpPref(46)="鳥取県"
		Set JpPref(47)="鹿児島県"
	
	 Quit JpPref($R(47)+1)
}

ClassMethod VarStringJPN(maxlen As %Integer = 1) As %String
{
 n i,len,string,ran
 s:'$g(maxlen) maxlen=1
 s len=$r(maxlen)+1
 s string=""
 For i=1:1:len {
	 For  {
		 s ran=$R(83) 
		 if ran'=79,ran'=80 quit
	 }
	 Set string=string_$c(12353+ran)
 }
 QUIT string
}

ClassMethod HankakuJPN(maxlen As %Integer = 1) As %String
{
 n i,len,string,ran
 s:'$g(maxlen) maxlen=1
 s len=$r(maxlen)+1
 s string=""
 For i=1:1:len  Set string=string_$c(65393+$R(47))
 QUIT string
}

ClassMethod AddressJPN() As %String
{
	new JpAdd 
		Set JpAdd(1)="三重県^10"
		Set JpAdd(1,1)="亀山市"
		Set JpAdd(1,2)="伊勢市"
		Set JpAdd(1,3)="名張市"
		Set JpAdd(1,4)="四日市市"
		Set JpAdd(1,5)="松阪市"
		Set JpAdd(1,6)="桑名市"
		Set JpAdd(1,7)="熊野市"
		Set JpAdd(1,8)="鈴鹿市"
		Set JpAdd(1,9)="阿山郡伊賀町"
		Set JpAdd(1,10)="飯南郡飯南町"
		Set JpAdd(2)="京都府^9"
		Set JpAdd(2,1)="与謝郡伊根町"
		Set JpAdd(2,2)="久世郡久御山町"
		Set JpAdd(2,3)="京田辺市"
		Set JpAdd(2,4)="八幡市"
		Set JpAdd(2,5)="向日市"
		Set JpAdd(2,6)="城陽市"
		Set JpAdd(2,7)="宇治市"
		Set JpAdd(2,8)="熊野郡久美浜町"
		Set JpAdd(2,9)="舞鶴市"
		Set JpAdd(3)="佐賀県^3"
		Set JpAdd(3,1)="伊万里市"
		Set JpAdd(3,2)="東松浦郡七山村"
		Set JpAdd(3,3)="鳥栖市"
		Set JpAdd(4)="兵庫県^16"
		Set JpAdd(4,1)="三木市"
		Set JpAdd(4,2)="三田市"
		Set JpAdd(4,3)="伊丹市"
		Set JpAdd(4,4)="姫路市"
		Set JpAdd(4,5)="川辺郡猪名川町"
		Set JpAdd(4,6)="揖保郡太子町"
		Set JpAdd(4,7)="津名郡一宮町"
		Set JpAdd(4,8)="洲本市"
		Set JpAdd(4,9)="相生市"
		Set JpAdd(4,10)="神崎郡大河内町"
		Set JpAdd(4,11)="神戸市中央区"
		Set JpAdd(4,12)="篠山市"
		Set JpAdd(4,13)="芦屋市"
		Set JpAdd(4,14)="西宮市"
		Set JpAdd(4,15)="西脇市"
		Set JpAdd(4,16)="龍野市"
		Set JpAdd(5)="北海道^39"
		Set JpAdd(5,1)="三笠市"
		Set JpAdd(5,2)="上川郡上川町"
		Set JpAdd(5,3)="上磯郡上磯町"
		Set JpAdd(5,4)="函館市"
		Set JpAdd(5,5)="勇払郡占冠村"
		Set JpAdd(5,6)="千歳市"
		Set JpAdd(5,7)="厚岸郡厚岸町"
		Set JpAdd(5,8)="増毛郡増毛町"
		Set JpAdd(5,9)="士別市"
		Set JpAdd(5,10)="夕張郡栗山町"
		Set JpAdd(5,11)="宗谷郡猿払村"
		Set JpAdd(5,12)="室蘭市"
		Set JpAdd(5,13)="小樽市"
		Set JpAdd(5,14)="山越郡八雲町"
		Set JpAdd(5,15)="帯広市"
		Set JpAdd(5,16)="幌泉郡えりも町"
		Set JpAdd(5,17)="新冠郡新冠町"
		Set JpAdd(5,18)="旭川市"
		Set JpAdd(5,19)="有珠郡壮瞥町"
		Set JpAdd(5,20)="松前郡松前町"
		Set JpAdd(5,21)="様似郡様似町"
		Set JpAdd(5,22)="檜山郡上ノ国町"
		Set JpAdd(5,23)="滝川市"
		Set JpAdd(5,24)="留萌市"
		Set JpAdd(5,25)="登別市"
		Set JpAdd(5,26)="石狩市"
		Set JpAdd(5,27)="磯谷郡蘭越町"
		Set JpAdd(5,28)="礼文郡礼文町"
		Set JpAdd(5,29)="稚内市"
		Set JpAdd(5,30)="紋別市"
		Set JpAdd(5,31)="網走市"
		Set JpAdd(5,32)="網走郡女満別町"
		Set JpAdd(5,33)="茅部郡南茅部町"
		Set JpAdd(5,34)="虻田郡ニセコ町"
		Set JpAdd(5,35)="赤平市"
		Set JpAdd(5,36)="足寄郡足寄町"
		Set JpAdd(5,37)="野付郡別海町"
		Set JpAdd(5,38)="釧路市"
		Set JpAdd(5,39)="釧路郡釧路町"
		Set JpAdd(6)="千葉県^19"
		Set JpAdd(6,1)="佐倉市"
		Set JpAdd(6,2)="佐原市"
		Set JpAdd(6,3)="勝浦市"
		Set JpAdd(6,4)="印西市"
		Set JpAdd(6,5)="君津市"
		Set JpAdd(6,6)="安房郡三芳村"
		Set JpAdd(6,7)="富津市"
		Set JpAdd(6,8)="市原市"
		Set JpAdd(6,9)="市川市"
		Set JpAdd(6,10)="成田市"
		Set JpAdd(6,11)="我孫子市"
		Set JpAdd(6,12)="松戸市"
		Set JpAdd(6,13)="柏市"
		Set JpAdd(6,14)="習志野市"
		Set JpAdd(6,15)="袖ケ浦市"
		Set JpAdd(6,16)="野田市"
		Set JpAdd(6,17)="銚子市"
		Set JpAdd(6,18)="鎌ケ谷市"
		Set JpAdd(6,19)="香取郡下総町"
		Set JpAdd(7)="和歌山県^7"
		Set JpAdd(7,1)="和歌山市"
		Set JpAdd(7,2)="御坊市"
		Set JpAdd(7,3)="日高郡中津村"
		Set JpAdd(7,4)="有田郡吉備町"
		Set JpAdd(7,5)="東牟婁郡北山村"
		Set JpAdd(7,6)="橋本市"
		Set JpAdd(7,7)="海南市"
		Set JpAdd(8)="埼玉県^24"
		Set JpAdd(8,1)="三郷市"
		Set JpAdd(8,2)="入間市"
		Set JpAdd(8,3)="八潮市"
		Set JpAdd(8,4)="加須市"
		Set JpAdd(8,5)="北埼玉郡北川辺町"
		Set JpAdd(8,6)="北本市"
		Set JpAdd(8,7)="北葛飾郡庄和町"
		Set JpAdd(8,8)="南埼玉郡宮代町"
		Set JpAdd(8,9)="坂戸市"
		Set JpAdd(8,10)="大里郡大里村"
		Set JpAdd(8,11)="富士見市"
		Set JpAdd(8,12)="幸手市"
		Set JpAdd(8,13)="所沢市"
		Set JpAdd(8,14)="新座市"
		Set JpAdd(8,15)="日高市"
		Set JpAdd(8,16)="春日部市"
		Set JpAdd(8,17)="深谷市"
		Set JpAdd(8,18)="狭山市"
		Set JpAdd(8,19)="秩父郡両神村"
		Set JpAdd(8,20)="草加市"
		Set JpAdd(8,21)="蓮田市"
		Set JpAdd(8,22)="蕨市"
		Set JpAdd(8,23)="鴻巣市"
		Set JpAdd(8,24)="鶴ケ島市"
		Set JpAdd(9)="大分県^6"
		Set JpAdd(9,1)="大分郡庄内町"
		Set JpAdd(9,2)="大野郡三重町"
		Set JpAdd(9,3)="東国東郡国東町"
		Set JpAdd(9,4)="津久見市"
		Set JpAdd(9,5)="臼杵市"
		Set JpAdd(9,6)="西国東郡大田村"
		Set JpAdd(10)="大阪府^16"
		Set JpAdd(10,1)="八尾市"
		Set JpAdd(10,2)="吹田市"
		Set JpAdd(10,3)="四條畷市"
		Set JpAdd(10,4)="堺市"
		Set JpAdd(10,5)="大東市"
		Set JpAdd(10,6)="大阪市中央区"
		Set JpAdd(10,7)="東大阪市"
		Set JpAdd(10,8)="柏原市"
		Set JpAdd(10,9)="池田市"
		Set JpAdd(10,10)="河内長野市"
		Set JpAdd(10,11)="泉南郡岬町"
		Set JpAdd(10,12)="泉大津市"
		Set JpAdd(10,13)="茨木市"
		Set JpAdd(10,14)="豊能郡能勢町"
		Set JpAdd(10,15)="貝塚市"
		Set JpAdd(10,16)="阪南市"
		Set JpAdd(11)="奈良県^9"
		Set JpAdd(11,1)="大和高田市"
		Set JpAdd(11,2)="天理市"
		Set JpAdd(11,3)="奈良市"
		Set JpAdd(11,4)="宇陀郡大宇陀町"
		Set JpAdd(11,5)="橿原市"
		Set JpAdd(11,6)="生駒市"
		Set JpAdd(11,7)="磯城郡三宅町"
		Set JpAdd(11,8)="香芝市"
		Set JpAdd(11,9)="高市郡明日香村"
		Set JpAdd(12)="宮城県^10"
		Set JpAdd(12,1)="仙台市太白区"
		Set JpAdd(12,2)="刈田郡七ケ宿町"
		Set JpAdd(12,3)="加美郡中新田町"
		Set JpAdd(12,4)="名取市"
		Set JpAdd(12,5)="多賀城市"
		Set JpAdd(12,6)="本吉郡唐桑町"
		Set JpAdd(12,7)="気仙沼市"
		Set JpAdd(12,8)="玉造郡岩出山町"
		Set JpAdd(12,9)="白石市"
		Set JpAdd(12,10)="黒川郡大和町"
		Set JpAdd(13)="宮崎県^6"
		Set JpAdd(13,1)="日南市"
		Set JpAdd(13,2)="日向市"
		Set JpAdd(13,3)="東諸県郡国富町"
		Set JpAdd(13,4)="西臼杵郡五ケ瀬町"
		Set JpAdd(13,5)="西都市"
		Set JpAdd(13,6)="都城市"
		Set JpAdd(14)="富山県^8"
		Set JpAdd(14,1)="婦負郡八尾町"
		Set JpAdd(14,2)="富山市"
		Set JpAdd(14,3)="小矢部市"
		Set JpAdd(14,4)="新湊市"
		Set JpAdd(14,5)="氷見市"
		Set JpAdd(14,6)="滑川市"
		Set JpAdd(14,7)="高岡市"
		Set JpAdd(14,8)="黒部市"
		Set JpAdd(15)="山口県^14"
		Set JpAdd(15,1)="下関市"
		Set JpAdd(15,2)="佐波郡徳地町"
		Set JpAdd(15,3)="光市"
		Set JpAdd(15,4)="大津郡三隅町"
		Set JpAdd(15,5)="宇部市"
		Set JpAdd(15,6)="小野田市"
		Set JpAdd(15,7)="山口市"
		Set JpAdd(15,8)="徳山市"
		Set JpAdd(15,9)="柳井市"
		Set JpAdd(15,10)="萩市"
		Set JpAdd(15,11)="豊浦郡菊川町"
		Set JpAdd(15,12)="長門市"
		Set JpAdd(15,13)="防府市"
		Set JpAdd(15,14)="阿武郡むつみ村"
		Set JpAdd(16)="山形県^9"
		Set JpAdd(16,1)="上山市"
		Set JpAdd(16,2)="天童市"
		Set JpAdd(16,3)="尾花沢市"
		Set JpAdd(16,4)="新庄市"
		Set JpAdd(16,5)="東根市"
		Set JpAdd(16,6)="西田川郡温海町"
		Set JpAdd(16,7)="酒田市"
		Set JpAdd(16,8)="飽海郡八幡町"
		Set JpAdd(16,9)="鶴岡市"
		Set JpAdd(17)="山梨県^6"
		Set JpAdd(17,1)="北巨摩郡双葉町"
		Set JpAdd(17,2)="富士吉田市"
		Set JpAdd(17,3)="山梨市"
		Set JpAdd(17,4)="甲府市"
		Set JpAdd(17,5)="都留市"
		Set JpAdd(17,6)="韮崎市"
		Set JpAdd(18)="岐阜県^11"
		Set JpAdd(18,1)="中津川市"
		Set JpAdd(18,2)="吉城郡上宝村"
		Set JpAdd(18,3)="土岐市"
		Set JpAdd(18,4)="多治見市"
		Set JpAdd(18,5)="恵那市"
		Set JpAdd(18,6)="武儀郡上之保村"
		Set JpAdd(18,7)="海津郡南濃町"
		Set JpAdd(18,8)="美濃加茂市"
		Set JpAdd(18,9)="羽島市"
		Set JpAdd(18,10)="関市"
		Set JpAdd(18,11)="高山市"
		Set JpAdd(19)="岡山県^11"
		Set JpAdd(19,1)="上房郡北房町"
		Set JpAdd(19,2)="井原市"
		Set JpAdd(19,3)="川上郡備中町"
		Set JpAdd(19,4)="新見市"
		Set JpAdd(19,5)="津山市"
		Set JpAdd(19,6)="浅口郡寄島町"
		Set JpAdd(19,7)="玉野市"
		Set JpAdd(19,8)="総社市"
		Set JpAdd(19,9)="苫田郡上齋原村"
		Set JpAdd(19,10)="英田郡作東町"
		Set JpAdd(19,11)="赤磐郡吉井町"
		Set JpAdd(20)="岩手県^7"
		Set JpAdd(20,1)="北上市"
		Set JpAdd(20,2)="大船渡市"
		Set JpAdd(20,3)="気仙郡三陸町"
		Set JpAdd(20,4)="江刺市"
		Set JpAdd(20,5)="花巻市"
		Set JpAdd(20,6)="遠野市"
		Set JpAdd(20,7)="陸前高田市"
		Set JpAdd(21)="島根県^5"
		Set JpAdd(21,1)="大原郡加茂町"
		Set JpAdd(21,2)="大田市"
		Set JpAdd(21,3)="松江市"
		Set JpAdd(21,4)="江津市"
		Set JpAdd(21,5)="益田市"
		Set JpAdd(22)="広島県^8"
		Set JpAdd(22,1)="三原市"
		Set JpAdd(22,2)="世羅郡世羅町"
		Set JpAdd(22,3)="呉市"
		Set JpAdd(22,4)="大竹市"
		Set JpAdd(22,5)="尾道市"
		Set JpAdd(22,6)="廿日市市"
		Set JpAdd(22,7)="東広島市"
		Set JpAdd(22,8)="福山市"
		Set JpAdd(23)="徳島県^6"
		Set JpAdd(23,1)="名西郡石井町"
		Set JpAdd(23,2)="小松島市"
		Set JpAdd(23,3)="徳島市"
		Set JpAdd(23,4)="美馬郡一宇村"
		Set JpAdd(23,5)="那賀郡上那賀町"
		Set JpAdd(23,6)="阿南市"
		Set JpAdd(24)="愛媛県^9"
		Set JpAdd(24,1)="伊予郡中山町"
		Set JpAdd(24,2)="八幡浜市"
		Set JpAdd(24,3)="北条市"
		Set JpAdd(24,4)="周桑郡丹原町"
		Set JpAdd(24,5)="川之江市"
		Set JpAdd(24,6)="新居浜市"
		Set JpAdd(24,7)="東宇和郡城川町"
		Set JpAdd(24,8)="松山市"
		Set JpAdd(24,9)="西宇和郡三崎町"
		Set JpAdd(25)="愛知県^18"
		Set JpAdd(25,1)="丹羽郡大口町"
		Set JpAdd(25,2)="刈谷市"
		Set JpAdd(25,3)="北設楽郡富山村"
		Set JpAdd(25,4)="半田市"
		Set JpAdd(25,5)="名古屋市中区"
		Set JpAdd(25,6)="尾張旭市"
		Set JpAdd(25,7)="岩倉市"
		Set JpAdd(25,8)="愛知郡東郷町"
		Set JpAdd(25,9)="日進市"
		Set JpAdd(25,10)="東加茂郡下山村"
		Set JpAdd(25,11)="江南市"
		Set JpAdd(25,12)="津島市"
		Set JpAdd(25,13)="知多市"
		Set JpAdd(25,14)="知立市"
		Set JpAdd(25,15)="西尾市"
		Set JpAdd(25,16)="豊橋市"
		Set JpAdd(25,17)="豊田市"
		Set JpAdd(25,18)="高浜市"
		Set JpAdd(26)="新潟県^14"
		Set JpAdd(26,1)="両津市"
		Set JpAdd(26,2)="佐渡郡佐和田町"
		Set JpAdd(26,3)="刈羽郡刈羽村"
		Set JpAdd(26,4)="加茂市"
		Set JpAdd(26,5)="北蒲原郡中条町"
		Set JpAdd(26,6)="北魚沼郡入広瀬村"
		Set JpAdd(26,7)="新井市"
		Set JpAdd(26,8)="新津市"
		Set JpAdd(26,9)="新発田市"
		Set JpAdd(26,10)="村上市"
		Set JpAdd(26,11)="栃尾市"
		Set JpAdd(26,12)="燕市"
		Set JpAdd(26,13)="豊栄市"
		Set JpAdd(26,14)="長岡市"
		Set JpAdd(27)="東京都^29"
		Set JpAdd(27,1)="三鷹市"
		Set JpAdd(27,2)="世田谷区"
		Set JpAdd(27,3)="中央区"
		Set JpAdd(27,4)="中野区"
		Set JpAdd(27,5)="八王子市"
		Set JpAdd(27,6)="利島利島村"
		Set JpAdd(27,7)="台東区"
		Set JpAdd(27,8)="国立市"
		Set JpAdd(27,9)="多摩市"
		Set JpAdd(27,10)="大島大島町"
		Set JpAdd(27,11)="小平市"
		Set JpAdd(27,12)="小笠原諸島小笠原村"
		Set JpAdd(27,13)="府中市"
		Set JpAdd(27,14)="御蔵島御蔵島村"
		Set JpAdd(27,15)="新島新島村"
		Set JpAdd(27,16)="日野市"
		Set JpAdd(27,17)="昭島市"
		Set JpAdd(27,18)="東久留米市"
		Set JpAdd(27,19)="東大和市"
		Set JpAdd(27,20)="武蔵村山市"
		Set JpAdd(27,21)="武蔵野市"
		Set JpAdd(27,22)="江戸川区"
		Set JpAdd(27,23)="江東区"
		Set JpAdd(27,24)="狛江市"
		Set JpAdd(27,25)="神津島神津島村"
		Set JpAdd(27,26)="稲城市"
		Set JpAdd(27,27)="練馬区"
		Set JpAdd(27,28)="葛飾区"
		Set JpAdd(27,29)="調布市"
		Set JpAdd(28)="栃木県^9"
		Set JpAdd(28,1)="下都賀郡国分寺町"
		Set JpAdd(28,2)="今市市"
		Set JpAdd(28,3)="大田原市"
		Set JpAdd(28,4)="宇都宮市"
		Set JpAdd(28,5)="小山市"
		Set JpAdd(28,6)="真岡市"
		Set JpAdd(28,7)="矢板市"
		Set JpAdd(28,8)="那須郡南那須町"
		Set JpAdd(28,9)="黒磯市"
		Set JpAdd(29)="沖縄県^5"
		Set JpAdd(29,1)="具志川市"
		Set JpAdd(29,2)="名護市"
		Set JpAdd(29,3)="平良市"
		Set JpAdd(29,4)="石垣市"
		Set JpAdd(29,5)="石川市"
		Set JpAdd(30)="滋賀県^6"
		Set JpAdd(30,1)="伊香郡余呉町"
		Set JpAdd(30,2)="八日市市"
		Set JpAdd(30,3)="大津市"
		Set JpAdd(30,4)="草津市"
		Set JpAdd(30,5)="長浜市"
		Set JpAdd(30,6)="高島郡マキノ町"
		Set JpAdd(31)="熊本県^6"
		Set JpAdd(31,1)="下益城郡中央町"
		Set JpAdd(31,2)="人吉市"
		Set JpAdd(31,3)="八代市"
		Set JpAdd(31,4)="玉名市"
		Set JpAdd(31,5)="菊池市"
		Set JpAdd(31,6)="菊池郡七城町"
		Set JpAdd(32)="石川県^9"
		Set JpAdd(32,1)="七尾市"
		Set JpAdd(32,2)="加賀市"
		Set JpAdd(32,3)="小松市"
		Set JpAdd(32,4)="江沼郡山中町"
		Set JpAdd(32,5)="能美郡寺井町"
		Set JpAdd(32,6)="輪島市"
		Set JpAdd(32,7)="金沢市"
		Set JpAdd(32,8)="鳳至郡柳田村"
		Set JpAdd(32,9)="鹿島郡中島町"
		Set JpAdd(33)="神奈川県^9"
		Set JpAdd(33,1)="三浦市"
		Set JpAdd(33,2)="中郡二宮町"
		Set JpAdd(33,3)="厚木市"
		Set JpAdd(33,4)="川崎市中原区"
		Set JpAdd(33,5)="相模原市"
		Set JpAdd(33,6)="綾瀬市"
		Set JpAdd(33,7)="茅ケ崎市"
		Set JpAdd(33,8)="足柄上郡中井町"
		Set JpAdd(33,9)="逗子市"
		Set JpAdd(34)="福井県^8"
		Set JpAdd(34,1)="勝山市"
		Set JpAdd(34,2)="南条郡今庄町"
		Set JpAdd(34,3)="吉田郡上志比村"
		Set JpAdd(34,4)="大野市"
		Set JpAdd(34,5)="大野郡和泉村"
		Set JpAdd(34,6)="小浜市"
		Set JpAdd(34,7)="福井市"
		Set JpAdd(34,8)="足羽郡美山町"
		Set JpAdd(35)="福岡県^16"
		Set JpAdd(35,1)="中間市"
		Set JpAdd(35,2)="八女市"
		Set JpAdd(35,3)="前原市"
		Set JpAdd(35,4)="大川市"
		Set JpAdd(35,5)="大野城市"
		Set JpAdd(35,6)="小郡市"
		Set JpAdd(35,7)="春日市"
		Set JpAdd(35,8)="朝倉郡三輪町"
		Set JpAdd(35,9)="甘木市"
		Set JpAdd(35,10)="田川市"
		Set JpAdd(35,11)="直方市"
		Set JpAdd(35,12)="筑紫郡那珂川町"
		Set JpAdd(35,13)="筑紫野市"
		Set JpAdd(35,14)="行橋市"
		Set JpAdd(35,15)="豊前市"
		Set JpAdd(35,16)="飯塚市"
		Set JpAdd(36)="福島県^9"
		Set JpAdd(36,1)="いわき市"
		Set JpAdd(36,2)="原町市"
		Set JpAdd(36,3)="喜多方市"
		Set JpAdd(36,4)="岩瀬郡天栄村"
		Set JpAdd(36,5)="田村郡三春町"
		Set JpAdd(36,6)="白河市"
		Set JpAdd(36,7)="石川郡古殿町"
		Set JpAdd(36,8)="耶麻郡北塩原村"
		Set JpAdd(36,9)="郡山市"
		Set JpAdd(37)="秋田県^4"
		Set JpAdd(37,1)="本荘市"
		Set JpAdd(37,2)="河辺郡河辺町"
		Set JpAdd(37,3)="湯沢市"
		Set JpAdd(37,4)="鹿角市"
		Set JpAdd(38)="群馬県^7"
		Set JpAdd(38,1)="利根郡利根村"
		Set JpAdd(38,2)="吾妻郡中之条町"
		Set JpAdd(38,3)="太田市"
		Set JpAdd(38,4)="安中市"
		Set JpAdd(38,5)="渋川市"
		Set JpAdd(38,6)="碓氷郡松井田町"
		Set JpAdd(38,7)="藤岡市"
		Set JpAdd(39)="茨城県^12"
		Set JpAdd(39,1)="下妻市"
		Set JpAdd(39,2)="北茨城市"
		Set JpAdd(39,3)="古河市"
		Set JpAdd(39,4)="土浦市"
		Set JpAdd(39,5)="岩井市"
		Set JpAdd(39,6)="常陸太田市"
		Set JpAdd(39,7)="真壁郡協和町"
		Set JpAdd(39,8)="石岡市"
		Set JpAdd(39,9)="結城市"
		Set JpAdd(39,10)="那珂郡大宮町"
		Set JpAdd(39,11)="高萩市"
		Set JpAdd(39,12)="龍ケ崎市"
		Set JpAdd(40)="長崎県^4"
		Set JpAdd(40,1)="南松浦郡三井楽町"
		Set JpAdd(40,2)="島原市"
		Set JpAdd(40,3)="平戸市"
		Set JpAdd(40,4)="諫早市"
		Set JpAdd(41)="長野県^14"
		Set JpAdd(41,1)="上田市"
		Set JpAdd(41,2)="上高井郡小布施町"
		Set JpAdd(41,3)="伊那市"
		Set JpAdd(41,4)="佐久市"
		Set JpAdd(41,5)="北佐久郡北御牧村"
		Set JpAdd(41,6)="埴科郡坂城町"
		Set JpAdd(41,7)="小県郡丸子町"
		Set JpAdd(41,8)="岡谷市"
		Set JpAdd(41,9)="更埴市"
		Set JpAdd(41,10)="更級郡上山田町"
		Set JpAdd(41,11)="木曽郡三岳村"
		Set JpAdd(41,12)="茅野市"
		Set JpAdd(41,13)="諏訪市"
		Set JpAdd(41,14)="須坂市"
		Set JpAdd(42)="青森県^2"
		Set JpAdd(42,1)="北津軽郡中里町"
		Set JpAdd(42,2)="青森市"
		Set JpAdd(43)="静岡県^19"
		Set JpAdd(43,1)="三島市"
		Set JpAdd(43,2)="下田市"
		Set JpAdd(43,3)="伊東市"
		Set JpAdd(43,4)="富士宮市"
		Set JpAdd(43,5)="富士市"
		Set JpAdd(43,6)="島田市"
		Set JpAdd(43,7)="御殿場市"
		Set JpAdd(43,8)="掛川市"
		Set JpAdd(43,9)="榛原郡中川根町"
		Set JpAdd(43,10)="沼津市"
		Set JpAdd(43,11)="浜北市"
		Set JpAdd(43,12)="浜名郡新居町"
		Set JpAdd(43,13)="湖西市"
		Set JpAdd(43,14)="焼津市"
		Set JpAdd(43,15)="熱海市"
		Set JpAdd(43,16)="磐田市"
		Set JpAdd(43,17)="磐田郡佐久間町"
		Set JpAdd(43,18)="裾野市"
		Set JpAdd(43,19)="静岡市"
		Set JpAdd(44)="香川県^5"
		Set JpAdd(44,1)="三豊郡三野町"
		Set JpAdd(44,2)="善通寺市"
		Set JpAdd(44,3)="大川郡大内町"
		Set JpAdd(44,4)="香川郡塩江町"
		Set JpAdd(44,5)="高松市"
		Set JpAdd(45)="高知県^6"
		Set JpAdd(45,1)="南国市"
		Set JpAdd(45,2)="吾川郡伊野町"
		Set JpAdd(45,3)="土佐市"
		Set JpAdd(45,4)="安芸市"
		Set JpAdd(45,5)="室戸市"
		Set JpAdd(45,6)="宿毛市"
		Set JpAdd(46)="鳥取県^4"
		Set JpAdd(46,1)="境港市"
		Set JpAdd(46,2)="東伯郡三朝町"
		Set JpAdd(46,3)="米子市"
		Set JpAdd(46,4)="西伯郡中山町"
		Set JpAdd(47)="鹿児島県^9"
		Set JpAdd(47,1)="串木野市"
		Set JpAdd(47,2)="出水市"
		Set JpAdd(47,3)="出水郡東町"
		Set JpAdd(47,4)="大口市"
		Set JpAdd(47,5)="大島郡与論町"
		Set JpAdd(47,6)="川内市"
		Set JpAdd(47,7)="枕崎市"
		Set JpAdd(47,8)="西之表市"
		Set JpAdd(47,9)="鹿児島市"

	
 Set state=$R(47)+1
 Set town=$R($P(JpAdd(state),"^",2))+1
 Set code=($R(10)+1)_"-"_($R(20)+1)_"-"_($R(10)+1)
 Quit $P(JpAdd(state),"^",1)_JpAdd(state,town)_code
}

/// Returns a random Japanese street address.
ClassMethod StreetJPN() As %String
{
  //日本で使われているような住所を作成する。
  
 new t1,t2 	
 s t1=$lb("北","東","西","南","中","大")
 s t2=$lb("山","川","平","町","寺","島")
 Quit $li(t1,$r($ll(t1))+1)_$li(t2,$r($ll(t2))+1)_" "_($r(10)+1)_"-"_($r(10)+1)_"-"_($r(50)+1)
}

}
