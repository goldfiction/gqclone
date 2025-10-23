clone=require("../app.js")
tests=require("gqtest")
assert=require("assert")
f1={}
f1.name="should be able to run"
f1.test=(done)->
  done()

f2={}
f2.name="should be able to clone"
f2.test=(done)->
    x =
    foo: 'bar'
    bar: 'foo'

    y = clone(x)

    y.foo = 'test'

    console.log x.foo isnt y.foo, x.foo, y.foo
    # => true, bar, test
    assert.equal x.foo!=y.foo,true
    done()

tests.add(f1.name,f1.test)
tests.add(f2.name,f2.test)
tests.doRun()

