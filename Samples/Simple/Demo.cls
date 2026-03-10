Class Simple.Demo
{

/// Description
ClassMethod HelloWorld(name As %String, ByRef nameReverse As %String) As %String
{
    write "Hello world!",!
    set nameReverse=$reverse(name)
    set modori=name _" は友達です。"
    return modori
}

}
