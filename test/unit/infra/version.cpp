//======================================================================================================================
/*
  SPDX-FileCopyrightText: KYOSU Project Contributors
  SPDX-License-Identifier: BSL-1.0
*/
//======================================================================================================================
#include <kyosu/kyosu.hpp>
#include <test.hpp>
#include <string_view>

TTS_CASE("kyosu::version_type compares the major numbers, then the minor numbers")
{
  TTS_CONSTEXPR_EXPECT((kyosu::version_type{2, 9} < kyosu::version_type{3, 0}));
  TTS_CONSTEXPR_EXPECT((kyosu::version_type{3, 0} < kyosu::version_type{3, 1}));
  TTS_CONSTEXPR_EXPECT((kyosu::version_type{3, 1} > kyosu::version_type{3, 0}));
  TTS_CONSTEXPR_EXPECT((kyosu::version_type{3, 0} == kyosu::version_type{3, 0}));
  TTS_CONSTEXPR_EXPECT((kyosu::version_type{3, 0} != kyosu::version_type{3, 1}));
  TTS_CONSTEXPR_EXPECT((kyosu::version_type{3, 0} <= kyosu::version_type{3, 0}));
  TTS_CONSTEXPR_EXPECT((kyosu::version_type{3, 0} >= kyosu::version_type{3, 0}));
  TTS_CONSTEXPR_EXPECT_NOT((kyosu::version_type{3, 0} < kyosu::version_type{2, 9}));
  TTS_CONSTEXPR_EXPECT_NOT((kyosu::version_type{3, 0} >= kyosu::version_type{3, 1}));
};

TTS_CASE("kyosu::version equals 0.1")
{
  TTS_CONSTEXPR_EXPECT((kyosu::version == kyosu::version_type{0, 1}));
};

TTS_CASE("kyosu::codename is empty before the first release")
{
  TTS_CONSTEXPR_EXPECT((std::string_view(kyosu::codename) == ""));
};
