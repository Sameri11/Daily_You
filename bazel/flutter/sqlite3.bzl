"""Consumer recipe for sqlite3's prebuilt Android library."""

load("@rules_flutter//flutter:defs.bzl", "flutter_native_contribution")

_LIBRARIES = {
    "arm64-v8a": Label("@libsqlite3_android_arm64//file"),
}

def sqlite3_recipe(name, info):
    if info.is_plugin:
        fail("sqlite3 is not expected to be a Flutter plugin; the generator saw one")

    for abi in info.abis:
        if abi not in _LIBRARIES:
            fail("sqlite3_recipe has no prebuilt for {}; MODULE.bazel pins {}.".format(
                abi,
                sorted(_LIBRARIES),
            ))

    flutter_native_contribution(
        name = name + "_flutter_native",
        libraries = {abi: _LIBRARIES[abi] for abi in info.abis},
        code_assets = {
            "package:sqlite3/src/ffi/libsqlite3.g.dart": "libsqlite3.so",
        },
    )

    native.filegroup(name = name, srcs = [])
