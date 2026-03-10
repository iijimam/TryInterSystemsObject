Class F3.General Extends F3.Person
{

Method GetPeriod() As %Integer
{
    set base=##super()
    write ..Name,"さんは一般利用者なので",base,"日間レンタルできます",!
    return base
}

Storage Default
{
<Type>%Storage.Persistent</Type>
}

}
