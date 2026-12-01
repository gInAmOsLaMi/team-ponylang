use "pony_test"

actor Main is TestList
  new create(env: Env) =>
    PonyTest(env, this)

  new make() =>
    None

  fun tag tests(test: PonyTest) =>
    test(_TestTeamPonyEnvironmentReady)

class \nodoc\ iso _TestTeamPonyEnvironmentReady is UnitTest
  fun name(): String => "TeamPonyEnvironmentReady"

  fun apply(h: TestHelper) =>
    h.assert_eq[USize](2, 1 + 1)
