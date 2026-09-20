## @file
# ArmPkg DSC file used to build host-based unit tests.
#
# Copyright (c) 2026 NVIDIA CORPORATION & AFFILIATES. All rights reserved.
# SPDX-License-Identifier: BSD-2-Clause-Patent
#
##

[Defines]
  PLATFORM_NAME           = ArmPkgHostTest
  PLATFORM_GUID           = e76b6095-4218-48e7-8d32-bdef9ac97e6d
  PLATFORM_VERSION        = 0.1
  DSC_SPECIFICATION       = 0x00010005
  OUTPUT_DIRECTORY        = Build/ArmPkg/HostTest
  SUPPORTED_ARCHITECTURES = IA32|X64
  BUILD_TARGETS           = NOOPT
  SKUID_IDENTIFIER        = DEFAULT

!include UnitTestFrameworkPkg/UnitTestFrameworkPkgHost.dsc.inc

[PcdsPatchableInModule.common]
  # PcdFvBaseAddress is declared FixedAtBuild|PatchableInModule in
  # ArmPkg.dec. ImageInfoFvLibGoogleTest deliberately resolves it as
  # PatchableInModule here so it can inject a test-controlled value via
  # PatchPcdSet64(), matching the SecurityPkg/DxeImageVerificationLibGoogleTest
  # precedent for testing a PatchableInModule PCD -- this section just
  # gives this DSC's build a PatchableInModule resolution and a default
  # value for it, same as SecurityPkgHostTest.dsc does.
  gArmTokenSpaceGuid.PcdFvBaseAddress|0

[LibraryClasses]

[Components]
  ArmPkg/Library/ImageInfoLib/GoogleTest/ImageInfoLibGoogleTest.inf {
    <LibraryClasses>
      ImageInfoLib|ArmPkg/Library/ImageInfoLib/ImageInfoLib.inf
      PeCoffGetEntryPointLib|ArmPkg/Library/ImageInfoLib/GoogleTest/PeCoffGetEntryPointStubLib.inf
  }

  ArmPkg/Library/ImageInfoFvLib/GoogleTest/ImageInfoFvLibGoogleTest.inf {
    <LibraryClasses>
      ImageInfoLib|ArmPkg/Library/ImageInfoFvLib/ImageInfoFvLib.inf
      PeCoffGetEntryPointLib|ArmPkg/Library/ImageInfoLib/GoogleTest/PeCoffGetEntryPointStubLib.inf
      PcdLib|MdePkg/Library/BasePcdLibNull/BasePcdLibNull.inf
  }
