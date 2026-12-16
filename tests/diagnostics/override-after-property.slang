//DIAGNOSTIC_TEST:SIMPLE(diag=diag):

// A modifier that is not a type modifier only reaches a type expression when
// the user writes it in type position, e.g. `override` after `property`. That
// used to hit an internal error ("unknown type modifier in semantic checking");
// it must instead be diagnosed like the equivalent `override property`
// spelling: "modifier 'override' is not allowed here."

interface IFoo
{
    property float3 X { get; }
}

struct Foo : IFoo
{
    property override float3 X { get; }
/*diag:
             ^^^^^^^^ modifier not allowed
             ^^^^^^^^ modifier 'override' is not allowed here.
*/
}

struct Bar : IFoo
{
    override property float3 X { get; }
/*diag:
    ^^^^^^^^ modifier not allowed
    ^^^^^^^^ modifier 'override' is not allowed here.
*/
}
