//======================================================================================================================
/*
  SPDX-FileCopyrightText: KYOSU Project Contributors
  SPDX-License-Identifier: BSL-1.0
*/
//======================================================================================================================

//! @defgroup kyosu_types Types
//! @brief Types of the complex numbers, the quaternions, and the higher Cayley-Dickson algebras

//! @defgroup kyosu_traits Traits
//! @brief Type traits for the Cayley-Dickson types

//! @defgroup kyosu_functions Functions
//! @brief Functions on the Cayley-Dickson types and on their SIMD registers

//! @defgroup kyosu_agnostic Algebra-Agnostic Functions
//! @ingroup kyosu_functions
//! @brief Functions defined on every Cayley-Dickson type, whatever its dimension

//! @defgroup kyosu_complex Complex-Specific Functions
//! @ingroup kyosu_functions
//! @brief Functions specific to the complex numbers

//! @defgroup kyosu_quaternion Quaternion-Specific Functions
//! @ingroup kyosu_functions
//! @brief Rotations, and conversions between a quaternion and its parametrizations

//! @defgroup kyosu_constants Constants
//! @brief Constants of the Cayley-Dickson algebras and of EVE
//!
//! The namespace `kyosu` also contains the [EVE](https://jfalcou.github.io/eve/) floating-point constants, such as
//! `kyosu::pi`. For a Cayley-Dickson type, such a constant returns a
//! value of this type whose real part is the EVE constant.

//! @defgroup kyosu_configuration Configuration
//! @brief Values that describe the library build

//! @defgroup kyosu_version version
//! @ingroup kyosu_configuration
//! @brief The library's major and minor version numbers

//! @defgroup kyosu_codename codename
//! @ingroup kyosu_configuration
//! @brief The library release name
