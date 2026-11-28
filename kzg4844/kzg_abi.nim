# nim-kzg4844
# Copyright (c) 2023-2024 Status Research & Development GmbH
# Licensed under either of
#  * Apache License, version 2.0, ([LICENSE-APACHE](LICENSE-APACHE))
#  * MIT license ([LICENSE-MIT](LICENSE-MIT))
# at your option.
# This file may not be copied, modified, or distributed except according to
# those terms.

import std/[os, strutils]

const
  currentDir = currentSourcePath.rsplit({DirSep, AltSep}, 1)[0]
  trustedSetup* =
    staticRead(currentDir & "/csources/src/trusted_setup.txt")

import ./csources/bindings/nim/kzg_abi

export kzg_abi

when defined(kzgExternalBlstNoSha256):
  {.compile: currentDir & "/sha256.c".}
