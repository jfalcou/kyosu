<?xml version='1.0' encoding='UTF-8' standalone='yes' ?>
<tagfile doxygen_version="1.16.1" doxygen_gitid="669aeeefca743c148e2d935b3d3c69535c7491e6">
  <compound kind="struct">
    <name>kyosu::as_cayley_dickson_like</name>
    <filename>structkyosu_1_1as__cayley__dickson__like.html</filename>
    <templarg>typename... Ts</templarg>
  </compound>
  <compound kind="struct">
    <name>kyosu::as_real</name>
    <filename>structkyosu_1_1as__real.html</filename>
    <templarg>typename T</templarg>
    <base>as&lt; typename T &gt;</base>
  </compound>
  <compound kind="struct">
    <name>kyosu::cayley_dickson</name>
    <filename>structkyosu_1_1cayley__dickson.html</filename>
    <templarg>eve::floating_scalar_value Type</templarg>
    <templarg>unsigned int N</templarg>
    <member kind="function">
      <type>constexpr</type>
      <name>cayley_dickson</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>ae9989084b89084ec18b066cc10f1b696</anchor>
      <arglist>() noexcept</arglist>
    </member>
    <member kind="function">
      <type>constexpr</type>
      <name>cayley_dickson</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>a613622a2269e079f03c792134f3df014</anchor>
      <arglist>(cayley_dickson&lt; Type, M &gt; const &amp;a) noexcept</arglist>
    </member>
    <member kind="function">
      <type>constexpr</type>
      <name>cayley_dickson</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>acdbada4cefc392b2f5e64cefc15027a1</anchor>
      <arglist>(cayley_dickson&lt; Type, M &gt; const &amp;a, cayley_dickson&lt; Type, M &gt; const &amp;b) noexcept</arglist>
    </member>
    <member kind="function">
      <type>constexpr</type>
      <name>cayley_dickson</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>abb46b4d9c8303d77c385134f5c7aa732</anchor>
      <arglist>(eve::sized_product_type&lt; N &gt; auto const &amp;vs)</arglist>
    </member>
    <member kind="function">
      <type>constexpr</type>
      <name>cayley_dickson</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>acc0019a836c9d4d836611e6647313347</anchor>
      <arglist>(T v) noexcept</arglist>
    </member>
    <member kind="function">
      <type>constexpr</type>
      <name>cayley_dickson</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>ab9bf59fb3598092de70d6a845b379579</anchor>
      <arglist>(T0 v0, Ts... vs) noexcept</arglist>
    </member>
    <member kind="function">
      <type>KYOSU_ABI auto &amp;</type>
      <name>operator++</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>a8b6ede4700829c4ea79f5b9ef43afe1c</anchor>
      <arglist>() noexcept</arglist>
    </member>
    <member kind="function">
      <type>KYOSU_ABI auto</type>
      <name>operator++</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>adf87c49b360dc368c4c8651a93d7d404</anchor>
      <arglist>(int) noexcept</arglist>
    </member>
    <member kind="function">
      <type>KYOSU_ABI auto &amp;</type>
      <name>operator--</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>a5ca57b0e67e06e641713be62663dd858</anchor>
      <arglist>() noexcept</arglist>
    </member>
    <member kind="function">
      <type>KYOSU_ABI auto</type>
      <name>operator--</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>aca0c1f68c3f11892442c61116c05b377</anchor>
      <arglist>(int) noexcept</arglist>
    </member>
    <member kind="function">
      <type>constexpr cayley_dickson &amp;</type>
      <name>operator=</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>af0c578f9fe827951a11310c4472687ff</anchor>
      <arglist>(T const &amp;a) noexcept</arglist>
    </member>
    <member kind="function">
      <type></type>
      <name>cayley_dickson</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>aa0be302941e24075875f2ff22e1bc866</anchor>
      <arglist>(Tuple const &amp;) -&gt; cayley_dickson&lt; kumi::element_t&lt; 0, Tuple &gt;, kumi::size_v&lt; Tuple &gt; &gt;</arglist>
    </member>
    <member kind="function">
      <type></type>
      <name>cayley_dickson</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>aa72548959abb0145c1eef8e8cf2928b4</anchor>
      <arglist>(T0, Ts...) -&gt; cayley_dickson&lt; T0, 1+sizeof...(Ts)&gt;</arglist>
    </member>
    <member kind="function">
      <type>KYOSU_ABI constexpr auto &amp;</type>
      <name>operator+=</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>a41d4a3fadf79be66b10cd01addf326f8</anchor>
      <arglist>(concepts::cayley_dickson auto &amp;self, concepts::real auto other) noexcept</arglist>
    </member>
    <member kind="function">
      <type>KYOSU_ABI constexpr auto &amp;</type>
      <name>operator+=</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>a9d07b77689324f9020a2318a8ae3d2c1</anchor>
      <arglist>(Self &amp;self, Other const &amp;other) noexcept</arglist>
    </member>
    <member kind="function">
      <type>KYOSU_ABI constexpr auto &amp;</type>
      <name>operator-=</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>ada75bdddc563fffb6aef83d70a6b6f35</anchor>
      <arglist>(concepts::cayley_dickson auto &amp;self, concepts::real auto other) noexcept</arglist>
    </member>
    <member kind="function">
      <type>KYOSU_ABI constexpr auto &amp;</type>
      <name>operator-=</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>a0523d4dd6b338b065e7ef28209b6b475</anchor>
      <arglist>(Self &amp;self, Other const &amp;other) noexcept</arglist>
    </member>
    <member kind="function">
      <type>KYOSU_ABI constexpr auto &amp;</type>
      <name>operator*=</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>a87bb0b012ca6a1310422672159cd49d3</anchor>
      <arglist>(concepts::cayley_dickson auto &amp;self, concepts::real auto other) noexcept</arglist>
    </member>
    <member kind="function">
      <type>KYOSU_ABI constexpr Self &amp;</type>
      <name>operator*=</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>a4c87d1878074b1166752917bd8b75ab8</anchor>
      <arglist>(Self &amp;self, Other const &amp;other) noexcept</arglist>
    </member>
    <member kind="function">
      <type>KYOSU_ABI constexpr auto &amp;</type>
      <name>operator/=</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>ad20f3da8ed0e7e4a6ac0b62bfbfec5a2</anchor>
      <arglist>(concepts::cayley_dickson auto &amp;self, concepts::real auto other) noexcept</arglist>
    </member>
    <member kind="function">
      <type>KYOSU_ABI constexpr Self &amp;</type>
      <name>operator/=</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>ad184e4c4298b1fd83b18ff011b80f537</anchor>
      <arglist>(Self &amp;self, Other const &amp;other) noexcept</arglist>
    </member>
    <member kind="function">
      <type>auto &amp;</type>
      <name>operator&lt;&lt;</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>a1d50add5f2f5370f64b20919751ccdcf</anchor>
      <arglist>(std::basic_ostream&lt; C, Ct &gt; &amp;os, CD const &amp;z)</arglist>
    </member>
    <member kind="function">
      <type>constexpr kyosu::complex_t&lt; double &gt;</type>
      <name>operator&quot;&quot;_i</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>a1a8dfb5ebec66f24fce04469de86120b</anchor>
      <arglist>(long double d) noexcept</arglist>
    </member>
    <member kind="function">
      <type>constexpr kyosu::complex_t&lt; float &gt;</type>
      <name>operator&quot;&quot;_if</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>a9f6fc5aa16208b342059eabb36dbf8a5</anchor>
      <arglist>(long double d) noexcept</arglist>
    </member>
    <member kind="function">
      <type>constexpr kyosu::quaternion_t&lt; double &gt;</type>
      <name>operator&quot;&quot;_j</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>abc2491a56ef3c5cb615ddf96eb265510</anchor>
      <arglist>(long double d) noexcept</arglist>
    </member>
    <member kind="function">
      <type>constexpr kyosu::quaternion_t&lt; float &gt;</type>
      <name>operator&quot;&quot;_jf</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>a032f8a8437b972416acb47c33b144556</anchor>
      <arglist>(long double d) noexcept</arglist>
    </member>
    <member kind="function">
      <type>constexpr kyosu::quaternion_t&lt; double &gt;</type>
      <name>operator&quot;&quot;_k</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>ab81a5e9b87e5ca0c50cf8e6eb56217c5</anchor>
      <arglist>(long double d) noexcept</arglist>
    </member>
    <member kind="function">
      <type>constexpr kyosu::quaternion_t&lt; float &gt;</type>
      <name>operator&quot;&quot;_kf</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>a810e99156f3dfbd5d36030c0b585a9f7</anchor>
      <arglist>(long double d) noexcept</arglist>
    </member>
    <member kind="function">
      <type>KYOSU_ABI constexpr auto</type>
      <name>operator+</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>a09f4620b46caeb6f285aa2d04a02f708</anchor>
      <arglist>(Z const &amp;z) noexcept</arglist>
    </member>
    <member kind="function">
      <type>KYOSU_ABI constexpr auto</type>
      <name>operator-</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>a64b2d2ad49a90331544de7c1c0aff01b</anchor>
      <arglist>(Z const &amp;z) noexcept</arglist>
    </member>
    <member kind="function">
      <type>KYOSU_ABI as_cayley_dickson_t&lt; T1, T2 &gt;</type>
      <name>operator+</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>afda1b7c3efb151e25dc5a01961eb8536</anchor>
      <arglist>(T1 const &amp;a, T2 const &amp;b) noexcept</arglist>
    </member>
    <member kind="function">
      <type>KYOSU_ABI as_cayley_dickson_t&lt; T1, T2 &gt;</type>
      <name>operator-</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>ac920407c6f3c0902d73d845bb5230107</anchor>
      <arglist>(T1 const &amp;a, T2 const &amp;b) noexcept</arglist>
    </member>
    <member kind="function">
      <type>KYOSU_ABI as_cayley_dickson_t&lt; T1, T2 &gt;</type>
      <name>operator*</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>a76526abf896d747e16493258fd31ffd3</anchor>
      <arglist>(T1 const &amp;a, T2 const &amp;b) noexcept</arglist>
    </member>
    <member kind="function">
      <type>KYOSU_ABI as_cayley_dickson_t&lt; T1, T2 &gt;</type>
      <name>operator/</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>aa180c5a8c22f657d9394052185f8fd5a</anchor>
      <arglist>(T1 const &amp;a, T2 const &amp;b) noexcept</arglist>
    </member>
    <member kind="function">
      <type>KYOSU_ABI constexpr auto</type>
      <name>operator==</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>aef37b309892eb0f2d6a33dc7ddc4f8f3</anchor>
      <arglist>(T1 const &amp;a, T2 b)</arglist>
    </member>
    <member kind="function">
      <type>KYOSU_ABI constexpr auto</type>
      <name>operator==</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>aef37b309892eb0f2d6a33dc7ddc4f8f3</anchor>
      <arglist>(T1 const &amp;a, T2 b)</arglist>
    </member>
    <member kind="function">
      <type>KYOSU_ABI constexpr auto</type>
      <name>operator!=</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>ab2e9ef04f942095c7af4e11052d8da38</anchor>
      <arglist>(T1 const &amp;a, T2 b)</arglist>
    </member>
    <member kind="function">
      <type>KYOSU_ABI constexpr auto</type>
      <name>operator!=</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>ab2e9ef04f942095c7af4e11052d8da38</anchor>
      <arglist>(T1 const &amp;a, T2 b)</arglist>
    </member>
    <member kind="function">
      <type></type>
      <name>cayley_dickson</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>aa0be302941e24075875f2ff22e1bc866</anchor>
      <arglist>(Tuple const &amp;) -&gt; cayley_dickson&lt; kumi::element_t&lt; 0, Tuple &gt;, kumi::size_v&lt; Tuple &gt; &gt;</arglist>
    </member>
    <member kind="function">
      <type></type>
      <name>cayley_dickson</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>aa72548959abb0145c1eef8e8cf2928b4</anchor>
      <arglist>(T0, Ts...) -&gt; cayley_dickson&lt; T0, 1+sizeof...(Ts)&gt;</arglist>
    </member>
    <member kind="function">
      <type>KYOSU_ABI constexpr auto &amp;</type>
      <name>operator+=</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>a41d4a3fadf79be66b10cd01addf326f8</anchor>
      <arglist>(concepts::cayley_dickson auto &amp;self, concepts::real auto other) noexcept</arglist>
    </member>
    <member kind="function">
      <type>KYOSU_ABI constexpr auto &amp;</type>
      <name>operator+=</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>a9d07b77689324f9020a2318a8ae3d2c1</anchor>
      <arglist>(Self &amp;self, Other const &amp;other) noexcept</arglist>
    </member>
    <member kind="function">
      <type>KYOSU_ABI constexpr auto &amp;</type>
      <name>operator-=</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>ada75bdddc563fffb6aef83d70a6b6f35</anchor>
      <arglist>(concepts::cayley_dickson auto &amp;self, concepts::real auto other) noexcept</arglist>
    </member>
    <member kind="function">
      <type>KYOSU_ABI constexpr auto &amp;</type>
      <name>operator-=</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>a0523d4dd6b338b065e7ef28209b6b475</anchor>
      <arglist>(Self &amp;self, Other const &amp;other) noexcept</arglist>
    </member>
    <member kind="function">
      <type>KYOSU_ABI constexpr auto &amp;</type>
      <name>operator*=</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>a87bb0b012ca6a1310422672159cd49d3</anchor>
      <arglist>(concepts::cayley_dickson auto &amp;self, concepts::real auto other) noexcept</arglist>
    </member>
    <member kind="function">
      <type>KYOSU_ABI constexpr Self &amp;</type>
      <name>operator*=</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>a4c87d1878074b1166752917bd8b75ab8</anchor>
      <arglist>(Self &amp;self, Other const &amp;other) noexcept</arglist>
    </member>
    <member kind="function">
      <type>KYOSU_ABI constexpr auto &amp;</type>
      <name>operator/=</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>ad20f3da8ed0e7e4a6ac0b62bfbfec5a2</anchor>
      <arglist>(concepts::cayley_dickson auto &amp;self, concepts::real auto other) noexcept</arglist>
    </member>
    <member kind="function">
      <type>KYOSU_ABI constexpr Self &amp;</type>
      <name>operator/=</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>ad184e4c4298b1fd83b18ff011b80f537</anchor>
      <arglist>(Self &amp;self, Other const &amp;other) noexcept</arglist>
    </member>
    <member kind="function">
      <type>auto &amp;</type>
      <name>operator&lt;&lt;</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>a1d50add5f2f5370f64b20919751ccdcf</anchor>
      <arglist>(std::basic_ostream&lt; C, Ct &gt; &amp;os, CD const &amp;z)</arglist>
    </member>
    <member kind="function">
      <type>constexpr kyosu::complex_t&lt; double &gt;</type>
      <name>operator&quot;&quot;_i</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>a1a8dfb5ebec66f24fce04469de86120b</anchor>
      <arglist>(long double d) noexcept</arglist>
    </member>
    <member kind="function">
      <type>constexpr kyosu::complex_t&lt; float &gt;</type>
      <name>operator&quot;&quot;_if</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>a9f6fc5aa16208b342059eabb36dbf8a5</anchor>
      <arglist>(long double d) noexcept</arglist>
    </member>
    <member kind="function">
      <type>constexpr kyosu::quaternion_t&lt; double &gt;</type>
      <name>operator&quot;&quot;_j</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>abc2491a56ef3c5cb615ddf96eb265510</anchor>
      <arglist>(long double d) noexcept</arglist>
    </member>
    <member kind="function">
      <type>constexpr kyosu::quaternion_t&lt; float &gt;</type>
      <name>operator&quot;&quot;_jf</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>a032f8a8437b972416acb47c33b144556</anchor>
      <arglist>(long double d) noexcept</arglist>
    </member>
    <member kind="function">
      <type>constexpr kyosu::quaternion_t&lt; double &gt;</type>
      <name>operator&quot;&quot;_k</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>ab81a5e9b87e5ca0c50cf8e6eb56217c5</anchor>
      <arglist>(long double d) noexcept</arglist>
    </member>
    <member kind="function">
      <type>constexpr kyosu::quaternion_t&lt; float &gt;</type>
      <name>operator&quot;&quot;_kf</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>a810e99156f3dfbd5d36030c0b585a9f7</anchor>
      <arglist>(long double d) noexcept</arglist>
    </member>
    <member kind="function">
      <type>KYOSU_ABI constexpr auto</type>
      <name>operator+</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>a09f4620b46caeb6f285aa2d04a02f708</anchor>
      <arglist>(Z const &amp;z) noexcept</arglist>
    </member>
    <member kind="function">
      <type>KYOSU_ABI constexpr auto</type>
      <name>operator-</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>a64b2d2ad49a90331544de7c1c0aff01b</anchor>
      <arglist>(Z const &amp;z) noexcept</arglist>
    </member>
    <member kind="function">
      <type>KYOSU_ABI as_cayley_dickson_t&lt; T1, T2 &gt;</type>
      <name>operator+</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>afda1b7c3efb151e25dc5a01961eb8536</anchor>
      <arglist>(T1 const &amp;a, T2 const &amp;b) noexcept</arglist>
    </member>
    <member kind="function">
      <type>KYOSU_ABI as_cayley_dickson_t&lt; T1, T2 &gt;</type>
      <name>operator-</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>ac920407c6f3c0902d73d845bb5230107</anchor>
      <arglist>(T1 const &amp;a, T2 const &amp;b) noexcept</arglist>
    </member>
    <member kind="function">
      <type>KYOSU_ABI as_cayley_dickson_t&lt; T1, T2 &gt;</type>
      <name>operator*</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>a76526abf896d747e16493258fd31ffd3</anchor>
      <arglist>(T1 const &amp;a, T2 const &amp;b) noexcept</arglist>
    </member>
    <member kind="function">
      <type>KYOSU_ABI as_cayley_dickson_t&lt; T1, T2 &gt;</type>
      <name>operator/</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>aa180c5a8c22f657d9394052185f8fd5a</anchor>
      <arglist>(T1 const &amp;a, T2 const &amp;b) noexcept</arglist>
    </member>
    <member kind="function">
      <type>KYOSU_ABI constexpr auto</type>
      <name>operator==</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>aef37b309892eb0f2d6a33dc7ddc4f8f3</anchor>
      <arglist>(T1 const &amp;a, T2 b)</arglist>
    </member>
    <member kind="function">
      <type>KYOSU_ABI constexpr auto</type>
      <name>operator==</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>aef37b309892eb0f2d6a33dc7ddc4f8f3</anchor>
      <arglist>(T1 const &amp;a, T2 b)</arglist>
    </member>
    <member kind="function">
      <type>KYOSU_ABI constexpr auto</type>
      <name>operator!=</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>ab2e9ef04f942095c7af4e11052d8da38</anchor>
      <arglist>(T1 const &amp;a, T2 b)</arglist>
    </member>
    <member kind="function">
      <type>KYOSU_ABI constexpr auto</type>
      <name>operator!=</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>ab2e9ef04f942095c7af4e11052d8da38</anchor>
      <arglist>(T1 const &amp;a, T2 b)</arglist>
    </member>
  </compound>
  <compound kind="struct">
    <name>kyosu::complexify</name>
    <filename>structkyosu_1_1complexify.html</filename>
    <templarg>typename T</templarg>
  </compound>
  <compound kind="struct">
    <name>kyosu::complexify_if</name>
    <filename>structkyosu_1_1complexify__if.html</filename>
    <templarg>typename O</templarg>
    <templarg>typename T</templarg>
  </compound>
  <compound kind="struct">
    <name>kyosu::promoting_elementwise_callable</name>
    <filename>structkyosu_1_1promoting__elementwise__callable.html</filename>
    <templarg>template&lt; typename &gt; class Func</templarg>
    <templarg>typename OptionsValues</templarg>
    <templarg>typename... Options</templarg>
  </compound>
  <compound kind="struct">
    <name>kyosu::promoting_strict_elementwise_callable</name>
    <filename>structkyosu_1_1promoting__strict__elementwise__callable.html</filename>
    <templarg>template&lt; typename &gt; class Func</templarg>
    <templarg>typename OptionsValues</templarg>
    <templarg>typename... Options</templarg>
  </compound>
  <compound kind="struct">
    <name>kyosu::version_type</name>
    <filename>structkyosu_1_1version__type.html</filename>
    <member kind="variable">
      <type>int</type>
      <name>major</name>
      <anchorfile>structkyosu_1_1version__type.html</anchorfile>
      <anchor>ac8947941479c38403a09c14a60b03f01</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>int</type>
      <name>minor</name>
      <anchorfile>structkyosu_1_1version__type.html</anchorfile>
      <anchor>aec7b96885baf2e6f10efbdef9d935a0b</anchor>
      <arglist></arglist>
    </member>
    <member kind="friend">
      <type>friend constexpr auto</type>
      <name>operator&lt;=&gt;</name>
      <anchorfile>structkyosu_1_1version__type.html</anchorfile>
      <anchor>ae037622c2caf4c770bb285d20d064054</anchor>
      <arglist>(version_type, version_type)=default</arglist>
    </member>
  </compound>
  <compound kind="concept">
    <name>kyosu::concepts::cayley_dickson</name>
    <filename>conceptkyosu_1_1concepts_1_1cayley__dickson.html</filename>
  </compound>
  <compound kind="concept">
    <name>kyosu::concepts::complex</name>
    <filename>conceptkyosu_1_1concepts_1_1complex.html</filename>
  </compound>
  <compound kind="concept">
    <name>kyosu::concepts::octonion</name>
    <filename>conceptkyosu_1_1concepts_1_1octonion.html</filename>
  </compound>
  <compound kind="concept">
    <name>kyosu::concepts::quaternion</name>
    <filename>conceptkyosu_1_1concepts_1_1quaternion.html</filename>
  </compound>
  <compound kind="concept">
    <name>kyosu::concepts::real</name>
    <filename>conceptkyosu_1_1concepts_1_1real.html</filename>
  </compound>
  <compound kind="namespace">
    <name>kyosu</name>
    <filename>namespacekyosu.html</filename>
    <class kind="struct">kyosu::as_cayley_dickson_like</class>
    <class kind="struct">kyosu::as_real</class>
    <class kind="struct">kyosu::cayley_dickson</class>
    <class kind="struct">kyosu::complexify</class>
    <class kind="struct">kyosu::complexify_if</class>
    <class kind="struct">kyosu::promoting_elementwise_callable</class>
    <class kind="struct">kyosu::promoting_strict_elementwise_callable</class>
    <class kind="struct">kyosu::version_type</class>
    <member kind="typedef">
      <type>typename as_cayley_dickson_n&lt; Dim, Ts... &gt;::type</type>
      <name>as_cayley_dickson_n_t</name>
      <anchorfile>group__kyosu__as__cayley__dickson__n__t.html</anchorfile>
      <anchor>gaf7c4903a116759d01743171c0a35228e</anchor>
      <arglist></arglist>
    </member>
    <member kind="typedef">
      <type>typename as_cayley_dickson&lt; Ts... &gt;::type</type>
      <name>as_cayley_dickson_t</name>
      <anchorfile>group__kyosu__as__cayley__dickson__t.html</anchorfile>
      <anchor>ga6f301126b2c1c5b95881eed87db64528</anchor>
      <arglist></arglist>
    </member>
    <member kind="typedef">
      <type>typename as_real_type&lt; T &gt;::type</type>
      <name>as_real_type_t</name>
      <anchorfile>group__kyosu__as__real__type__t.html</anchorfile>
      <anchor>ga8fa92706207ae1c5154fe1bebbb6f1b7</anchor>
      <arglist></arglist>
    </member>
    <member kind="typedef">
      <type>as_cayley_dickson_n_t&lt; 2, T &gt;</type>
      <name>complex_t</name>
      <anchorfile>group__kyosu__complex__t.html</anchorfile>
      <anchor>gaaf28d9e820c913900721fd76f1294ba0</anchor>
      <arglist></arglist>
    </member>
    <member kind="typedef">
      <type>as_cayley_dickson_n_t&lt; 8, T &gt;</type>
      <name>octonion_t</name>
      <anchorfile>group__kyosu__octonion__t.html</anchorfile>
      <anchor>ga32a99f9b0d87ec2fc2060f0ef906f63c</anchor>
      <arglist></arglist>
    </member>
    <member kind="typedef">
      <type>as_cayley_dickson_n_t&lt; 4, T &gt;</type>
      <name>quaternion_t</name>
      <anchorfile>group__kyosu__quaternion__t.html</anchorfile>
      <anchor>gac5346b943b4a79d5ee50b67c34c2f0ec</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>abs</name>
      <anchorfile>group__kyosu__abs.html</anchorfile>
      <anchor>ga07f36f89f90af71fe90878cf006bcec1</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>acos</name>
      <anchorfile>group__kyosu__acos.html</anchorfile>
      <anchor>ga1bb6e993ed4d4989589cbfada680ef10</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>acosh</name>
      <anchorfile>group__kyosu__acosh.html</anchorfile>
      <anchor>ga28173f379b8bee54a47506d2f44a716b</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>acot</name>
      <anchorfile>group__kyosu__acot.html</anchorfile>
      <anchor>gae0973c4558c1910874346767a051a738</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>acoth</name>
      <anchorfile>group__kyosu__acoth.html</anchorfile>
      <anchor>gaf2d9feb2072e16f6f5891ff88844ef50</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>acsc</name>
      <anchorfile>group__kyosu__acsc.html</anchorfile>
      <anchor>ga455e7053cecd5fcfa637bc2c6a263300</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>acsch</name>
      <anchorfile>group__kyosu__acsch.html</anchorfile>
      <anchor>ga9355cda9c62abf53488683ffcb00dd91</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>add</name>
      <anchorfile>group__kyosu__add.html</anchorfile>
      <anchor>ga11a08597070348ed6aa1403ab0c518f4</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>agd</name>
      <anchorfile>group__kyosu__agd.html</anchorfile>
      <anchor>gab144e5996eabb67d88966b918a1b729b</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>airy</name>
      <anchorfile>group__kyosu__airy.html</anchorfile>
      <anchor>gada8f5784eb959d8366a1eaaec2072e0c</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>airy_ai</name>
      <anchorfile>group__kyosu__airy__ai.html</anchorfile>
      <anchor>gaab00749aff483b13ebe3152ba0f2c902</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>airy_bi</name>
      <anchorfile>group__kyosu__airy__bi.html</anchorfile>
      <anchor>gacb8a1c4c75ad4e66550f3f35798b1156</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>align</name>
      <anchorfile>group__kyosu__align.html</anchorfile>
      <anchor>ga41d3d673c64b47447daf9ef805c862e1</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>am</name>
      <anchorfile>group__kyosu__am.html</anchorfile>
      <anchor>ga0f34d7d1341e3925b9cdec64c1c794fd</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>arg</name>
      <anchorfile>group__kyosu__arg.html</anchorfile>
      <anchor>gab05878b38b425a1a8342164d674bd505</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>asec</name>
      <anchorfile>group__kyosu__asec.html</anchorfile>
      <anchor>ga8ba7a5e591a81729abc051e6db997d20</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>asech</name>
      <anchorfile>group__kyosu__asech.html</anchorfile>
      <anchor>gac33e053aaf268225d531f2af329b8d08</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>asin</name>
      <anchorfile>group__kyosu__asin.html</anchorfile>
      <anchor>gaeaa5be6587b017856ef8b81d02c20d8b</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>asinh</name>
      <anchorfile>group__kyosu__asinh.html</anchorfile>
      <anchor>gafa620441cd8103cf577defbb4245ff2c</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>associator</name>
      <anchorfile>group__kyosu__associator.html</anchorfile>
      <anchor>gaaec1fc39d2fd6926af4e5ac7d449e4a4</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>atan</name>
      <anchorfile>group__kyosu__atan.html</anchorfile>
      <anchor>ga1e57ebacf6710b9ef63ed6898ef92017</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>atanh</name>
      <anchorfile>group__kyosu__atanh.html</anchorfile>
      <anchor>gae4897a312f2d83fa70cad7c76845f304</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>average</name>
      <anchorfile>group__kyosu__average.html</anchorfile>
      <anchor>ga576f74bcb4de00f17d464d90ed8f9dbf</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>bessel_h</name>
      <anchorfile>group__kyosu__bessel__h.html</anchorfile>
      <anchor>gae283b6dc39eff0d6c14dadb1f30060d0</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>bessel_i</name>
      <anchorfile>group__kyosu__bessel__i.html</anchorfile>
      <anchor>gaf65e00609c1e197d3b75a4ceb2b4e262</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>bessel_j</name>
      <anchorfile>group__kyosu__bessel__j.html</anchorfile>
      <anchor>ga8e21dc6be94f0cdf0a6ca9a6c4f18abd</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>bessel_k</name>
      <anchorfile>group__kyosu__bessel__k.html</anchorfile>
      <anchor>gaf651dcfc2de47ffd92dc5bfb00bdb2bf</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>bessel_y</name>
      <anchorfile>group__kyosu__bessel__y.html</anchorfile>
      <anchor>gacba2b6f6bc0888802833c374b6975187</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>beta</name>
      <anchorfile>group__kyosu__beta.html</anchorfile>
      <anchor>ga5eac6b483910231efda084816509335c</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>cbrt</name>
      <anchorfile>group__kyosu__cbrt.html</anchorfile>
      <anchor>ga41c1d416423edfcc1e6162ab67d0a103</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>ceil</name>
      <anchorfile>group__kyosu__ceil.html</anchorfile>
      <anchor>ga6d38edb9430df0ad8a7ee9d9e670a369</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>chi</name>
      <anchorfile>group__kyosu__chi.html</anchorfile>
      <anchor>ga175b38fbd1d7f2558df7386e51504cb9</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>cinf</name>
      <anchorfile>group__kyosu__cinf.html</anchorfile>
      <anchor>ga84618d4585d5aa831074b3c409632853</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr char const  *</type>
      <name>codename</name>
      <anchorfile>group__kyosu__codename.html</anchorfile>
      <anchor>gaa289ee8afda44499a68bcedc1310cf48</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>commutator</name>
      <anchorfile>group__kyosu__commutator.html</anchorfile>
      <anchor>ga2cc05681eb32e91dde590dd9468dbb22</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>complex</name>
      <anchorfile>group__kyosu__to__complex.html</anchorfile>
      <anchor>ga539fc9d0401c174a2ebeaa2a65d7e4fe</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>conj</name>
      <anchorfile>group__kyosu__conj.html</anchorfile>
      <anchor>ga200523d00c004ea4c44a62f24642f115</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>convert</name>
      <anchorfile>group__kyosu__convert.html</anchorfile>
      <anchor>gad133fab28632aa4a2b374d2168efabce</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>cos</name>
      <anchorfile>group__kyosu__cos.html</anchorfile>
      <anchor>ga6a0d72cc3507122a28059aa385c27807</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>cosh</name>
      <anchorfile>group__kyosu__cosh.html</anchorfile>
      <anchor>ga1b7bc2ed3237b9305e55b94d0c117612</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>cot</name>
      <anchorfile>group__kyosu__cot.html</anchorfile>
      <anchor>gae8ff14d7d0fd8587e9cf6a15c3aed1b5</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>coth</name>
      <anchorfile>group__kyosu__coth.html</anchorfile>
      <anchor>gaeb5516a89921d24ded2ac29ee745b813</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>csc</name>
      <anchorfile>group__kyosu__csc.html</anchorfile>
      <anchor>ga3f5d7d94f42f75a3090920ada6385dcf</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>csch</name>
      <anchorfile>group__kyosu__csch.html</anchorfile>
      <anchor>ga4acd226bd1cf1e86814587f3c0860995</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>dec</name>
      <anchorfile>group__kyosu__dec.html</anchorfile>
      <anchor>ga4e4c2dd6cbbe223c55438fe21dfe1b61</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>deta</name>
      <anchorfile>group__kyosu__deta.html</anchorfile>
      <anchor>ga9985ff6b0c6fe66b5f7cd011fc19186c</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>digamma</name>
      <anchorfile>group__kyosu__digamma.html</anchorfile>
      <anchor>ga750c12b5b3815288ae1393018d5cc844</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr unsigned int</type>
      <name>dimension_v</name>
      <anchorfile>group__kyosu__dimension__v.html</anchorfile>
      <anchor>ga637a90c0a80484ac1ac41e0cd0eab0bb</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>dist</name>
      <anchorfile>group__kyosu__dist.html</anchorfile>
      <anchor>ga18674e5d700b8d61a7224d92c0d17d01</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>div</name>
      <anchorfile>group__kyosu__div.html</anchorfile>
      <anchor>ga640e2ad638a87d78628c463b8c106968</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>dot</name>
      <anchorfile>group__kyosu__dot.html</anchorfile>
      <anchor>ga45bd6cd0385d708950518b821ca1bfc3</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>ellint_fe</name>
      <anchorfile>group__kyosu__ellint__fe.html</anchorfile>
      <anchor>gaa79225f3cee3d0a4fbde010e90042ee2</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>ellint_rc</name>
      <anchorfile>group__kyosu__ellint__rc.html</anchorfile>
      <anchor>gab9fac1ad55cb2271a8e2cc40957faa70</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>ellint_rd</name>
      <anchorfile>group__kyosu__ellint__rd.html</anchorfile>
      <anchor>ga0e2256778a9b878c834cfc0b39e6214f</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>ellint_rf</name>
      <anchorfile>group__kyosu__ellint__rf.html</anchorfile>
      <anchor>ga11ddf18a3f92a50bcb6c0cbe73eb0ad5</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>ellint_rg</name>
      <anchorfile>group__kyosu__ellint__rg.html</anchorfile>
      <anchor>ga8335384b098421cd26bbe03466405475</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>ellint_rj</name>
      <anchorfile>group__kyosu__ellint__rj.html</anchorfile>
      <anchor>ga9913e9cf23491a80bbd109de14e97620</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>erf</name>
      <anchorfile>group__kyosu__erf.html</anchorfile>
      <anchor>ga71f06b2370c6296715647b615e5f0bb8</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>erfcx</name>
      <anchorfile>group__kyosu__erfcx.html</anchorfile>
      <anchor>ga95757e6335df98d458232907d22b7a65</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>erfi</name>
      <anchorfile>group__kyosu__erfi.html</anchorfile>
      <anchor>ga28c8aa959b564e378b252090b50d2b8d</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>eta</name>
      <anchorfile>group__kyosu__eta.html</anchorfile>
      <anchor>ga770c6c6ce5c6529c4cbe2ba73dc73de4</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>exp</name>
      <anchorfile>group__kyosu__exp.html</anchorfile>
      <anchor>ga830794a99df589e464957c59461dbb5a</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>exp10</name>
      <anchorfile>group__kyosu__exp10.html</anchorfile>
      <anchor>ga1d6e165c4371b911e38f7e2c1882efe9</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>exp2</name>
      <anchorfile>group__kyosu__exp2.html</anchorfile>
      <anchor>ga495ce192fc2e81905a15e47462dfbe06</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>exp_i</name>
      <anchorfile>group__kyosu__exp__i.html</anchorfile>
      <anchor>ga2eb0deb23c262f07533189f9b4067586</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>exp_int</name>
      <anchorfile>group__kyosu__exp__int.html</anchorfile>
      <anchor>ga66627abd6d69e91add5ce9b74ebbeafa</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>expm1</name>
      <anchorfile>group__kyosu__expm1.html</anchorfile>
      <anchor>ga1100cfcd1ad7c5c3b7acf1c74e633bbf</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>expmx2</name>
      <anchorfile>group__kyosu__expmx2.html</anchorfile>
      <anchor>ga2ccf33f751edba6b803c023ba0f7f5f0</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>expx2</name>
      <anchorfile>group__kyosu__expx2.html</anchorfile>
      <anchor>gafe6b3a476c353d38643a73957e9d251c</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>faddeeva</name>
      <anchorfile>group__kyosu__faddeeva.html</anchorfile>
      <anchor>gad5c821e5cec999e9679bdffce24c5731</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>fam</name>
      <anchorfile>group__kyosu__fam.html</anchorfile>
      <anchor>ga4e2d6b3b876da452835fcd6b1d3a11ce</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>floor</name>
      <anchorfile>group__kyosu__floor.html</anchorfile>
      <anchor>gafdc5a742fb065da71138023a65aa374a</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>fma</name>
      <anchorfile>group__kyosu__fma.html</anchorfile>
      <anchor>ga7f21d3841a1b9fad10e0c7e9d9694427</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>fms</name>
      <anchorfile>group__kyosu__fms.html</anchorfile>
      <anchor>ga17f5c3cf343b017df8a4086f1f1eb339</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>fnan</name>
      <anchorfile>group__kyosu__fnan.html</anchorfile>
      <anchor>ga3867adb18d18e356f8f7980f3b03f0da</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>fnma</name>
      <anchorfile>group__kyosu__fnma.html</anchorfile>
      <anchor>ga37ced4951c1c12e1a0ae64926a0d98df</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>fnms</name>
      <anchorfile>group__kyosu__fnms.html</anchorfile>
      <anchor>gad9f52d1f57373f778e995c838087371c</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>frac</name>
      <anchorfile>group__kyosu__frac.html</anchorfile>
      <anchor>ga07158d1fd061b49f37026fa830381632</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>from_angle_axis</name>
      <anchorfile>group__kyosu__from__angle__axis.html</anchorfile>
      <anchor>gab8cb5c0fe95380eb8a9a34206b4171f4</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>from_cylindrical</name>
      <anchorfile>group__kyosu__from__cylindrical.html</anchorfile>
      <anchor>gaccdc63ec0890f3f0fec7c5a8ad3d4846</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>from_cylindrospherical</name>
      <anchorfile>group__kyosu__from__cylindrospherical.html</anchorfile>
      <anchor>ga5ca459588969bf98204fc4a4b0fa4814</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>from_euler</name>
      <anchorfile>group__kyosu__from__euler.html</anchorfile>
      <anchor>ga4be48498194516a1743c29740b423421</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>from_multipolar</name>
      <anchorfile>group__kyosu__from__multipolar.html</anchorfile>
      <anchor>gaad13b67a8cf09cc0131d72a374fa8b77</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>from_polar</name>
      <anchorfile>group__kyosu__from__polar.html</anchorfile>
      <anchor>ga7a3ec649c93e9fcba6dfdceedaef725c</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>from_rotation_matrix</name>
      <anchorfile>group__kyosu__from__rotation__matrix.html</anchorfile>
      <anchor>ga516fa3e5a4dd2aa2639e865da4a71033</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>from_semipolar</name>
      <anchorfile>group__kyosu__from__semipolar.html</anchorfile>
      <anchor>gaec6a93c1d7ba261126e99b5f16845b5a</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>from_spherical</name>
      <anchorfile>group__kyosu__from__spherical.html</anchorfile>
      <anchor>ga470b5d51c0c07ac00771f67e122ba5f0</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>fsm</name>
      <anchorfile>group__kyosu__fsm.html</anchorfile>
      <anchor>gabb13967e6b6a705703813f35f3a28ecc</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>gd</name>
      <anchorfile>group__kyosu__gd.html</anchorfile>
      <anchor>gaedc165504fbf2330d3127e471373a81e</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>gegenbauer</name>
      <anchorfile>group__kyosu__gegenbauer.html</anchorfile>
      <anchor>gaf7e6853598191ced29c40fd0ce2358c6</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>harmmean</name>
      <anchorfile>group__kyosu__harmmean.html</anchorfile>
      <anchor>gab71a7ad9d447ced5e06f9999d569147d</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>horner</name>
      <anchorfile>group__kyosu__horner.html</anchorfile>
      <anchor>ga22902dd5a944ad563a7d601d8c006558</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>hypergeometric</name>
      <anchorfile>group__kyosu__hypergeometric.html</anchorfile>
      <anchor>gafdd23e4d837cba1aeb0fd033a229b231</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>hypot</name>
      <anchorfile>group__kyosu__hypot.html</anchorfile>
      <anchor>gae1b5af5821563bde389afc0790e91c35</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>i</name>
      <anchorfile>group__kyosu__i.html</anchorfile>
      <anchor>ga482046ef266667314bd166633d342ae1</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>if_else</name>
      <anchorfile>group__kyosu__if__else.html</anchorfile>
      <anchor>ga20b01a8fb2351dcb73cde1fcf554fbc4</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>ilpart</name>
      <anchorfile>group__kyosu__ilpart.html</anchorfile>
      <anchor>ga014a994f31e5ac7c6e785f85dc731b71</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>imag</name>
      <anchorfile>group__kyosu__imag.html</anchorfile>
      <anchor>ga52fbad7f4ccac3d03bc07a0303ac8972</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>inc</name>
      <anchorfile>group__kyosu__inc.html</anchorfile>
      <anchor>ga13e04208e0fe2e0b77c2c852ca8fc59c</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>inject</name>
      <anchorfile>group__kyosu__inject.html</anchorfile>
      <anchor>gab1019098e9cbbbb1fa3f7940ac687472</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>ipart</name>
      <anchorfile>group__kyosu__ipart.html</anchorfile>
      <anchor>gaa1ff59b54940199b62d4cdc437ed9c57</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>is_cinf</name>
      <anchorfile>group__kyosu__is__cinf.html</anchorfile>
      <anchor>ga4070b73cd7fdaf706daa29689314a17e</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>is_denormal</name>
      <anchorfile>group__kyosu__is__denormal.html</anchorfile>
      <anchor>gac5775b1aee6298d784ec591b24b52537</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>is_equal</name>
      <anchorfile>group__kyosu__is__equal.html</anchorfile>
      <anchor>ga3a1d201948b699da474ea92b80a493ae</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>is_eqz</name>
      <anchorfile>group__kyosu__is__eqz.html</anchorfile>
      <anchor>ga38d472c4b5ef115c4fb55bbef1ce23c4</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>is_finite</name>
      <anchorfile>group__kyosu__is__finite.html</anchorfile>
      <anchor>ga0226e7e9cd09f716b66d7db1bad384f6</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>is_flint</name>
      <anchorfile>group__kyosu__is__flint.html</anchorfile>
      <anchor>gacc8b52ffe015c46479df494bb04afda5</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>is_fnan</name>
      <anchorfile>group__kyosu__is__fnan.html</anchorfile>
      <anchor>ga739985e533c5e5ddcd464a4384650c11</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>is_imag</name>
      <anchorfile>group__kyosu__is__imag.html</anchorfile>
      <anchor>ga427f3f0d2becce0e1ea145b6c5cac981</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>is_infinite</name>
      <anchorfile>group__kyosu__is__infinite.html</anchorfile>
      <anchor>ga7adf5f674ebc92caafbf43cfb66f41a9</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>is_nan</name>
      <anchorfile>group__kyosu__is__nan.html</anchorfile>
      <anchor>gaaa59386fc554eba55db0c3ff577f4742</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>is_nez</name>
      <anchorfile>group__kyosu__is__nez.html</anchorfile>
      <anchor>ga25a46cb4f42d7a2162be969aabe0ed99</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>is_not_cinf</name>
      <anchorfile>group__kyosu__is__not__cinf.html</anchorfile>
      <anchor>gaac2d6edcaff1bdb45e9b904f689ad618</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>is_not_denormal</name>
      <anchorfile>group__kyosu__is__not__denormal.html</anchorfile>
      <anchor>ga26e8fde09db8c5d0611dc57a1732efbd</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>is_not_equal</name>
      <anchorfile>group__kyosu__is__not__equal.html</anchorfile>
      <anchor>ga2bcfdb808ebcd5ba2d1ac7804c6453b4</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>is_not_finite</name>
      <anchorfile>group__kyosu__is__not__finite.html</anchorfile>
      <anchor>gaefa92bff15329568dcdef0daf994b65b</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>is_not_flint</name>
      <anchorfile>group__kyosu__is__not__flint.html</anchorfile>
      <anchor>gae9a71a557a01c96db97777de3b52b274</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>is_not_fnan</name>
      <anchorfile>group__kyosu__is__not__fnan.html</anchorfile>
      <anchor>gad34a19642ca9ea4d6e8862b6e34aae18</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>is_not_infinite</name>
      <anchorfile>group__kyosu__is__not__infinite.html</anchorfile>
      <anchor>gab170bbe364f69b8283fd7e5017a3eae0</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>is_not_nan</name>
      <anchorfile>group__kyosu__is__not__nan.html</anchorfile>
      <anchor>ga4809ccf18c10ad7f9c627d69aff2c6e0</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>is_not_real</name>
      <anchorfile>group__kyosu__is__not__real.html</anchorfile>
      <anchor>ga1d803b2bb7d2339327fae8b76e797578</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>is_pure</name>
      <anchorfile>group__kyosu__is__pure.html</anchorfile>
      <anchor>ga675994be1c4e96daa388f8421f6bc446</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>is_real</name>
      <anchorfile>group__kyosu__is__real.html</anchorfile>
      <anchor>gaecc11cb78ef0392e1596cb6fb1922565</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>is_unitary</name>
      <anchorfile>group__kyosu__is__unitary.html</anchorfile>
      <anchor>gadd113ce152e8116c522760c5c23be952</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>j</name>
      <anchorfile>group__kyosu__j.html</anchorfile>
      <anchor>gad033e91d77e6d275e6aa9b966be51d84</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>jacobi_elliptic</name>
      <anchorfile>group__kyosu__jacobi__elliptic.html</anchorfile>
      <anchor>gacc1616e23124386a8095125c537ce4dd</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>jlpart</name>
      <anchorfile>group__kyosu__jlpart.html</anchorfile>
      <anchor>ga09c7873663a215f2db0e452931181f5a</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>jpart</name>
      <anchorfile>group__kyosu__jpart.html</anchorfile>
      <anchor>ga3a56f4e9287090aeb574add40c3b9ffa</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>k</name>
      <anchorfile>group__kyosu__k.html</anchorfile>
      <anchor>ga03ca094899a9aa4cc1046316965932dc</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>klpart</name>
      <anchorfile>group__kyosu__klpart.html</anchorfile>
      <anchor>gad3ba652b0edc79d3f8d5782b63aa99ef</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kolmmean</name>
      <anchorfile>group__kyosu__kolmmean.html</anchorfile>
      <anchor>ga2ef5b86cdf6a5c96d7aa130e960f7224</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kpart</name>
      <anchorfile>group__kyosu__kpart.html</anchorfile>
      <anchor>ga3730be30b4be29ed07052500321f2cea</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kronecker</name>
      <anchorfile>group__kyosu__kronecker.html</anchorfile>
      <anchor>ga5a2b1df3a169de99254e75aa332bb21b</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kummer</name>
      <anchorfile>group__kyosu__kummer.html</anchorfile>
      <anchor>gae37f5af3575e159307a7a06369551ab5</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>lambda</name>
      <anchorfile>group__kyosu__lambda.html</anchorfile>
      <anchor>ga9aa202fe321ea763bc37a436875e5a3f</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>lbeta</name>
      <anchorfile>group__kyosu__lbeta.html</anchorfile>
      <anchor>gadb79c34a21e61d449b947cfad7603641</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>ldiv</name>
      <anchorfile>group__kyosu__ldiv.html</anchorfile>
      <anchor>ga613b33d441ed8fff9463faca2726b24b</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>legendre</name>
      <anchorfile>group__kyosu__legendre.html</anchorfile>
      <anchor>ga46c000fa0f2f6b9858a2f754a77604d2</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>lerp</name>
      <anchorfile>group__kyosu__lerp.html</anchorfile>
      <anchor>gaa0a3fd85b9596a39049008a9c35f3dad</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>linfnorm</name>
      <anchorfile>group__kyosu__linfnorm.html</anchorfile>
      <anchor>ga284bc35bf16f341218e444a4f02c7c4b</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>lipart</name>
      <anchorfile>group__kyosu__ilpart.html</anchorfile>
      <anchor>gac54aedbdf6d0f16e75d1676cef31e0f1</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>ljpart</name>
      <anchorfile>group__kyosu__jlpart.html</anchorfile>
      <anchor>gafee29f424a03576213812017f0248c63</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>lkpart</name>
      <anchorfile>group__kyosu__klpart.html</anchorfile>
      <anchor>ga8ecdd4bd29e3d6db8ddf9fe6d2eb6f63</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>log</name>
      <anchorfile>group__kyosu__log.html</anchorfile>
      <anchor>ga8fc79cddaf2800cdfe9092121697bc84</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>log10</name>
      <anchorfile>group__kyosu__log10.html</anchorfile>
      <anchor>ga4812e41f7eef83ef4b0da153ae95b834</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>log1p</name>
      <anchorfile>group__kyosu__log1p.html</anchorfile>
      <anchor>gab1384bffce44c8eab2e9cd5891675ac6</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>log2</name>
      <anchorfile>group__kyosu__log2.html</anchorfile>
      <anchor>gafc6141365d710ce5463b1c7faa5d7df6</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>log_abs</name>
      <anchorfile>group__kyosu__log__abs.html</anchorfile>
      <anchor>gafdee5d7e78bac7fe360900950dc5e2c9</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>log_abs_gamma</name>
      <anchorfile>group__kyosu__log__abs__gamma.html</anchorfile>
      <anchor>ga5e8676b1811c99274a5137dff58db73e</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>log_gamma</name>
      <anchorfile>group__kyosu__log__gamma.html</anchorfile>
      <anchor>ga2fda91ac37e50e42d850824a6227b0b0</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>lpart</name>
      <anchorfile>group__kyosu__lpart.html</anchorfile>
      <anchor>ga17db4e50e0b192f703f4bebc403c96f2</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>lpnorm</name>
      <anchorfile>group__kyosu__lpnorm.html</anchorfile>
      <anchor>ga8161b87b9f959626e6a7c6615ec2a016</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>lrising_factorial</name>
      <anchorfile>group__kyosu__lrising__factorial.html</anchorfile>
      <anchor>gaf501837813692d3a6bc7945deed56e91</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>manhattan</name>
      <anchorfile>group__kyosu__manhattan.html</anchorfile>
      <anchor>ga059c5042ce2cf779060b66c2bef21369</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>maxabs</name>
      <anchorfile>group__kyosu__maxabs.html</anchorfile>
      <anchor>ga048ec56a090bd3a7ff49a08aa1cc78c9</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>maxmag</name>
      <anchorfile>group__kyosu__maxmag.html</anchorfile>
      <anchor>gaa572864efc406669a897dce935ed614f</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>mi</name>
      <anchorfile>group__kyosu__mi.html</anchorfile>
      <anchor>ga84c2c6499ddbca866417a14f26082e4e</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>minabs</name>
      <anchorfile>group__kyosu__minabs.html</anchorfile>
      <anchor>gaef94c443befb66027059c9efe222b930</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>minmag</name>
      <anchorfile>group__kyosu__minmag.html</anchorfile>
      <anchor>ga7f6d3054ed71a4dbf067b0c95fb0e926</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>minus</name>
      <anchorfile>group__kyosu__minus.html</anchorfile>
      <anchor>ga866303b4a7433e5320efc6b961a04238</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>mul</name>
      <anchorfile>group__kyosu__mul.html</anchorfile>
      <anchor>gaeddec11aea969142b392ddeb31d0acd2</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>muli</name>
      <anchorfile>group__kyosu__muli.html</anchorfile>
      <anchor>ga7cdada51fed09f28cc5b124218c3cea1</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>mulmi</name>
      <anchorfile>group__kyosu__mulmi.html</anchorfile>
      <anchor>gafa5c4f96de55d7a79d7370bbc94f7ae4</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>nearest</name>
      <anchorfile>group__kyosu__nearest.html</anchorfile>
      <anchor>ga9afe946bf408a3b1a51a7638259e8d52</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>negmaxabs</name>
      <anchorfile>group__kyosu__negmaxabs.html</anchorfile>
      <anchor>ga3599357eac4b776914143162ca9a4113</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>negminabs</name>
      <anchorfile>group__kyosu__negminabs.html</anchorfile>
      <anchor>ga0c40f941f17d43ec172bd5237b5b3050</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>nthroot</name>
      <anchorfile>group__kyosu__nthroot.html</anchorfile>
      <anchor>ga471d1797028b8620781771560141f643</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>omega</name>
      <anchorfile>group__kyosu__omega.html</anchorfile>
      <anchor>ga42eda66321c7e6f914da57632d2c7171</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>oneminus</name>
      <anchorfile>group__kyosu__oneminus.html</anchorfile>
      <anchor>ga3eb1e03fa104020e08af0522f8466a49</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>pow</name>
      <anchorfile>group__kyosu__pow.html</anchorfile>
      <anchor>ga97d3defb194c1305f7c300b894db74cf</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>pow1p</name>
      <anchorfile>group__kyosu__pow1p.html</anchorfile>
      <anchor>gac98efadbc741693aaa2c357a0e3dbfc3</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>pow_abs</name>
      <anchorfile>group__kyosu__pow__abs.html</anchorfile>
      <anchor>gaf87572d94b095251a683e18a085cc73d</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>powm1</name>
      <anchorfile>group__kyosu__powm1.html</anchorfile>
      <anchor>ga759ec43c97d3e73d64a52c82a83668e8</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>proj</name>
      <anchorfile>group__kyosu__proj.html</anchorfile>
      <anchor>gab57572932f646557e7abb1913779b1e9</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>pure</name>
      <anchorfile>group__kyosu__pure.html</anchorfile>
      <anchor>ga37bba2f84782689e47a7a96e91942d1d</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>quaternion</name>
      <anchorfile>group__kyosu__to__quaternion.html</anchorfile>
      <anchor>gabd8ce9f7b3d175563492104622121c65</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>radinpi</name>
      <anchorfile>group__kyosu__radinpi.html</anchorfile>
      <anchor>ga83cbbb10fa6c80d2af00a0c116817716</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>real</name>
      <anchorfile>group__kyosu__real.html</anchorfile>
      <anchor>gae03accbd73aa297f793fd07a1dba6f4b</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>rec</name>
      <anchorfile>group__kyosu__rec.html</anchorfile>
      <anchor>ga7b1d6a9049864b2c2377eb2e1b447b25</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>reldist</name>
      <anchorfile>group__kyosu__reldist.html</anchorfile>
      <anchor>gafa94d09cf6d08ebaad5f5a3b3bf5064b</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>reverse_horner</name>
      <anchorfile>group__kyosu__reverse__horner.html</anchorfile>
      <anchor>gad74f71aea8468f975967b3aa33855bc0</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>rising_factorial</name>
      <anchorfile>group__kyosu__rising__factorial.html</anchorfile>
      <anchor>ga76b0be252b098e0980efbc9a9ca32fda</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>rot_angle</name>
      <anchorfile>group__kyosu__rot__angle.html</anchorfile>
      <anchor>ga0cbe54cc424b20b395f70794b67a9738</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>rot_axis</name>
      <anchorfile>group__kyosu__rot__axis.html</anchorfile>
      <anchor>ga15c4fe51dcbdc2a691ce079280ed6104</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>rotate_vec</name>
      <anchorfile>group__kyosu__rotate__vec.html</anchorfile>
      <anchor>gaf8108d28c6cb860e02c13e82070f7386</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>rsqrt</name>
      <anchorfile>group__kyosu__rsqrt.html</anchorfile>
      <anchor>ga1e335d6f96acc111206d087c884b2136</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>sec</name>
      <anchorfile>group__kyosu__sec.html</anchorfile>
      <anchor>ga644815c4f99336a20bd215ed3dd9b928</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>sech</name>
      <anchorfile>group__kyosu__sech.html</anchorfile>
      <anchor>ga4cf49f593da8ff883b29631b06ff2e03</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>sign</name>
      <anchorfile>group__kyosu__sign.html</anchorfile>
      <anchor>gaf5f0b88d8235b67ff675e3f78cefff00</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>signnz</name>
      <anchorfile>group__kyosu__signnz.html</anchorfile>
      <anchor>gacc16835b2ad20de53a458cadce7a3675</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>sin</name>
      <anchorfile>group__kyosu__sin.html</anchorfile>
      <anchor>gae6f10735fe05df483422831ce585b328</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>sinc</name>
      <anchorfile>group__kyosu__sinc.html</anchorfile>
      <anchor>gab56da3e328b729ec03a7254f9380eb04</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>sincos</name>
      <anchorfile>group__kyosu__sincos.html</anchorfile>
      <anchor>ga8b1f2ee5853549ac3026e7f48552acf2</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>sinh</name>
      <anchorfile>group__kyosu__sinh.html</anchorfile>
      <anchor>ga4fe8dd2029a92fbf4dae86a0798ea96f</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>sinhc</name>
      <anchorfile>group__kyosu__sinhc.html</anchorfile>
      <anchor>ga3d8a4708bd0fa3357873c3daa02215e2</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>sinhcosh</name>
      <anchorfile>group__kyosu__sinhcosh.html</anchorfile>
      <anchor>ga25713e195ec1bf3f78d548c33fca47c6</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>slerp</name>
      <anchorfile>group__kyosu__slerp.html</anchorfile>
      <anchor>ga608119fb6e77425485d9d31d4e991934</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>sqr</name>
      <anchorfile>group__kyosu__sqr.html</anchorfile>
      <anchor>ga242caf2fffb272757c2d34aad4765d46</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>sqr_abs</name>
      <anchorfile>group__kyosu__sqr__abs.html</anchorfile>
      <anchor>gac0936ed43c024c7e732c341b16c3464e</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>sqrt</name>
      <anchorfile>group__kyosu__sqrt.html</anchorfile>
      <anchor>gad49c5502cf9017f4d0bef533bb8f515c</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>sub</name>
      <anchorfile>group__kyosu__sub.html</anchorfile>
      <anchor>ga839f3004e8d33e4957ed6dc908d16442</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>tan</name>
      <anchorfile>group__kyosu__tan.html</anchorfile>
      <anchor>ga523a1c6bc060564f4fa1e9b8378de754</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>tanh</name>
      <anchorfile>group__kyosu__tanh.html</anchorfile>
      <anchor>gac3f0edb261a1f5d972ba81181743b078</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>tchebytchev</name>
      <anchorfile>group__kyosu__tchebytchev.html</anchorfile>
      <anchor>gafd4501f56644e860cbac2ae4bfafb730</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>tgamma</name>
      <anchorfile>group__kyosu__tgamma.html</anchorfile>
      <anchor>gaf68732a17af4fd20205617ee90a35401</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>tgamma_inv</name>
      <anchorfile>group__kyosu__tgamma__inv.html</anchorfile>
      <anchor>ga190f819ff913be3403b3104fe9e95c27</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>to_angle_axis</name>
      <anchorfile>group__kyosu__to__angle__axis.html</anchorfile>
      <anchor>gad0853f4e624d05fc41fc39b619c59ab5</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>to_cylindrical</name>
      <anchorfile>group__kyosu__to__cylindrical.html</anchorfile>
      <anchor>gac591073bd2c74435c0c896a1d0a43e15</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>to_cylindrospherical</name>
      <anchorfile>group__kyosu__to__cylindrospherical.html</anchorfile>
      <anchor>ga4abd5ab1f0d8faa1648e61110d163f97</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>to_euler</name>
      <anchorfile>group__kyosu__to__euler.html</anchorfile>
      <anchor>gac3bf5cd85facb2e5c81467800449f250</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>to_multipolar</name>
      <anchorfile>group__kyosu__to__multipolar.html</anchorfile>
      <anchor>gab83ba2bd10aadd393728c8ad886911db</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>to_polar</name>
      <anchorfile>group__kyosu__to__polar.html</anchorfile>
      <anchor>ga0ce74d80eea4d61e7928b3d261f1267d</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>to_rotation_matrix</name>
      <anchorfile>group__kyosu__to__rotation__matrix.html</anchorfile>
      <anchor>ga79009720094cea9ed144d821b77592be</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>to_semipolar</name>
      <anchorfile>group__kyosu__to__semipolar.html</anchorfile>
      <anchor>ga61fd9287f369fcdc69f3434d097b1188</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>to_spherical</name>
      <anchorfile>group__kyosu__to__spherical.html</anchorfile>
      <anchor>ga942f649373d6f11b4f40a72c870d02e8</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>tricomi</name>
      <anchorfile>group__kyosu__tricomi.html</anchorfile>
      <anchor>ga665e31e32af777b964ee7f2c1acb34ac</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>trunc</name>
      <anchorfile>group__kyosu__trunc.html</anchorfile>
      <anchor>ga8dd901424feb614a6d84cacbb4d45146</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr version_type</type>
      <name>version</name>
      <anchorfile>group__kyosu__version.html</anchorfile>
      <anchor>ga388fa63f6639fe9a92973535f548a719</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>xi</name>
      <anchorfile>group__kyosu__xi.html</anchorfile>
      <anchor>ga8898820ab8b59fb43b9770ff93467102</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>zeta</name>
      <anchorfile>group__kyosu__zeta.html</anchorfile>
      <anchor>ga91ed7eb3db6f0f2bebebc6a06ecf7ce4</anchor>
      <arglist></arglist>
    </member>
    <member kind="function">
      <type>constexpr kyosu::complex_t&lt; double &gt;</type>
      <name>operator&quot;&quot;_i</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>a1a8dfb5ebec66f24fce04469de86120b</anchor>
      <arglist>(long double d) noexcept</arglist>
    </member>
    <member kind="function">
      <type>constexpr kyosu::complex_t&lt; float &gt;</type>
      <name>operator&quot;&quot;_if</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>a9f6fc5aa16208b342059eabb36dbf8a5</anchor>
      <arglist>(long double d) noexcept</arglist>
    </member>
    <member kind="function">
      <type>constexpr kyosu::quaternion_t&lt; double &gt;</type>
      <name>operator&quot;&quot;_j</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>abc2491a56ef3c5cb615ddf96eb265510</anchor>
      <arglist>(long double d) noexcept</arglist>
    </member>
    <member kind="function">
      <type>constexpr kyosu::quaternion_t&lt; float &gt;</type>
      <name>operator&quot;&quot;_jf</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>a032f8a8437b972416acb47c33b144556</anchor>
      <arglist>(long double d) noexcept</arglist>
    </member>
    <member kind="function">
      <type>constexpr kyosu::quaternion_t&lt; double &gt;</type>
      <name>operator&quot;&quot;_k</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>ab81a5e9b87e5ca0c50cf8e6eb56217c5</anchor>
      <arglist>(long double d) noexcept</arglist>
    </member>
    <member kind="function">
      <type>constexpr kyosu::quaternion_t&lt; float &gt;</type>
      <name>operator&quot;&quot;_kf</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>a810e99156f3dfbd5d36030c0b585a9f7</anchor>
      <arglist>(long double d) noexcept</arglist>
    </member>
    <member kind="function">
      <type>KYOSU_ABI as_cayley_dickson_t&lt; T1, T2 &gt;</type>
      <name>operator*</name>
      <anchorfile>namespacekyosu.html</anchorfile>
      <anchor>a76526abf896d747e16493258fd31ffd3</anchor>
      <arglist>(T1 const &amp;a, T2 const &amp;b) noexcept</arglist>
    </member>
    <member kind="function">
      <type>KYOSU_ABI as_cayley_dickson_t&lt; T1, T2 &gt;</type>
      <name>operator+</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>afda1b7c3efb151e25dc5a01961eb8536</anchor>
      <arglist>(T1 const &amp;a, T2 const &amp;b) noexcept</arglist>
    </member>
    <member kind="function">
      <type>KYOSU_ABI as_cayley_dickson_t&lt; T1, T2 &gt;</type>
      <name>operator-</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>ac920407c6f3c0902d73d845bb5230107</anchor>
      <arglist>(T1 const &amp;a, T2 const &amp;b) noexcept</arglist>
    </member>
    <member kind="function">
      <type>KYOSU_ABI as_cayley_dickson_t&lt; T1, T2 &gt;</type>
      <name>operator*</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>a76526abf896d747e16493258fd31ffd3</anchor>
      <arglist>(T1 const &amp;a, T2 const &amp;b) noexcept</arglist>
    </member>
    <member kind="function">
      <type>KYOSU_ABI as_cayley_dickson_t&lt; T1, T2 &gt;</type>
      <name>operator/</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>aa180c5a8c22f657d9394052185f8fd5a</anchor>
      <arglist>(T1 const &amp;a, T2 const &amp;b) noexcept</arglist>
    </member>
    <member kind="function">
      <type>KYOSU_ABI constexpr auto</type>
      <name>operator==</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>aef37b309892eb0f2d6a33dc7ddc4f8f3</anchor>
      <arglist>(T1 const &amp;a, T2 b)</arglist>
    </member>
    <member kind="function">
      <type>KYOSU_ABI constexpr auto</type>
      <name>operator==</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>aef37b309892eb0f2d6a33dc7ddc4f8f3</anchor>
      <arglist>(T1 const &amp;a, T2 b)</arglist>
    </member>
    <member kind="function">
      <type>KYOSU_ABI constexpr auto</type>
      <name>operator!=</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>ab2e9ef04f942095c7af4e11052d8da38</anchor>
      <arglist>(T1 const &amp;a, T2 b)</arglist>
    </member>
    <member kind="function">
      <type>KYOSU_ABI constexpr auto</type>
      <name>operator!=</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>ab2e9ef04f942095c7af4e11052d8da38</anchor>
      <arglist>(T1 const &amp;a, T2 b)</arglist>
    </member>
    <member kind="function">
      <type></type>
      <name>cayley_dickson</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>aa0be302941e24075875f2ff22e1bc866</anchor>
      <arglist>(Tuple const &amp;) -&gt; cayley_dickson&lt; kumi::element_t&lt; 0, Tuple &gt;, kumi::size_v&lt; Tuple &gt; &gt;</arglist>
    </member>
    <member kind="function">
      <type></type>
      <name>cayley_dickson</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>aa72548959abb0145c1eef8e8cf2928b4</anchor>
      <arglist>(T0, Ts...) -&gt; cayley_dickson&lt; T0, 1+sizeof...(Ts)&gt;</arglist>
    </member>
    <member kind="function">
      <type>KYOSU_ABI constexpr auto &amp;</type>
      <name>operator+=</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>a41d4a3fadf79be66b10cd01addf326f8</anchor>
      <arglist>(concepts::cayley_dickson auto &amp;self, concepts::real auto other) noexcept</arglist>
    </member>
    <member kind="function">
      <type>KYOSU_ABI constexpr auto &amp;</type>
      <name>operator+=</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>a9d07b77689324f9020a2318a8ae3d2c1</anchor>
      <arglist>(Self &amp;self, Other const &amp;other) noexcept</arglist>
    </member>
    <member kind="function">
      <type>KYOSU_ABI constexpr auto &amp;</type>
      <name>operator-=</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>ada75bdddc563fffb6aef83d70a6b6f35</anchor>
      <arglist>(concepts::cayley_dickson auto &amp;self, concepts::real auto other) noexcept</arglist>
    </member>
    <member kind="function">
      <type>KYOSU_ABI constexpr auto &amp;</type>
      <name>operator-=</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>a0523d4dd6b338b065e7ef28209b6b475</anchor>
      <arglist>(Self &amp;self, Other const &amp;other) noexcept</arglist>
    </member>
    <member kind="function">
      <type>KYOSU_ABI constexpr auto &amp;</type>
      <name>operator*=</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>a87bb0b012ca6a1310422672159cd49d3</anchor>
      <arglist>(concepts::cayley_dickson auto &amp;self, concepts::real auto other) noexcept</arglist>
    </member>
    <member kind="function">
      <type>KYOSU_ABI constexpr Self &amp;</type>
      <name>operator*=</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>a4c87d1878074b1166752917bd8b75ab8</anchor>
      <arglist>(Self &amp;self, Other const &amp;other) noexcept</arglist>
    </member>
    <member kind="function">
      <type>KYOSU_ABI constexpr auto &amp;</type>
      <name>operator/=</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>ad20f3da8ed0e7e4a6ac0b62bfbfec5a2</anchor>
      <arglist>(concepts::cayley_dickson auto &amp;self, concepts::real auto other) noexcept</arglist>
    </member>
    <member kind="function">
      <type>KYOSU_ABI constexpr Self &amp;</type>
      <name>operator/=</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>ad184e4c4298b1fd83b18ff011b80f537</anchor>
      <arglist>(Self &amp;self, Other const &amp;other) noexcept</arglist>
    </member>
    <member kind="function">
      <type>auto &amp;</type>
      <name>operator&lt;&lt;</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>a1d50add5f2f5370f64b20919751ccdcf</anchor>
      <arglist>(std::basic_ostream&lt; C, Ct &gt; &amp;os, CD const &amp;z)</arglist>
    </member>
    <member kind="function">
      <type>KYOSU_ABI constexpr auto</type>
      <name>operator+</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>a09f4620b46caeb6f285aa2d04a02f708</anchor>
      <arglist>(Z const &amp;z) noexcept</arglist>
    </member>
    <member kind="function">
      <type>KYOSU_ABI constexpr auto</type>
      <name>operator-</name>
      <anchorfile>structkyosu_1_1cayley__dickson.html</anchorfile>
      <anchor>a64b2d2ad49a90331544de7c1c0aff01b</anchor>
      <arglist>(Z const &amp;z) noexcept</arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_cinf</name>
    <title>cinf</title>
    <filename>group__kyosu__cinf.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::cinf</name>
      <anchorfile>group__kyosu__cinf.html</anchorfile>
      <anchor>ga84618d4585d5aa831074b3c409632853</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_fnan</name>
    <title>fnan</title>
    <filename>group__kyosu__fnan.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::fnan</name>
      <anchorfile>group__kyosu__fnan.html</anchorfile>
      <anchor>ga3867adb18d18e356f8f7980f3b03f0da</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_i</name>
    <title>i</title>
    <filename>group__kyosu__i.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::i</name>
      <anchorfile>group__kyosu__i.html</anchorfile>
      <anchor>ga482046ef266667314bd166633d342ae1</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_j</name>
    <title>j</title>
    <filename>group__kyosu__j.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::j</name>
      <anchorfile>group__kyosu__j.html</anchorfile>
      <anchor>gad033e91d77e6d275e6aa9b966be51d84</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_k</name>
    <title>k</title>
    <filename>group__kyosu__k.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::k</name>
      <anchorfile>group__kyosu__k.html</anchorfile>
      <anchor>ga03ca094899a9aa4cc1046316965932dc</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_mi</name>
    <title>mi</title>
    <filename>group__kyosu__mi.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::mi</name>
      <anchorfile>group__kyosu__mi.html</anchorfile>
      <anchor>ga84c2c6499ddbca866417a14f26082e4e</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_abs</name>
    <title>abs</title>
    <filename>group__kyosu__abs.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::abs</name>
      <anchorfile>group__kyosu__abs.html</anchorfile>
      <anchor>ga07f36f89f90af71fe90878cf006bcec1</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_acos</name>
    <title>acos</title>
    <filename>group__kyosu__acos.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::acos</name>
      <anchorfile>group__kyosu__acos.html</anchorfile>
      <anchor>ga1bb6e993ed4d4989589cbfada680ef10</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_acosh</name>
    <title>acosh</title>
    <filename>group__kyosu__acosh.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::acosh</name>
      <anchorfile>group__kyosu__acosh.html</anchorfile>
      <anchor>ga28173f379b8bee54a47506d2f44a716b</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_acot</name>
    <title>acot</title>
    <filename>group__kyosu__acot.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::acot</name>
      <anchorfile>group__kyosu__acot.html</anchorfile>
      <anchor>gae0973c4558c1910874346767a051a738</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_acoth</name>
    <title>acoth</title>
    <filename>group__kyosu__acoth.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::acoth</name>
      <anchorfile>group__kyosu__acoth.html</anchorfile>
      <anchor>gaf2d9feb2072e16f6f5891ff88844ef50</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_acsc</name>
    <title>acsc</title>
    <filename>group__kyosu__acsc.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::acsc</name>
      <anchorfile>group__kyosu__acsc.html</anchorfile>
      <anchor>ga455e7053cecd5fcfa637bc2c6a263300</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_acsch</name>
    <title>acsch</title>
    <filename>group__kyosu__acsch.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::acsch</name>
      <anchorfile>group__kyosu__acsch.html</anchorfile>
      <anchor>ga9355cda9c62abf53488683ffcb00dd91</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_add</name>
    <title>add</title>
    <filename>group__kyosu__add.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::add</name>
      <anchorfile>group__kyosu__add.html</anchorfile>
      <anchor>ga11a08597070348ed6aa1403ab0c518f4</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_agd</name>
    <title>agd</title>
    <filename>group__kyosu__agd.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::agd</name>
      <anchorfile>group__kyosu__agd.html</anchorfile>
      <anchor>gab144e5996eabb67d88966b918a1b729b</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_airy</name>
    <title>airy</title>
    <filename>group__kyosu__airy.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::airy</name>
      <anchorfile>group__kyosu__airy.html</anchorfile>
      <anchor>gada8f5784eb959d8366a1eaaec2072e0c</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_airy_ai</name>
    <title>airy_ai</title>
    <filename>group__kyosu__airy__ai.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::airy_ai</name>
      <anchorfile>group__kyosu__airy__ai.html</anchorfile>
      <anchor>gaab00749aff483b13ebe3152ba0f2c902</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_airy_bi</name>
    <title>airy_bi</title>
    <filename>group__kyosu__airy__bi.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::airy_bi</name>
      <anchorfile>group__kyosu__airy__bi.html</anchorfile>
      <anchor>gacb8a1c4c75ad4e66550f3f35798b1156</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_align</name>
    <title>align</title>
    <filename>group__kyosu__align.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::align</name>
      <anchorfile>group__kyosu__align.html</anchorfile>
      <anchor>ga41d3d673c64b47447daf9ef805c862e1</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_am</name>
    <title>am</title>
    <filename>group__kyosu__am.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::am</name>
      <anchorfile>group__kyosu__am.html</anchorfile>
      <anchor>ga0f34d7d1341e3925b9cdec64c1c794fd</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_arg</name>
    <title>arg</title>
    <filename>group__kyosu__arg.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::arg</name>
      <anchorfile>group__kyosu__arg.html</anchorfile>
      <anchor>gab05878b38b425a1a8342164d674bd505</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_asec</name>
    <title>asec</title>
    <filename>group__kyosu__asec.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::asec</name>
      <anchorfile>group__kyosu__asec.html</anchorfile>
      <anchor>ga8ba7a5e591a81729abc051e6db997d20</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_asech</name>
    <title>asech</title>
    <filename>group__kyosu__asech.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::asech</name>
      <anchorfile>group__kyosu__asech.html</anchorfile>
      <anchor>gac33e053aaf268225d531f2af329b8d08</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_asin</name>
    <title>asin</title>
    <filename>group__kyosu__asin.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::asin</name>
      <anchorfile>group__kyosu__asin.html</anchorfile>
      <anchor>gaeaa5be6587b017856ef8b81d02c20d8b</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_asinh</name>
    <title>asinh</title>
    <filename>group__kyosu__asinh.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::asinh</name>
      <anchorfile>group__kyosu__asinh.html</anchorfile>
      <anchor>gafa620441cd8103cf577defbb4245ff2c</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_associator</name>
    <title>associator</title>
    <filename>group__kyosu__associator.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::associator</name>
      <anchorfile>group__kyosu__associator.html</anchorfile>
      <anchor>gaaec1fc39d2fd6926af4e5ac7d449e4a4</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_atan</name>
    <title>atan</title>
    <filename>group__kyosu__atan.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::atan</name>
      <anchorfile>group__kyosu__atan.html</anchorfile>
      <anchor>ga1e57ebacf6710b9ef63ed6898ef92017</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_atanh</name>
    <title>atanh</title>
    <filename>group__kyosu__atanh.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::atanh</name>
      <anchorfile>group__kyosu__atanh.html</anchorfile>
      <anchor>gae4897a312f2d83fa70cad7c76845f304</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_average</name>
    <title>average</title>
    <filename>group__kyosu__average.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::average</name>
      <anchorfile>group__kyosu__average.html</anchorfile>
      <anchor>ga576f74bcb4de00f17d464d90ed8f9dbf</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_bessel_h</name>
    <title>bessel_h</title>
    <filename>group__kyosu__bessel__h.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::bessel_h</name>
      <anchorfile>group__kyosu__bessel__h.html</anchorfile>
      <anchor>gae283b6dc39eff0d6c14dadb1f30060d0</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_bessel_i</name>
    <title>bessel_i</title>
    <filename>group__kyosu__bessel__i.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::bessel_i</name>
      <anchorfile>group__kyosu__bessel__i.html</anchorfile>
      <anchor>gaf65e00609c1e197d3b75a4ceb2b4e262</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_bessel_j</name>
    <title>bessel_j</title>
    <filename>group__kyosu__bessel__j.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::bessel_j</name>
      <anchorfile>group__kyosu__bessel__j.html</anchorfile>
      <anchor>ga8e21dc6be94f0cdf0a6ca9a6c4f18abd</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_bessel_k</name>
    <title>bessel_k</title>
    <filename>group__kyosu__bessel__k.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::bessel_k</name>
      <anchorfile>group__kyosu__bessel__k.html</anchorfile>
      <anchor>gaf651dcfc2de47ffd92dc5bfb00bdb2bf</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_bessel_y</name>
    <title>bessel_y</title>
    <filename>group__kyosu__bessel__y.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::bessel_y</name>
      <anchorfile>group__kyosu__bessel__y.html</anchorfile>
      <anchor>gacba2b6f6bc0888802833c374b6975187</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_beta</name>
    <title>beta</title>
    <filename>group__kyosu__beta.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::beta</name>
      <anchorfile>group__kyosu__beta.html</anchorfile>
      <anchor>ga5eac6b483910231efda084816509335c</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_cbrt</name>
    <title>cbrt</title>
    <filename>group__kyosu__cbrt.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::cbrt</name>
      <anchorfile>group__kyosu__cbrt.html</anchorfile>
      <anchor>ga41c1d416423edfcc1e6162ab67d0a103</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_ceil</name>
    <title>ceil</title>
    <filename>group__kyosu__ceil.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::ceil</name>
      <anchorfile>group__kyosu__ceil.html</anchorfile>
      <anchor>ga6d38edb9430df0ad8a7ee9d9e670a369</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_chi</name>
    <title>chi</title>
    <filename>group__kyosu__chi.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::chi</name>
      <anchorfile>group__kyosu__chi.html</anchorfile>
      <anchor>ga175b38fbd1d7f2558df7386e51504cb9</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_commutator</name>
    <title>commutator</title>
    <filename>group__kyosu__commutator.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::commutator</name>
      <anchorfile>group__kyosu__commutator.html</anchorfile>
      <anchor>ga2cc05681eb32e91dde590dd9468dbb22</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_conj</name>
    <title>conj</title>
    <filename>group__kyosu__conj.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::conj</name>
      <anchorfile>group__kyosu__conj.html</anchorfile>
      <anchor>ga200523d00c004ea4c44a62f24642f115</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_convert</name>
    <title>convert</title>
    <filename>group__kyosu__convert.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::convert</name>
      <anchorfile>group__kyosu__convert.html</anchorfile>
      <anchor>gad133fab28632aa4a2b374d2168efabce</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_cos</name>
    <title>cos</title>
    <filename>group__kyosu__cos.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::cos</name>
      <anchorfile>group__kyosu__cos.html</anchorfile>
      <anchor>ga6a0d72cc3507122a28059aa385c27807</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_cosh</name>
    <title>cosh</title>
    <filename>group__kyosu__cosh.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::cosh</name>
      <anchorfile>group__kyosu__cosh.html</anchorfile>
      <anchor>ga1b7bc2ed3237b9305e55b94d0c117612</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_cot</name>
    <title>cot</title>
    <filename>group__kyosu__cot.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::cot</name>
      <anchorfile>group__kyosu__cot.html</anchorfile>
      <anchor>gae8ff14d7d0fd8587e9cf6a15c3aed1b5</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_coth</name>
    <title>coth</title>
    <filename>group__kyosu__coth.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::coth</name>
      <anchorfile>group__kyosu__coth.html</anchorfile>
      <anchor>gaeb5516a89921d24ded2ac29ee745b813</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_csc</name>
    <title>csc</title>
    <filename>group__kyosu__csc.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::csc</name>
      <anchorfile>group__kyosu__csc.html</anchorfile>
      <anchor>ga3f5d7d94f42f75a3090920ada6385dcf</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_csch</name>
    <title>csch</title>
    <filename>group__kyosu__csch.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::csch</name>
      <anchorfile>group__kyosu__csch.html</anchorfile>
      <anchor>ga4acd226bd1cf1e86814587f3c0860995</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_dec</name>
    <title>dec</title>
    <filename>group__kyosu__dec.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::dec</name>
      <anchorfile>group__kyosu__dec.html</anchorfile>
      <anchor>ga4e4c2dd6cbbe223c55438fe21dfe1b61</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_deta</name>
    <title>deta</title>
    <filename>group__kyosu__deta.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::deta</name>
      <anchorfile>group__kyosu__deta.html</anchorfile>
      <anchor>ga9985ff6b0c6fe66b5f7cd011fc19186c</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_digamma</name>
    <title>digamma</title>
    <filename>group__kyosu__digamma.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::digamma</name>
      <anchorfile>group__kyosu__digamma.html</anchorfile>
      <anchor>ga750c12b5b3815288ae1393018d5cc844</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_dist</name>
    <title>dist</title>
    <filename>group__kyosu__dist.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::dist</name>
      <anchorfile>group__kyosu__dist.html</anchorfile>
      <anchor>ga18674e5d700b8d61a7224d92c0d17d01</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_div</name>
    <title>div</title>
    <filename>group__kyosu__div.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::div</name>
      <anchorfile>group__kyosu__div.html</anchorfile>
      <anchor>ga640e2ad638a87d78628c463b8c106968</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_dot</name>
    <title>dot</title>
    <filename>group__kyosu__dot.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::dot</name>
      <anchorfile>group__kyosu__dot.html</anchorfile>
      <anchor>ga45bd6cd0385d708950518b821ca1bfc3</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_ellint_fe</name>
    <title>ellint_fe</title>
    <filename>group__kyosu__ellint__fe.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::ellint_fe</name>
      <anchorfile>group__kyosu__ellint__fe.html</anchorfile>
      <anchor>gaa79225f3cee3d0a4fbde010e90042ee2</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_ellint_rc</name>
    <title>ellint_rc</title>
    <filename>group__kyosu__ellint__rc.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::ellint_rc</name>
      <anchorfile>group__kyosu__ellint__rc.html</anchorfile>
      <anchor>gab9fac1ad55cb2271a8e2cc40957faa70</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_ellint_rd</name>
    <title>ellint_rd</title>
    <filename>group__kyosu__ellint__rd.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::ellint_rd</name>
      <anchorfile>group__kyosu__ellint__rd.html</anchorfile>
      <anchor>ga0e2256778a9b878c834cfc0b39e6214f</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_ellint_rf</name>
    <title>ellint_rf</title>
    <filename>group__kyosu__ellint__rf.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::ellint_rf</name>
      <anchorfile>group__kyosu__ellint__rf.html</anchorfile>
      <anchor>ga11ddf18a3f92a50bcb6c0cbe73eb0ad5</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_ellint_rg</name>
    <title>ellint_rg</title>
    <filename>group__kyosu__ellint__rg.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::ellint_rg</name>
      <anchorfile>group__kyosu__ellint__rg.html</anchorfile>
      <anchor>ga8335384b098421cd26bbe03466405475</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_ellint_rj</name>
    <title>ellint_rj</title>
    <filename>group__kyosu__ellint__rj.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::ellint_rj</name>
      <anchorfile>group__kyosu__ellint__rj.html</anchorfile>
      <anchor>ga9913e9cf23491a80bbd109de14e97620</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_erf</name>
    <title>erf</title>
    <filename>group__kyosu__erf.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::erf</name>
      <anchorfile>group__kyosu__erf.html</anchorfile>
      <anchor>ga71f06b2370c6296715647b615e5f0bb8</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_erfcx</name>
    <title>erfcx</title>
    <filename>group__kyosu__erfcx.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::erfcx</name>
      <anchorfile>group__kyosu__erfcx.html</anchorfile>
      <anchor>ga95757e6335df98d458232907d22b7a65</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_erfi</name>
    <title>erfi</title>
    <filename>group__kyosu__erfi.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::erfi</name>
      <anchorfile>group__kyosu__erfi.html</anchorfile>
      <anchor>ga28c8aa959b564e378b252090b50d2b8d</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_eta</name>
    <title>eta</title>
    <filename>group__kyosu__eta.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::eta</name>
      <anchorfile>group__kyosu__eta.html</anchorfile>
      <anchor>ga770c6c6ce5c6529c4cbe2ba73dc73de4</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_exp</name>
    <title>exp</title>
    <filename>group__kyosu__exp.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::exp</name>
      <anchorfile>group__kyosu__exp.html</anchorfile>
      <anchor>ga830794a99df589e464957c59461dbb5a</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_exp10</name>
    <title>exp10</title>
    <filename>group__kyosu__exp10.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::exp10</name>
      <anchorfile>group__kyosu__exp10.html</anchorfile>
      <anchor>ga1d6e165c4371b911e38f7e2c1882efe9</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_exp2</name>
    <title>exp2</title>
    <filename>group__kyosu__exp2.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::exp2</name>
      <anchorfile>group__kyosu__exp2.html</anchorfile>
      <anchor>ga495ce192fc2e81905a15e47462dfbe06</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_exp_i</name>
    <title>exp_i</title>
    <filename>group__kyosu__exp__i.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::exp_i</name>
      <anchorfile>group__kyosu__exp__i.html</anchorfile>
      <anchor>ga2eb0deb23c262f07533189f9b4067586</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_exp_int</name>
    <title>exp_int</title>
    <filename>group__kyosu__exp__int.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::exp_int</name>
      <anchorfile>group__kyosu__exp__int.html</anchorfile>
      <anchor>ga66627abd6d69e91add5ce9b74ebbeafa</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_expm1</name>
    <title>expm1</title>
    <filename>group__kyosu__expm1.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::expm1</name>
      <anchorfile>group__kyosu__expm1.html</anchorfile>
      <anchor>ga1100cfcd1ad7c5c3b7acf1c74e633bbf</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_expmx2</name>
    <title>expmx2</title>
    <filename>group__kyosu__expmx2.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::expmx2</name>
      <anchorfile>group__kyosu__expmx2.html</anchorfile>
      <anchor>ga2ccf33f751edba6b803c023ba0f7f5f0</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_expx2</name>
    <title>expx2</title>
    <filename>group__kyosu__expx2.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::expx2</name>
      <anchorfile>group__kyosu__expx2.html</anchorfile>
      <anchor>gafe6b3a476c353d38643a73957e9d251c</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_faddeeva</name>
    <title>faddeeva</title>
    <filename>group__kyosu__faddeeva.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::faddeeva</name>
      <anchorfile>group__kyosu__faddeeva.html</anchorfile>
      <anchor>gad5c821e5cec999e9679bdffce24c5731</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_fam</name>
    <title>fam</title>
    <filename>group__kyosu__fam.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::fam</name>
      <anchorfile>group__kyosu__fam.html</anchorfile>
      <anchor>ga4e2d6b3b876da452835fcd6b1d3a11ce</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_floor</name>
    <title>floor</title>
    <filename>group__kyosu__floor.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::floor</name>
      <anchorfile>group__kyosu__floor.html</anchorfile>
      <anchor>gafdc5a742fb065da71138023a65aa374a</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_fma</name>
    <title>fma</title>
    <filename>group__kyosu__fma.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::fma</name>
      <anchorfile>group__kyosu__fma.html</anchorfile>
      <anchor>ga7f21d3841a1b9fad10e0c7e9d9694427</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_fms</name>
    <title>fms</title>
    <filename>group__kyosu__fms.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::fms</name>
      <anchorfile>group__kyosu__fms.html</anchorfile>
      <anchor>ga17f5c3cf343b017df8a4086f1f1eb339</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_fnma</name>
    <title>fnma</title>
    <filename>group__kyosu__fnma.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::fnma</name>
      <anchorfile>group__kyosu__fnma.html</anchorfile>
      <anchor>ga37ced4951c1c12e1a0ae64926a0d98df</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_fnms</name>
    <title>fnms</title>
    <filename>group__kyosu__fnms.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::fnms</name>
      <anchorfile>group__kyosu__fnms.html</anchorfile>
      <anchor>gad9f52d1f57373f778e995c838087371c</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_frac</name>
    <title>frac</title>
    <filename>group__kyosu__frac.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::frac</name>
      <anchorfile>group__kyosu__frac.html</anchorfile>
      <anchor>ga07158d1fd061b49f37026fa830381632</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_from_angle_axis</name>
    <title>from_angle_axis</title>
    <filename>group__kyosu__from__angle__axis.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::from_angle_axis</name>
      <anchorfile>group__kyosu__from__angle__axis.html</anchorfile>
      <anchor>gab8cb5c0fe95380eb8a9a34206b4171f4</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_from_cylindrical</name>
    <title>from_cylindrical</title>
    <filename>group__kyosu__from__cylindrical.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::from_cylindrical</name>
      <anchorfile>group__kyosu__from__cylindrical.html</anchorfile>
      <anchor>gaccdc63ec0890f3f0fec7c5a8ad3d4846</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_from_cylindrospherical</name>
    <title>from_cylindrospherical</title>
    <filename>group__kyosu__from__cylindrospherical.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::from_cylindrospherical</name>
      <anchorfile>group__kyosu__from__cylindrospherical.html</anchorfile>
      <anchor>ga5ca459588969bf98204fc4a4b0fa4814</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_from_euler</name>
    <title>from_euler</title>
    <filename>group__kyosu__from__euler.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::from_euler</name>
      <anchorfile>group__kyosu__from__euler.html</anchorfile>
      <anchor>ga4be48498194516a1743c29740b423421</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_from_multipolar</name>
    <title>from_multipolar</title>
    <filename>group__kyosu__from__multipolar.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::from_multipolar</name>
      <anchorfile>group__kyosu__from__multipolar.html</anchorfile>
      <anchor>gaad13b67a8cf09cc0131d72a374fa8b77</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_from_polar</name>
    <title>from_polar</title>
    <filename>group__kyosu__from__polar.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::from_polar</name>
      <anchorfile>group__kyosu__from__polar.html</anchorfile>
      <anchor>ga7a3ec649c93e9fcba6dfdceedaef725c</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_from_rotation_matrix</name>
    <title>from_rotation_matrix</title>
    <filename>group__kyosu__from__rotation__matrix.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::from_rotation_matrix</name>
      <anchorfile>group__kyosu__from__rotation__matrix.html</anchorfile>
      <anchor>ga516fa3e5a4dd2aa2639e865da4a71033</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_from_semipolar</name>
    <title>from_semipolar</title>
    <filename>group__kyosu__from__semipolar.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::from_semipolar</name>
      <anchorfile>group__kyosu__from__semipolar.html</anchorfile>
      <anchor>gaec6a93c1d7ba261126e99b5f16845b5a</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_from_spherical</name>
    <title>from_spherical</title>
    <filename>group__kyosu__from__spherical.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::from_spherical</name>
      <anchorfile>group__kyosu__from__spherical.html</anchorfile>
      <anchor>ga470b5d51c0c07ac00771f67e122ba5f0</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_fsm</name>
    <title>fsm</title>
    <filename>group__kyosu__fsm.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::fsm</name>
      <anchorfile>group__kyosu__fsm.html</anchorfile>
      <anchor>gabb13967e6b6a705703813f35f3a28ecc</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_gd</name>
    <title>gd</title>
    <filename>group__kyosu__gd.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::gd</name>
      <anchorfile>group__kyosu__gd.html</anchorfile>
      <anchor>gaedc165504fbf2330d3127e471373a81e</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_gegenbauer</name>
    <title>gegenbauer</title>
    <filename>group__kyosu__gegenbauer.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::gegenbauer</name>
      <anchorfile>group__kyosu__gegenbauer.html</anchorfile>
      <anchor>gaf7e6853598191ced29c40fd0ce2358c6</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_harmmean</name>
    <title>harmmean</title>
    <filename>group__kyosu__harmmean.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::harmmean</name>
      <anchorfile>group__kyosu__harmmean.html</anchorfile>
      <anchor>gab71a7ad9d447ced5e06f9999d569147d</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_horner</name>
    <title>horner</title>
    <filename>group__kyosu__horner.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::horner</name>
      <anchorfile>group__kyosu__horner.html</anchorfile>
      <anchor>ga22902dd5a944ad563a7d601d8c006558</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_hypergeometric</name>
    <title>hypergeometric</title>
    <filename>group__kyosu__hypergeometric.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::hypergeometric</name>
      <anchorfile>group__kyosu__hypergeometric.html</anchorfile>
      <anchor>gafdd23e4d837cba1aeb0fd033a229b231</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_hypot</name>
    <title>hypot</title>
    <filename>group__kyosu__hypot.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::hypot</name>
      <anchorfile>group__kyosu__hypot.html</anchorfile>
      <anchor>gae1b5af5821563bde389afc0790e91c35</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_if_else</name>
    <title>if_else</title>
    <filename>group__kyosu__if__else.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::if_else</name>
      <anchorfile>group__kyosu__if__else.html</anchorfile>
      <anchor>ga20b01a8fb2351dcb73cde1fcf554fbc4</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_inc</name>
    <title>inc</title>
    <filename>group__kyosu__inc.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::inc</name>
      <anchorfile>group__kyosu__inc.html</anchorfile>
      <anchor>ga13e04208e0fe2e0b77c2c852ca8fc59c</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_inject</name>
    <title>inject</title>
    <filename>group__kyosu__inject.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::inject</name>
      <anchorfile>group__kyosu__inject.html</anchorfile>
      <anchor>gab1019098e9cbbbb1fa3f7940ac687472</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_is_cinf</name>
    <title>is_cinf</title>
    <filename>group__kyosu__is__cinf.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::is_cinf</name>
      <anchorfile>group__kyosu__is__cinf.html</anchorfile>
      <anchor>ga4070b73cd7fdaf706daa29689314a17e</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_is_denormal</name>
    <title>is_denormal</title>
    <filename>group__kyosu__is__denormal.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::is_denormal</name>
      <anchorfile>group__kyosu__is__denormal.html</anchorfile>
      <anchor>gac5775b1aee6298d784ec591b24b52537</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_is_equal</name>
    <title>is_equal</title>
    <filename>group__kyosu__is__equal.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::is_equal</name>
      <anchorfile>group__kyosu__is__equal.html</anchorfile>
      <anchor>ga3a1d201948b699da474ea92b80a493ae</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_is_eqz</name>
    <title>is_eqz</title>
    <filename>group__kyosu__is__eqz.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::is_eqz</name>
      <anchorfile>group__kyosu__is__eqz.html</anchorfile>
      <anchor>ga38d472c4b5ef115c4fb55bbef1ce23c4</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_is_finite</name>
    <title>is_finite</title>
    <filename>group__kyosu__is__finite.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::is_finite</name>
      <anchorfile>group__kyosu__is__finite.html</anchorfile>
      <anchor>ga0226e7e9cd09f716b66d7db1bad384f6</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_is_flint</name>
    <title>is_flint</title>
    <filename>group__kyosu__is__flint.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::is_flint</name>
      <anchorfile>group__kyosu__is__flint.html</anchorfile>
      <anchor>gacc8b52ffe015c46479df494bb04afda5</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_is_fnan</name>
    <title>is_fnan</title>
    <filename>group__kyosu__is__fnan.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::is_fnan</name>
      <anchorfile>group__kyosu__is__fnan.html</anchorfile>
      <anchor>ga739985e533c5e5ddcd464a4384650c11</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_is_imag</name>
    <title>is_imag</title>
    <filename>group__kyosu__is__imag.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::is_imag</name>
      <anchorfile>group__kyosu__is__imag.html</anchorfile>
      <anchor>ga427f3f0d2becce0e1ea145b6c5cac981</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_is_infinite</name>
    <title>is_infinite</title>
    <filename>group__kyosu__is__infinite.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::is_infinite</name>
      <anchorfile>group__kyosu__is__infinite.html</anchorfile>
      <anchor>ga7adf5f674ebc92caafbf43cfb66f41a9</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_is_nan</name>
    <title>is_nan</title>
    <filename>group__kyosu__is__nan.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::is_nan</name>
      <anchorfile>group__kyosu__is__nan.html</anchorfile>
      <anchor>gaaa59386fc554eba55db0c3ff577f4742</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_is_nez</name>
    <title>is_nez</title>
    <filename>group__kyosu__is__nez.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::is_nez</name>
      <anchorfile>group__kyosu__is__nez.html</anchorfile>
      <anchor>ga25a46cb4f42d7a2162be969aabe0ed99</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_is_not_cinf</name>
    <title>is_not_cinf</title>
    <filename>group__kyosu__is__not__cinf.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::is_not_cinf</name>
      <anchorfile>group__kyosu__is__not__cinf.html</anchorfile>
      <anchor>gaac2d6edcaff1bdb45e9b904f689ad618</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_is_not_denormal</name>
    <title>is_not_denormal</title>
    <filename>group__kyosu__is__not__denormal.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::is_not_denormal</name>
      <anchorfile>group__kyosu__is__not__denormal.html</anchorfile>
      <anchor>ga26e8fde09db8c5d0611dc57a1732efbd</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_is_not_equal</name>
    <title>is_not_equal</title>
    <filename>group__kyosu__is__not__equal.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::is_not_equal</name>
      <anchorfile>group__kyosu__is__not__equal.html</anchorfile>
      <anchor>ga2bcfdb808ebcd5ba2d1ac7804c6453b4</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_is_not_finite</name>
    <title>is_not_finite</title>
    <filename>group__kyosu__is__not__finite.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::is_not_finite</name>
      <anchorfile>group__kyosu__is__not__finite.html</anchorfile>
      <anchor>gaefa92bff15329568dcdef0daf994b65b</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_is_not_flint</name>
    <title>is_not_flint</title>
    <filename>group__kyosu__is__not__flint.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::is_not_flint</name>
      <anchorfile>group__kyosu__is__not__flint.html</anchorfile>
      <anchor>gae9a71a557a01c96db97777de3b52b274</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_is_not_fnan</name>
    <title>is_not_fnan</title>
    <filename>group__kyosu__is__not__fnan.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::is_not_fnan</name>
      <anchorfile>group__kyosu__is__not__fnan.html</anchorfile>
      <anchor>gad34a19642ca9ea4d6e8862b6e34aae18</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_is_not_infinite</name>
    <title>is_not_infinite</title>
    <filename>group__kyosu__is__not__infinite.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::is_not_infinite</name>
      <anchorfile>group__kyosu__is__not__infinite.html</anchorfile>
      <anchor>gab170bbe364f69b8283fd7e5017a3eae0</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_is_not_nan</name>
    <title>is_not_nan</title>
    <filename>group__kyosu__is__not__nan.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::is_not_nan</name>
      <anchorfile>group__kyosu__is__not__nan.html</anchorfile>
      <anchor>ga4809ccf18c10ad7f9c627d69aff2c6e0</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_is_not_real</name>
    <title>is_not_real</title>
    <filename>group__kyosu__is__not__real.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::is_not_real</name>
      <anchorfile>group__kyosu__is__not__real.html</anchorfile>
      <anchor>ga1d803b2bb7d2339327fae8b76e797578</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_is_pure</name>
    <title>is_pure</title>
    <filename>group__kyosu__is__pure.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::is_pure</name>
      <anchorfile>group__kyosu__is__pure.html</anchorfile>
      <anchor>ga675994be1c4e96daa388f8421f6bc446</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_is_real</name>
    <title>is_real</title>
    <filename>group__kyosu__is__real.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::is_real</name>
      <anchorfile>group__kyosu__is__real.html</anchorfile>
      <anchor>gaecc11cb78ef0392e1596cb6fb1922565</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_is_unitary</name>
    <title>is_unitary</title>
    <filename>group__kyosu__is__unitary.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::is_unitary</name>
      <anchorfile>group__kyosu__is__unitary.html</anchorfile>
      <anchor>gadd113ce152e8116c522760c5c23be952</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_jacobi_elliptic</name>
    <title>jacobi_elliptic</title>
    <filename>group__kyosu__jacobi__elliptic.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::jacobi_elliptic</name>
      <anchorfile>group__kyosu__jacobi__elliptic.html</anchorfile>
      <anchor>gacc1616e23124386a8095125c537ce4dd</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_kolmmean</name>
    <title>kolmmean</title>
    <filename>group__kyosu__kolmmean.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::kolmmean</name>
      <anchorfile>group__kyosu__kolmmean.html</anchorfile>
      <anchor>ga2ef5b86cdf6a5c96d7aa130e960f7224</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_kronecker</name>
    <title>kronecker</title>
    <filename>group__kyosu__kronecker.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::kronecker</name>
      <anchorfile>group__kyosu__kronecker.html</anchorfile>
      <anchor>ga5a2b1df3a169de99254e75aa332bb21b</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_kummer</name>
    <title>kummer</title>
    <filename>group__kyosu__kummer.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::kummer</name>
      <anchorfile>group__kyosu__kummer.html</anchorfile>
      <anchor>gae37f5af3575e159307a7a06369551ab5</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_lambda</name>
    <title>lambda</title>
    <filename>group__kyosu__lambda.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::lambda</name>
      <anchorfile>group__kyosu__lambda.html</anchorfile>
      <anchor>ga9aa202fe321ea763bc37a436875e5a3f</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_lbeta</name>
    <title>lbeta</title>
    <filename>group__kyosu__lbeta.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::lbeta</name>
      <anchorfile>group__kyosu__lbeta.html</anchorfile>
      <anchor>gadb79c34a21e61d449b947cfad7603641</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_ldiv</name>
    <title>ldiv</title>
    <filename>group__kyosu__ldiv.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::ldiv</name>
      <anchorfile>group__kyosu__ldiv.html</anchorfile>
      <anchor>ga613b33d441ed8fff9463faca2726b24b</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_legendre</name>
    <title>legendre</title>
    <filename>group__kyosu__legendre.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::legendre</name>
      <anchorfile>group__kyosu__legendre.html</anchorfile>
      <anchor>ga46c000fa0f2f6b9858a2f754a77604d2</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_lerp</name>
    <title>lerp</title>
    <filename>group__kyosu__lerp.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::lerp</name>
      <anchorfile>group__kyosu__lerp.html</anchorfile>
      <anchor>gaa0a3fd85b9596a39049008a9c35f3dad</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_linfnorm</name>
    <title>linfnorm</title>
    <filename>group__kyosu__linfnorm.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::linfnorm</name>
      <anchorfile>group__kyosu__linfnorm.html</anchorfile>
      <anchor>ga284bc35bf16f341218e444a4f02c7c4b</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_log</name>
    <title>log</title>
    <filename>group__kyosu__log.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::log</name>
      <anchorfile>group__kyosu__log.html</anchorfile>
      <anchor>ga8fc79cddaf2800cdfe9092121697bc84</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_log10</name>
    <title>log10</title>
    <filename>group__kyosu__log10.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::log10</name>
      <anchorfile>group__kyosu__log10.html</anchorfile>
      <anchor>ga4812e41f7eef83ef4b0da153ae95b834</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_log1p</name>
    <title>log1p</title>
    <filename>group__kyosu__log1p.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::log1p</name>
      <anchorfile>group__kyosu__log1p.html</anchorfile>
      <anchor>gab1384bffce44c8eab2e9cd5891675ac6</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_log2</name>
    <title>log2</title>
    <filename>group__kyosu__log2.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::log2</name>
      <anchorfile>group__kyosu__log2.html</anchorfile>
      <anchor>gafc6141365d710ce5463b1c7faa5d7df6</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_log_abs</name>
    <title>log_abs</title>
    <filename>group__kyosu__log__abs.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::log_abs</name>
      <anchorfile>group__kyosu__log__abs.html</anchorfile>
      <anchor>gafdee5d7e78bac7fe360900950dc5e2c9</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_log_abs_gamma</name>
    <title>log_abs_gamma</title>
    <filename>group__kyosu__log__abs__gamma.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::log_abs_gamma</name>
      <anchorfile>group__kyosu__log__abs__gamma.html</anchorfile>
      <anchor>ga5e8676b1811c99274a5137dff58db73e</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_log_gamma</name>
    <title>log_gamma</title>
    <filename>group__kyosu__log__gamma.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::log_gamma</name>
      <anchorfile>group__kyosu__log__gamma.html</anchorfile>
      <anchor>ga2fda91ac37e50e42d850824a6227b0b0</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_lpnorm</name>
    <title>lpnorm</title>
    <filename>group__kyosu__lpnorm.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::lpnorm</name>
      <anchorfile>group__kyosu__lpnorm.html</anchorfile>
      <anchor>ga8161b87b9f959626e6a7c6615ec2a016</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_lrising_factorial</name>
    <title>lrising_factorial</title>
    <filename>group__kyosu__lrising__factorial.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::lrising_factorial</name>
      <anchorfile>group__kyosu__lrising__factorial.html</anchorfile>
      <anchor>gaf501837813692d3a6bc7945deed56e91</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_manhattan</name>
    <title>manhattan</title>
    <filename>group__kyosu__manhattan.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::manhattan</name>
      <anchorfile>group__kyosu__manhattan.html</anchorfile>
      <anchor>ga059c5042ce2cf779060b66c2bef21369</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_maxabs</name>
    <title>maxabs</title>
    <filename>group__kyosu__maxabs.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::maxabs</name>
      <anchorfile>group__kyosu__maxabs.html</anchorfile>
      <anchor>ga048ec56a090bd3a7ff49a08aa1cc78c9</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_maxmag</name>
    <title>maxmag</title>
    <filename>group__kyosu__maxmag.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::maxmag</name>
      <anchorfile>group__kyosu__maxmag.html</anchorfile>
      <anchor>gaa572864efc406669a897dce935ed614f</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_minabs</name>
    <title>minabs</title>
    <filename>group__kyosu__minabs.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::minabs</name>
      <anchorfile>group__kyosu__minabs.html</anchorfile>
      <anchor>gaef94c443befb66027059c9efe222b930</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_minmag</name>
    <title>minmag</title>
    <filename>group__kyosu__minmag.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::minmag</name>
      <anchorfile>group__kyosu__minmag.html</anchorfile>
      <anchor>ga7f6d3054ed71a4dbf067b0c95fb0e926</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_minus</name>
    <title>minus</title>
    <filename>group__kyosu__minus.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::minus</name>
      <anchorfile>group__kyosu__minus.html</anchorfile>
      <anchor>ga866303b4a7433e5320efc6b961a04238</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_mul</name>
    <title>mul</title>
    <filename>group__kyosu__mul.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::mul</name>
      <anchorfile>group__kyosu__mul.html</anchorfile>
      <anchor>gaeddec11aea969142b392ddeb31d0acd2</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_muli</name>
    <title>muli</title>
    <filename>group__kyosu__muli.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::muli</name>
      <anchorfile>group__kyosu__muli.html</anchorfile>
      <anchor>ga7cdada51fed09f28cc5b124218c3cea1</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_mulmi</name>
    <title>mulmi</title>
    <filename>group__kyosu__mulmi.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::mulmi</name>
      <anchorfile>group__kyosu__mulmi.html</anchorfile>
      <anchor>gafa5c4f96de55d7a79d7370bbc94f7ae4</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_nearest</name>
    <title>nearest</title>
    <filename>group__kyosu__nearest.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::nearest</name>
      <anchorfile>group__kyosu__nearest.html</anchorfile>
      <anchor>ga9afe946bf408a3b1a51a7638259e8d52</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_negmaxabs</name>
    <title>negmaxabs</title>
    <filename>group__kyosu__negmaxabs.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::negmaxabs</name>
      <anchorfile>group__kyosu__negmaxabs.html</anchorfile>
      <anchor>ga3599357eac4b776914143162ca9a4113</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_negminabs</name>
    <title>negminabs</title>
    <filename>group__kyosu__negminabs.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::negminabs</name>
      <anchorfile>group__kyosu__negminabs.html</anchorfile>
      <anchor>ga0c40f941f17d43ec172bd5237b5b3050</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_nthroot</name>
    <title>nthroot</title>
    <filename>group__kyosu__nthroot.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::nthroot</name>
      <anchorfile>group__kyosu__nthroot.html</anchorfile>
      <anchor>ga471d1797028b8620781771560141f643</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_omega</name>
    <title>omega</title>
    <filename>group__kyosu__omega.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::omega</name>
      <anchorfile>group__kyosu__omega.html</anchorfile>
      <anchor>ga42eda66321c7e6f914da57632d2c7171</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_oneminus</name>
    <title>oneminus</title>
    <filename>group__kyosu__oneminus.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::oneminus</name>
      <anchorfile>group__kyosu__oneminus.html</anchorfile>
      <anchor>ga3eb1e03fa104020e08af0522f8466a49</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_real</name>
    <title>real</title>
    <filename>group__kyosu__real.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::real</name>
      <anchorfile>group__kyosu__real.html</anchorfile>
      <anchor>gae03accbd73aa297f793fd07a1dba6f4b</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_ipart</name>
    <title>ipart</title>
    <filename>group__kyosu__ipart.html</filename>
    <subgroup>kyosu_imag</subgroup>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::ipart</name>
      <anchorfile>group__kyosu__ipart.html</anchorfile>
      <anchor>gaa1ff59b54940199b62d4cdc437ed9c57</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_imag</name>
    <title>imag</title>
    <filename>group__kyosu__imag.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::imag</name>
      <anchorfile>group__kyosu__imag.html</anchorfile>
      <anchor>ga52fbad7f4ccac3d03bc07a0303ac8972</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_jpart</name>
    <title>jpart</title>
    <filename>group__kyosu__jpart.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::jpart</name>
      <anchorfile>group__kyosu__jpart.html</anchorfile>
      <anchor>ga3a56f4e9287090aeb574add40c3b9ffa</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_kpart</name>
    <title>kpart</title>
    <filename>group__kyosu__kpart.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::kpart</name>
      <anchorfile>group__kyosu__kpart.html</anchorfile>
      <anchor>ga3730be30b4be29ed07052500321f2cea</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_lpart</name>
    <title>lpart</title>
    <filename>group__kyosu__lpart.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::lpart</name>
      <anchorfile>group__kyosu__lpart.html</anchorfile>
      <anchor>ga17db4e50e0b192f703f4bebc403c96f2</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_ilpart</name>
    <title>ilpart</title>
    <filename>group__kyosu__ilpart.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::ilpart</name>
      <anchorfile>group__kyosu__ilpart.html</anchorfile>
      <anchor>ga014a994f31e5ac7c6e785f85dc731b71</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::lipart</name>
      <anchorfile>group__kyosu__ilpart.html</anchorfile>
      <anchor>gac54aedbdf6d0f16e75d1676cef31e0f1</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_jlpart</name>
    <title>jlpart</title>
    <filename>group__kyosu__jlpart.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::jlpart</name>
      <anchorfile>group__kyosu__jlpart.html</anchorfile>
      <anchor>ga09c7873663a215f2db0e452931181f5a</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::ljpart</name>
      <anchorfile>group__kyosu__jlpart.html</anchorfile>
      <anchor>gafee29f424a03576213812017f0248c63</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_klpart</name>
    <title>klpart</title>
    <filename>group__kyosu__klpart.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::klpart</name>
      <anchorfile>group__kyosu__klpart.html</anchorfile>
      <anchor>gad3ba652b0edc79d3f8d5782b63aa99ef</anchor>
      <arglist></arglist>
    </member>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::lkpart</name>
      <anchorfile>group__kyosu__klpart.html</anchorfile>
      <anchor>ga8ecdd4bd29e3d6db8ddf9fe6d2eb6f63</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_pow</name>
    <title>pow</title>
    <filename>group__kyosu__pow.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::pow</name>
      <anchorfile>group__kyosu__pow.html</anchorfile>
      <anchor>ga97d3defb194c1305f7c300b894db74cf</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_pow1p</name>
    <title>pow1p</title>
    <filename>group__kyosu__pow1p.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::pow1p</name>
      <anchorfile>group__kyosu__pow1p.html</anchorfile>
      <anchor>gac98efadbc741693aaa2c357a0e3dbfc3</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_pow_abs</name>
    <title>pow_abs</title>
    <filename>group__kyosu__pow__abs.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::pow_abs</name>
      <anchorfile>group__kyosu__pow__abs.html</anchorfile>
      <anchor>gaf87572d94b095251a683e18a085cc73d</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_powm1</name>
    <title>powm1</title>
    <filename>group__kyosu__powm1.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::powm1</name>
      <anchorfile>group__kyosu__powm1.html</anchorfile>
      <anchor>ga759ec43c97d3e73d64a52c82a83668e8</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_proj</name>
    <title>proj</title>
    <filename>group__kyosu__proj.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::proj</name>
      <anchorfile>group__kyosu__proj.html</anchorfile>
      <anchor>gab57572932f646557e7abb1913779b1e9</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_pure</name>
    <title>pure</title>
    <filename>group__kyosu__pure.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::pure</name>
      <anchorfile>group__kyosu__pure.html</anchorfile>
      <anchor>ga37bba2f84782689e47a7a96e91942d1d</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_radinpi</name>
    <title>radinpi</title>
    <filename>group__kyosu__radinpi.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::radinpi</name>
      <anchorfile>group__kyosu__radinpi.html</anchorfile>
      <anchor>ga83cbbb10fa6c80d2af00a0c116817716</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_rec</name>
    <title>rec</title>
    <filename>group__kyosu__rec.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::rec</name>
      <anchorfile>group__kyosu__rec.html</anchorfile>
      <anchor>ga7b1d6a9049864b2c2377eb2e1b447b25</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_reldist</name>
    <title>reldist</title>
    <filename>group__kyosu__reldist.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::reldist</name>
      <anchorfile>group__kyosu__reldist.html</anchorfile>
      <anchor>gafa94d09cf6d08ebaad5f5a3b3bf5064b</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_reverse_horner</name>
    <title>reverse_horner</title>
    <filename>group__kyosu__reverse__horner.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::reverse_horner</name>
      <anchorfile>group__kyosu__reverse__horner.html</anchorfile>
      <anchor>gad74f71aea8468f975967b3aa33855bc0</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_rising_factorial</name>
    <title>rising_factorial</title>
    <filename>group__kyosu__rising__factorial.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::rising_factorial</name>
      <anchorfile>group__kyosu__rising__factorial.html</anchorfile>
      <anchor>ga76b0be252b098e0980efbc9a9ca32fda</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_rot_angle</name>
    <title>rot_angle</title>
    <filename>group__kyosu__rot__angle.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::rot_angle</name>
      <anchorfile>group__kyosu__rot__angle.html</anchorfile>
      <anchor>ga0cbe54cc424b20b395f70794b67a9738</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_rot_axis</name>
    <title>rot_axis</title>
    <filename>group__kyosu__rot__axis.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::rot_axis</name>
      <anchorfile>group__kyosu__rot__axis.html</anchorfile>
      <anchor>ga15c4fe51dcbdc2a691ce079280ed6104</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_rotate_vec</name>
    <title>rotate_vec</title>
    <filename>group__kyosu__rotate__vec.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::rotate_vec</name>
      <anchorfile>group__kyosu__rotate__vec.html</anchorfile>
      <anchor>gaf8108d28c6cb860e02c13e82070f7386</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_rsqrt</name>
    <title>rsqrt</title>
    <filename>group__kyosu__rsqrt.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::rsqrt</name>
      <anchorfile>group__kyosu__rsqrt.html</anchorfile>
      <anchor>ga1e335d6f96acc111206d087c884b2136</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_sec</name>
    <title>sec</title>
    <filename>group__kyosu__sec.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::sec</name>
      <anchorfile>group__kyosu__sec.html</anchorfile>
      <anchor>ga644815c4f99336a20bd215ed3dd9b928</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_sech</name>
    <title>sech</title>
    <filename>group__kyosu__sech.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::sech</name>
      <anchorfile>group__kyosu__sech.html</anchorfile>
      <anchor>ga4cf49f593da8ff883b29631b06ff2e03</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_sign</name>
    <title>sign</title>
    <filename>group__kyosu__sign.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::sign</name>
      <anchorfile>group__kyosu__sign.html</anchorfile>
      <anchor>gaf5f0b88d8235b67ff675e3f78cefff00</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_signnz</name>
    <title>signnz</title>
    <filename>group__kyosu__signnz.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::signnz</name>
      <anchorfile>group__kyosu__signnz.html</anchorfile>
      <anchor>gacc16835b2ad20de53a458cadce7a3675</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_sin</name>
    <title>sin</title>
    <filename>group__kyosu__sin.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::sin</name>
      <anchorfile>group__kyosu__sin.html</anchorfile>
      <anchor>gae6f10735fe05df483422831ce585b328</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_sinc</name>
    <title>sinc</title>
    <filename>group__kyosu__sinc.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::sinc</name>
      <anchorfile>group__kyosu__sinc.html</anchorfile>
      <anchor>gab56da3e328b729ec03a7254f9380eb04</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_sincos</name>
    <title>sincos</title>
    <filename>group__kyosu__sincos.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::sincos</name>
      <anchorfile>group__kyosu__sincos.html</anchorfile>
      <anchor>ga8b1f2ee5853549ac3026e7f48552acf2</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_sinh</name>
    <title>sinh</title>
    <filename>group__kyosu__sinh.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::sinh</name>
      <anchorfile>group__kyosu__sinh.html</anchorfile>
      <anchor>ga4fe8dd2029a92fbf4dae86a0798ea96f</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_sinhc</name>
    <title>sinhc</title>
    <filename>group__kyosu__sinhc.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::sinhc</name>
      <anchorfile>group__kyosu__sinhc.html</anchorfile>
      <anchor>ga3d8a4708bd0fa3357873c3daa02215e2</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_sinhcosh</name>
    <title>sinhcosh</title>
    <filename>group__kyosu__sinhcosh.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::sinhcosh</name>
      <anchorfile>group__kyosu__sinhcosh.html</anchorfile>
      <anchor>ga25713e195ec1bf3f78d548c33fca47c6</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_slerp</name>
    <title>slerp</title>
    <filename>group__kyosu__slerp.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::slerp</name>
      <anchorfile>group__kyosu__slerp.html</anchorfile>
      <anchor>ga608119fb6e77425485d9d31d4e991934</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_sqr</name>
    <title>sqr</title>
    <filename>group__kyosu__sqr.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::sqr</name>
      <anchorfile>group__kyosu__sqr.html</anchorfile>
      <anchor>ga242caf2fffb272757c2d34aad4765d46</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_sqr_abs</name>
    <title>sqr_abs</title>
    <filename>group__kyosu__sqr__abs.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::sqr_abs</name>
      <anchorfile>group__kyosu__sqr__abs.html</anchorfile>
      <anchor>gac0936ed43c024c7e732c341b16c3464e</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_sqrt</name>
    <title>sqrt</title>
    <filename>group__kyosu__sqrt.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::sqrt</name>
      <anchorfile>group__kyosu__sqrt.html</anchorfile>
      <anchor>gad49c5502cf9017f4d0bef533bb8f515c</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_sub</name>
    <title>sub</title>
    <filename>group__kyosu__sub.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::sub</name>
      <anchorfile>group__kyosu__sub.html</anchorfile>
      <anchor>ga839f3004e8d33e4957ed6dc908d16442</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_tan</name>
    <title>tan</title>
    <filename>group__kyosu__tan.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::tan</name>
      <anchorfile>group__kyosu__tan.html</anchorfile>
      <anchor>ga523a1c6bc060564f4fa1e9b8378de754</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_tanh</name>
    <title>tanh</title>
    <filename>group__kyosu__tanh.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::tanh</name>
      <anchorfile>group__kyosu__tanh.html</anchorfile>
      <anchor>gac3f0edb261a1f5d972ba81181743b078</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_tchebytchev</name>
    <title>tchebytchev</title>
    <filename>group__kyosu__tchebytchev.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::tchebytchev</name>
      <anchorfile>group__kyosu__tchebytchev.html</anchorfile>
      <anchor>gafd4501f56644e860cbac2ae4bfafb730</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_tgamma</name>
    <title>tgamma</title>
    <filename>group__kyosu__tgamma.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::tgamma</name>
      <anchorfile>group__kyosu__tgamma.html</anchorfile>
      <anchor>gaf68732a17af4fd20205617ee90a35401</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_tgamma_inv</name>
    <title>tgamma_inv</title>
    <filename>group__kyosu__tgamma__inv.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::tgamma_inv</name>
      <anchorfile>group__kyosu__tgamma__inv.html</anchorfile>
      <anchor>ga190f819ff913be3403b3104fe9e95c27</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_to_angle_axis</name>
    <title>to_angle_axis</title>
    <filename>group__kyosu__to__angle__axis.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::to_angle_axis</name>
      <anchorfile>group__kyosu__to__angle__axis.html</anchorfile>
      <anchor>gad0853f4e624d05fc41fc39b619c59ab5</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_to_complex</name>
    <title>to_complex</title>
    <filename>group__kyosu__to__complex.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::complex</name>
      <anchorfile>group__kyosu__to__complex.html</anchorfile>
      <anchor>ga539fc9d0401c174a2ebeaa2a65d7e4fe</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_to_cylindrical</name>
    <title>to_cylindrical</title>
    <filename>group__kyosu__to__cylindrical.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::to_cylindrical</name>
      <anchorfile>group__kyosu__to__cylindrical.html</anchorfile>
      <anchor>gac591073bd2c74435c0c896a1d0a43e15</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_to_cylindrospherical</name>
    <title>to_cylindrospherical</title>
    <filename>group__kyosu__to__cylindrospherical.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::to_cylindrospherical</name>
      <anchorfile>group__kyosu__to__cylindrospherical.html</anchorfile>
      <anchor>ga4abd5ab1f0d8faa1648e61110d163f97</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_to_euler</name>
    <title>to_euler</title>
    <filename>group__kyosu__to__euler.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::to_euler</name>
      <anchorfile>group__kyosu__to__euler.html</anchorfile>
      <anchor>gac3bf5cd85facb2e5c81467800449f250</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_to_multipolar</name>
    <title>to_multipolar</title>
    <filename>group__kyosu__to__multipolar.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::to_multipolar</name>
      <anchorfile>group__kyosu__to__multipolar.html</anchorfile>
      <anchor>gab83ba2bd10aadd393728c8ad886911db</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_to_polar</name>
    <title>to_polar</title>
    <filename>group__kyosu__to__polar.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::to_polar</name>
      <anchorfile>group__kyosu__to__polar.html</anchorfile>
      <anchor>ga0ce74d80eea4d61e7928b3d261f1267d</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_to_quaternion</name>
    <title>to_quaternion</title>
    <filename>group__kyosu__to__quaternion.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::quaternion</name>
      <anchorfile>group__kyosu__to__quaternion.html</anchorfile>
      <anchor>gabd8ce9f7b3d175563492104622121c65</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_to_rotation_matrix</name>
    <title>to_rotation_matrix</title>
    <filename>group__kyosu__to__rotation__matrix.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::to_rotation_matrix</name>
      <anchorfile>group__kyosu__to__rotation__matrix.html</anchorfile>
      <anchor>ga79009720094cea9ed144d821b77592be</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_to_semipolar</name>
    <title>to_semipolar</title>
    <filename>group__kyosu__to__semipolar.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::to_semipolar</name>
      <anchorfile>group__kyosu__to__semipolar.html</anchorfile>
      <anchor>ga61fd9287f369fcdc69f3434d097b1188</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_to_spherical</name>
    <title>to_spherical</title>
    <filename>group__kyosu__to__spherical.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::to_spherical</name>
      <anchorfile>group__kyosu__to__spherical.html</anchorfile>
      <anchor>ga942f649373d6f11b4f40a72c870d02e8</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_tricomi</name>
    <title>tricomi</title>
    <filename>group__kyosu__tricomi.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::tricomi</name>
      <anchorfile>group__kyosu__tricomi.html</anchorfile>
      <anchor>ga665e31e32af777b964ee7f2c1acb34ac</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_trunc</name>
    <title>trunc</title>
    <filename>group__kyosu__trunc.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::trunc</name>
      <anchorfile>group__kyosu__trunc.html</anchorfile>
      <anchor>ga8dd901424feb614a6d84cacbb4d45146</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_xi</name>
    <title>xi</title>
    <filename>group__kyosu__xi.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::xi</name>
      <anchorfile>group__kyosu__xi.html</anchorfile>
      <anchor>ga8898820ab8b59fb43b9770ff93467102</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_zeta</name>
    <title>zeta</title>
    <filename>group__kyosu__zeta.html</filename>
    <member kind="variable">
      <type>constexpr auto</type>
      <name>kyosu::zeta</name>
      <anchorfile>group__kyosu__zeta.html</anchorfile>
      <anchor>ga91ed7eb3db6f0f2bebebc6a06ecf7ce4</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_complex_t</name>
    <title>complex_t</title>
    <filename>group__kyosu__complex__t.html</filename>
    <member kind="typedef">
      <type>as_cayley_dickson_n_t&lt; 2, T &gt;</type>
      <name>kyosu::complex_t</name>
      <anchorfile>group__kyosu__complex__t.html</anchorfile>
      <anchor>gaaf28d9e820c913900721fd76f1294ba0</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_octonion_t</name>
    <title>octonion_t</title>
    <filename>group__kyosu__octonion__t.html</filename>
    <member kind="typedef">
      <type>as_cayley_dickson_n_t&lt; 8, T &gt;</type>
      <name>kyosu::octonion_t</name>
      <anchorfile>group__kyosu__octonion__t.html</anchorfile>
      <anchor>ga32a99f9b0d87ec2fc2060f0ef906f63c</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_quaternion_t</name>
    <title>quaternion_t</title>
    <filename>group__kyosu__quaternion__t.html</filename>
    <member kind="typedef">
      <type>as_cayley_dickson_n_t&lt; 4, T &gt;</type>
      <name>kyosu::quaternion_t</name>
      <anchorfile>group__kyosu__quaternion__t.html</anchorfile>
      <anchor>gac5346b943b4a79d5ee50b67c34c2f0ec</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_dimension_v</name>
    <title>dimension_v</title>
    <filename>group__kyosu__dimension__v.html</filename>
    <member kind="variable">
      <type>constexpr unsigned int</type>
      <name>kyosu::dimension_v</name>
      <anchorfile>group__kyosu__dimension__v.html</anchorfile>
      <anchor>ga637a90c0a80484ac1ac41e0cd0eab0bb</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_as_real_type_t</name>
    <title>as_real_type_t</title>
    <filename>group__kyosu__as__real__type__t.html</filename>
    <member kind="typedef">
      <type>typename as_real_type&lt; T &gt;::type</type>
      <name>kyosu::as_real_type_t</name>
      <anchorfile>group__kyosu__as__real__type__t.html</anchorfile>
      <anchor>ga8fa92706207ae1c5154fe1bebbb6f1b7</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_as_cayley_dickson_n_t</name>
    <title>as_cayley_dickson_n_t</title>
    <filename>group__kyosu__as__cayley__dickson__n__t.html</filename>
    <member kind="typedef">
      <type>typename as_cayley_dickson_n&lt; Dim, Ts... &gt;::type</type>
      <name>kyosu::as_cayley_dickson_n_t</name>
      <anchorfile>group__kyosu__as__cayley__dickson__n__t.html</anchorfile>
      <anchor>gaf7c4903a116759d01743171c0a35228e</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_as_cayley_dickson_t</name>
    <title>as_cayley_dickson_t</title>
    <filename>group__kyosu__as__cayley__dickson__t.html</filename>
    <member kind="typedef">
      <type>typename as_cayley_dickson&lt; Ts... &gt;::type</type>
      <name>kyosu::as_cayley_dickson_t</name>
      <anchorfile>group__kyosu__as__cayley__dickson__t.html</anchorfile>
      <anchor>ga6f301126b2c1c5b95881eed87db64528</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_types</name>
    <title>Types</title>
    <filename>group__kyosu__types.html</filename>
    <subgroup>kyosu_complex_t</subgroup>
    <subgroup>kyosu_octonion_t</subgroup>
    <subgroup>kyosu_quaternion_t</subgroup>
    <class kind="struct">kyosu::cayley_dickson</class>
  </compound>
  <compound kind="group">
    <name>kyosu_traits</name>
    <title>Traits</title>
    <filename>group__kyosu__traits.html</filename>
    <subgroup>kyosu_dimension_v</subgroup>
    <subgroup>kyosu_as_real_type_t</subgroup>
    <subgroup>kyosu_as_cayley_dickson_n_t</subgroup>
    <subgroup>kyosu_as_cayley_dickson_t</subgroup>
    <class kind="struct">kyosu::as_real</class>
    <class kind="struct">kyosu::promoting_elementwise_callable</class>
    <class kind="struct">kyosu::promoting_strict_elementwise_callable</class>
  </compound>
  <compound kind="group">
    <name>kyosu_functions</name>
    <title>Functions</title>
    <filename>group__kyosu__functions.html</filename>
    <subgroup>kyosu_agnostic</subgroup>
    <subgroup>kyosu_complex</subgroup>
    <subgroup>kyosu_quaternion</subgroup>
  </compound>
  <compound kind="group">
    <name>kyosu_agnostic</name>
    <title>Algebra-Agnostic Functions</title>
    <filename>group__kyosu__agnostic.html</filename>
    <subgroup>kyosu_abs</subgroup>
    <subgroup>kyosu_acos</subgroup>
    <subgroup>kyosu_acosh</subgroup>
    <subgroup>kyosu_acot</subgroup>
    <subgroup>kyosu_acoth</subgroup>
    <subgroup>kyosu_acsc</subgroup>
    <subgroup>kyosu_acsch</subgroup>
    <subgroup>kyosu_add</subgroup>
    <subgroup>kyosu_agd</subgroup>
    <subgroup>kyosu_airy</subgroup>
    <subgroup>kyosu_airy_ai</subgroup>
    <subgroup>kyosu_airy_bi</subgroup>
    <subgroup>kyosu_arg</subgroup>
    <subgroup>kyosu_asec</subgroup>
    <subgroup>kyosu_asech</subgroup>
    <subgroup>kyosu_asin</subgroup>
    <subgroup>kyosu_asinh</subgroup>
    <subgroup>kyosu_associator</subgroup>
    <subgroup>kyosu_atan</subgroup>
    <subgroup>kyosu_atanh</subgroup>
    <subgroup>kyosu_average</subgroup>
    <subgroup>kyosu_bessel_h</subgroup>
    <subgroup>kyosu_bessel_i</subgroup>
    <subgroup>kyosu_bessel_j</subgroup>
    <subgroup>kyosu_bessel_k</subgroup>
    <subgroup>kyosu_bessel_y</subgroup>
    <subgroup>kyosu_beta</subgroup>
    <subgroup>kyosu_cbrt</subgroup>
    <subgroup>kyosu_ceil</subgroup>
    <subgroup>kyosu_chi</subgroup>
    <subgroup>kyosu_commutator</subgroup>
    <subgroup>kyosu_conj</subgroup>
    <subgroup>kyosu_convert</subgroup>
    <subgroup>kyosu_cos</subgroup>
    <subgroup>kyosu_cosh</subgroup>
    <subgroup>kyosu_cot</subgroup>
    <subgroup>kyosu_coth</subgroup>
    <subgroup>kyosu_csc</subgroup>
    <subgroup>kyosu_csch</subgroup>
    <subgroup>kyosu_dec</subgroup>
    <subgroup>kyosu_deta</subgroup>
    <subgroup>kyosu_digamma</subgroup>
    <subgroup>kyosu_dist</subgroup>
    <subgroup>kyosu_div</subgroup>
    <subgroup>kyosu_dot</subgroup>
    <subgroup>kyosu_ellint_rc</subgroup>
    <subgroup>kyosu_ellint_rd</subgroup>
    <subgroup>kyosu_ellint_rf</subgroup>
    <subgroup>kyosu_ellint_rg</subgroup>
    <subgroup>kyosu_ellint_rj</subgroup>
    <subgroup>kyosu_erf</subgroup>
    <subgroup>kyosu_erfcx</subgroup>
    <subgroup>kyosu_erfi</subgroup>
    <subgroup>kyosu_eta</subgroup>
    <subgroup>kyosu_exp</subgroup>
    <subgroup>kyosu_exp10</subgroup>
    <subgroup>kyosu_exp2</subgroup>
    <subgroup>kyosu_exp_i</subgroup>
    <subgroup>kyosu_exp_int</subgroup>
    <subgroup>kyosu_expm1</subgroup>
    <subgroup>kyosu_expmx2</subgroup>
    <subgroup>kyosu_expx2</subgroup>
    <subgroup>kyosu_faddeeva</subgroup>
    <subgroup>kyosu_fam</subgroup>
    <subgroup>kyosu_floor</subgroup>
    <subgroup>kyosu_fma</subgroup>
    <subgroup>kyosu_fms</subgroup>
    <subgroup>kyosu_fnma</subgroup>
    <subgroup>kyosu_fnms</subgroup>
    <subgroup>kyosu_frac</subgroup>
    <subgroup>kyosu_from_angle_axis</subgroup>
    <subgroup>kyosu_fsm</subgroup>
    <subgroup>kyosu_gd</subgroup>
    <subgroup>kyosu_gegenbauer</subgroup>
    <subgroup>kyosu_harmmean</subgroup>
    <subgroup>kyosu_horner</subgroup>
    <subgroup>kyosu_hypot</subgroup>
    <subgroup>kyosu_if_else</subgroup>
    <subgroup>kyosu_inc</subgroup>
    <subgroup>kyosu_inject</subgroup>
    <subgroup>kyosu_is_cinf</subgroup>
    <subgroup>kyosu_is_denormal</subgroup>
    <subgroup>kyosu_is_equal</subgroup>
    <subgroup>kyosu_is_eqz</subgroup>
    <subgroup>kyosu_is_finite</subgroup>
    <subgroup>kyosu_is_flint</subgroup>
    <subgroup>kyosu_is_fnan</subgroup>
    <subgroup>kyosu_is_imag</subgroup>
    <subgroup>kyosu_is_infinite</subgroup>
    <subgroup>kyosu_is_nan</subgroup>
    <subgroup>kyosu_is_nez</subgroup>
    <subgroup>kyosu_is_not_cinf</subgroup>
    <subgroup>kyosu_is_not_denormal</subgroup>
    <subgroup>kyosu_is_not_equal</subgroup>
    <subgroup>kyosu_is_not_finite</subgroup>
    <subgroup>kyosu_is_not_flint</subgroup>
    <subgroup>kyosu_is_not_fnan</subgroup>
    <subgroup>kyosu_is_not_infinite</subgroup>
    <subgroup>kyosu_is_not_nan</subgroup>
    <subgroup>kyosu_is_not_real</subgroup>
    <subgroup>kyosu_is_pure</subgroup>
    <subgroup>kyosu_is_real</subgroup>
    <subgroup>kyosu_is_unitary</subgroup>
    <subgroup>kyosu_kolmmean</subgroup>
    <subgroup>kyosu_kronecker</subgroup>
    <subgroup>kyosu_kummer</subgroup>
    <subgroup>kyosu_lambda</subgroup>
    <subgroup>kyosu_lbeta</subgroup>
    <subgroup>kyosu_ldiv</subgroup>
    <subgroup>kyosu_legendre</subgroup>
    <subgroup>kyosu_lerp</subgroup>
    <subgroup>kyosu_linfnorm</subgroup>
    <subgroup>kyosu_log</subgroup>
    <subgroup>kyosu_log10</subgroup>
    <subgroup>kyosu_log1p</subgroup>
    <subgroup>kyosu_log2</subgroup>
    <subgroup>kyosu_log_abs</subgroup>
    <subgroup>kyosu_log_abs_gamma</subgroup>
    <subgroup>kyosu_log_gamma</subgroup>
    <subgroup>kyosu_lpnorm</subgroup>
    <subgroup>kyosu_lrising_factorial</subgroup>
    <subgroup>kyosu_manhattan</subgroup>
    <subgroup>kyosu_maxabs</subgroup>
    <subgroup>kyosu_maxmag</subgroup>
    <subgroup>kyosu_minabs</subgroup>
    <subgroup>kyosu_minmag</subgroup>
    <subgroup>kyosu_minus</subgroup>
    <subgroup>kyosu_mul</subgroup>
    <subgroup>kyosu_muli</subgroup>
    <subgroup>kyosu_mulmi</subgroup>
    <subgroup>kyosu_nearest</subgroup>
    <subgroup>kyosu_negmaxabs</subgroup>
    <subgroup>kyosu_negminabs</subgroup>
    <subgroup>kyosu_nthroot</subgroup>
    <subgroup>kyosu_omega</subgroup>
    <subgroup>kyosu_oneminus</subgroup>
    <subgroup>kyosu_real</subgroup>
    <subgroup>kyosu_ipart</subgroup>
    <subgroup>kyosu_jpart</subgroup>
    <subgroup>kyosu_kpart</subgroup>
    <subgroup>kyosu_lpart</subgroup>
    <subgroup>kyosu_ilpart</subgroup>
    <subgroup>kyosu_jlpart</subgroup>
    <subgroup>kyosu_klpart</subgroup>
    <subgroup>kyosu_pow</subgroup>
    <subgroup>kyosu_pow1p</subgroup>
    <subgroup>kyosu_pow_abs</subgroup>
    <subgroup>kyosu_powm1</subgroup>
    <subgroup>kyosu_proj</subgroup>
    <subgroup>kyosu_pure</subgroup>
    <subgroup>kyosu_radinpi</subgroup>
    <subgroup>kyosu_rec</subgroup>
    <subgroup>kyosu_reldist</subgroup>
    <subgroup>kyosu_reverse_horner</subgroup>
    <subgroup>kyosu_rising_factorial</subgroup>
    <subgroup>kyosu_rsqrt</subgroup>
    <subgroup>kyosu_sec</subgroup>
    <subgroup>kyosu_sech</subgroup>
    <subgroup>kyosu_sign</subgroup>
    <subgroup>kyosu_signnz</subgroup>
    <subgroup>kyosu_sin</subgroup>
    <subgroup>kyosu_sinc</subgroup>
    <subgroup>kyosu_sincos</subgroup>
    <subgroup>kyosu_sinh</subgroup>
    <subgroup>kyosu_sinhc</subgroup>
    <subgroup>kyosu_sinhcosh</subgroup>
    <subgroup>kyosu_slerp</subgroup>
    <subgroup>kyosu_sqr</subgroup>
    <subgroup>kyosu_sqr_abs</subgroup>
    <subgroup>kyosu_sqrt</subgroup>
    <subgroup>kyosu_sub</subgroup>
    <subgroup>kyosu_tan</subgroup>
    <subgroup>kyosu_tanh</subgroup>
    <subgroup>kyosu_tchebytchev</subgroup>
    <subgroup>kyosu_tgamma</subgroup>
    <subgroup>kyosu_tgamma_inv</subgroup>
    <subgroup>kyosu_to_complex</subgroup>
    <subgroup>kyosu_to_polar</subgroup>
    <subgroup>kyosu_to_quaternion</subgroup>
    <subgroup>kyosu_trunc</subgroup>
    <subgroup>kyosu_xi</subgroup>
    <subgroup>kyosu_zeta</subgroup>
  </compound>
  <compound kind="group">
    <name>kyosu_complex</name>
    <title>Complex-Specific Functions</title>
    <filename>group__kyosu__complex.html</filename>
    <subgroup>kyosu_am</subgroup>
    <subgroup>kyosu_ellint_fe</subgroup>
    <subgroup>kyosu_from_polar</subgroup>
    <subgroup>kyosu_hypergeometric</subgroup>
    <subgroup>kyosu_jacobi_elliptic</subgroup>
    <subgroup>kyosu_tricomi</subgroup>
  </compound>
  <compound kind="group">
    <name>kyosu_quaternion</name>
    <title>Quaternion-Specific Functions</title>
    <filename>group__kyosu__quaternion.html</filename>
    <subgroup>kyosu_align</subgroup>
    <subgroup>kyosu_from_cylindrical</subgroup>
    <subgroup>kyosu_from_cylindrospherical</subgroup>
    <subgroup>kyosu_from_euler</subgroup>
    <subgroup>kyosu_from_multipolar</subgroup>
    <subgroup>kyosu_from_rotation_matrix</subgroup>
    <subgroup>kyosu_from_semipolar</subgroup>
    <subgroup>kyosu_from_spherical</subgroup>
    <subgroup>kyosu_rot_angle</subgroup>
    <subgroup>kyosu_rot_axis</subgroup>
    <subgroup>kyosu_rotate_vec</subgroup>
    <subgroup>kyosu_to_angle_axis</subgroup>
    <subgroup>kyosu_to_cylindrical</subgroup>
    <subgroup>kyosu_to_cylindrospherical</subgroup>
    <subgroup>kyosu_to_euler</subgroup>
    <subgroup>kyosu_to_multipolar</subgroup>
    <subgroup>kyosu_to_rotation_matrix</subgroup>
    <subgroup>kyosu_to_semipolar</subgroup>
    <subgroup>kyosu_to_spherical</subgroup>
  </compound>
  <compound kind="group">
    <name>kyosu_constants</name>
    <title>Constants</title>
    <filename>group__kyosu__constants.html</filename>
    <subgroup>kyosu_cinf</subgroup>
    <subgroup>kyosu_fnan</subgroup>
    <subgroup>kyosu_i</subgroup>
    <subgroup>kyosu_j</subgroup>
    <subgroup>kyosu_k</subgroup>
    <subgroup>kyosu_mi</subgroup>
  </compound>
  <compound kind="group">
    <name>kyosu_configuration</name>
    <title>Configuration</title>
    <filename>group__kyosu__configuration.html</filename>
    <subgroup>kyosu_version</subgroup>
    <subgroup>kyosu_codename</subgroup>
    <class kind="struct">kyosu::version_type</class>
  </compound>
  <compound kind="group">
    <name>kyosu_version</name>
    <title>version</title>
    <filename>group__kyosu__version.html</filename>
    <member kind="variable">
      <type>constexpr version_type</type>
      <name>kyosu::version</name>
      <anchorfile>group__kyosu__version.html</anchorfile>
      <anchor>ga388fa63f6639fe9a92973535f548a719</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="group">
    <name>kyosu_codename</name>
    <title>codename</title>
    <filename>group__kyosu__codename.html</filename>
    <member kind="variable">
      <type>constexpr char const  *</type>
      <name>kyosu::codename</name>
      <anchorfile>group__kyosu__codename.html</anchorfile>
      <anchor>gaa289ee8afda44499a68bcedc1310cf48</anchor>
      <arglist></arglist>
    </member>
  </compound>
  <compound kind="page">
    <name>changelog</name>
    <title>Changelog</title>
    <filename>changelog.html</filename>
    <docanchor file="changelog.html" title="/__w/kyosu/kyosu/doc/changelog.md">md__2____w_2kyosu_2kyosu_2doc_2changelog</docanchor>
  </compound>
  <compound kind="page">
    <name>setup</name>
    <title>Installation</title>
    <filename>setup.html</filename>
    <docanchor file="setup.html" title="/__w/kyosu/kyosu/doc/setup.md">md__2____w_2kyosu_2kyosu_2doc_2setup</docanchor>
    <docanchor file="setup.html" title="CPM">setup-cpm</docanchor>
    <docanchor file="setup.html" title="FetchContent">setup-fetchcontent</docanchor>
    <docanchor file="setup.html" title="Git clone">setup-git-clone</docanchor>
    <docanchor file="setup.html" title="First program">setup-first</docanchor>
  </compound>
  <compound kind="page">
    <name>bibliography</name>
    <title>Bibliography</title>
    <filename>bibliography.html</filename>
    <docanchor file="bibliography.html" title="/__w/kyosu/kyosu/doc/bibliography.md">md__2____w_2kyosu_2kyosu_2doc_2bibliography</docanchor>
    <docanchor file="bibliography.html" title="Construction and its limits">bibliography-construction</docanchor>
    <docanchor file="bibliography.html">bibliography-hamilton</docanchor>
    <docanchor file="bibliography.html">bibliography-dickson</docanchor>
    <docanchor file="bibliography.html">bibliography-frobenius</docanchor>
    <docanchor file="bibliography.html">bibliography-hurwitz</docanchor>
    <docanchor file="bibliography.html">bibliography-bott</docanchor>
    <docanchor file="bibliography.html">bibliography-kervaire</docanchor>
    <docanchor file="bibliography.html">bibliography-schafer</docanchor>
    <docanchor file="bibliography.html" title="Algebras">bibliography-algebras</docanchor>
    <docanchor file="bibliography.html">bibliography-baez</docanchor>
    <docanchor file="bibliography.html">bibliography-conway</docanchor>
    <docanchor file="bibliography.html" title="Rotations">bibliography-rotations</docanchor>
    <docanchor file="bibliography.html">bibliography-shoemake</docanchor>
  </compound>
  <compound kind="page">
    <name>contributing</name>
    <title>Contributing</title>
    <filename>contributing.html</filename>
    <docanchor file="contributing.html" title="/__w/kyosu/kyosu/doc/contributing.md">md__2____w_2kyosu_2kyosu_2doc_2contributing</docanchor>
  </compound>
  <compound kind="page">
    <name>license</name>
    <title>License</title>
    <filename>license.html</filename>
    <docanchor file="license.html" title="/__w/kyosu/kyosu/doc/license.md">md__2____w_2kyosu_2kyosu_2doc_2license</docanchor>
    <docanchor file="license.html" title="Files of other projects">license-other-projects</docanchor>
  </compound>
  <compound kind="page">
    <name>math_background</name>
    <title>Mathematics of Cayley-Dickson Algebras</title>
    <filename>math_background.html</filename>
    <docanchor file="math_background.html" title="/__w/kyosu/kyosu/doc/math.md">md__2____w_2kyosu_2kyosu_2doc_2math</docanchor>
  </compound>
  <compound kind="page">
    <name>testing</name>
    <title>Testing KYOSU</title>
    <filename>testing.html</filename>
    <docanchor file="testing.html" title="/__w/kyosu/kyosu/doc/testing.md">md__2____w_2kyosu_2kyosu_2doc_2testing</docanchor>
    <docanchor file="testing.html" title="Running the tests">testing-run</docanchor>
    <docanchor file="testing.html" title="Presets">testing-presets</docanchor>
    <docanchor file="testing.html" title="CMake options">testing-options</docanchor>
    <docanchor file="testing.html" title="Documentation">testing-documentation</docanchor>
    <docanchor file="testing.html" title="Test layout">testing-layout</docanchor>
  </compound>
  <compound kind="page">
    <name>tutorial-complex</name>
    <title>Complex numbers</title>
    <filename>tutorial-complex.html</filename>
    <docanchor file="tutorial-complex.html" title="/__w/kyosu/kyosu/doc/tutorial/01-complex.md">md__2____w_2kyosu_2kyosu_2doc_2tutorial_201-complex</docanchor>
  </compound>
  <compound kind="page">
    <name>tutorial-simd</name>
    <title>SIMD support</title>
    <filename>tutorial-simd.html</filename>
    <docanchor file="tutorial-simd.html" title="/__w/kyosu/kyosu/doc/tutorial/02-simd.md">md__2____w_2kyosu_2kyosu_2doc_2tutorial_202-simd</docanchor>
  </compound>
  <compound kind="page">
    <name>tutorial-quaternion</name>
    <title>Quaternions</title>
    <filename>tutorial-quaternion.html</filename>
    <docanchor file="tutorial-quaternion.html" title="/__w/kyosu/kyosu/doc/tutorial/03-quaternion.md">md__2____w_2kyosu_2kyosu_2doc_2tutorial_203-quaternion</docanchor>
  </compound>
  <compound kind="page">
    <name>tutorial-rotation</name>
    <title>Rotations</title>
    <filename>tutorial-rotation.html</filename>
    <docanchor file="tutorial-rotation.html" title="/__w/kyosu/kyosu/doc/tutorial/04-rotation.md">md__2____w_2kyosu_2kyosu_2doc_2tutorial_204-rotation</docanchor>
  </compound>
  <compound kind="page">
    <name>tutorial-beyond</name>
    <title>Octonions and higher algebras</title>
    <filename>tutorial-beyond.html</filename>
    <docanchor file="tutorial-beyond.html" title="/__w/kyosu/kyosu/doc/tutorial/05-beyond.md">md__2____w_2kyosu_2kyosu_2doc_2tutorial_205-beyond</docanchor>
  </compound>
  <compound kind="page">
    <name>tutorial-options</name>
    <title>Options</title>
    <filename>tutorial-options.html</filename>
    <docanchor file="tutorial-options.html" title="/__w/kyosu/kyosu/doc/tutorial/06-options.md">md__2____w_2kyosu_2kyosu_2doc_2tutorial_206-options</docanchor>
  </compound>
  <compound kind="page">
    <name>index</name>
    <title>Introduction</title>
    <filename>index.html</filename>
  </compound>
</tagfile>
