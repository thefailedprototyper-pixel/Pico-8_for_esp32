pico-8 cartridge // http://www.pico-8.com
version 43
__lua__
-- pICO pLANES
-- bY MOt

-- models

mdl={
 "⁶bld1x1)\0⁸Z█ZZᶜZZ█しZᶜしし█ZしᶜZし█ししᶜし▒⁸█¹█‖⁴⁸⁴²⁶▒¹¹██「⁴¹²⁴³▒⁷◜██「⁴⁷⁸⁶⁵▒³██◜」⁴³⁴⁸⁷¹⁵██¹」⁴⁵⁶²¹",
 "⁸bld1x1_2R\0⁸m█mm³mm█★m³★★█m★³m★█★★³★▒⁸█¹█‖⁴⁸⁴²⁶▒¹¹██「⁴¹²⁴³▒⁷◜██「⁴⁷⁸⁶⁵▒³██◜」⁴³⁴⁸⁷¹⁵██¹」⁴⁵⁶²¹",
 "⁶bld1x2/\0ᵉ^█2^H2^█イ^Hイく█2くH2く█イくHイ⧗Hも⧗■も▤Hひ▤■ひ🅾️Hひ🅾️■ひり⁸█¹█‖⁴⁸⁴²⁶▒ᶜ█¹█▮³ᶜ\nᵉ▒	メ█よ¥⁴	\nᶜᵇ▒ᵇ██¹¥⁴ᵇᶜᵉ\r¹\r□█よ¥⁴\rᵉ\n	▒¹¹██「⁴¹²⁴³▒⁷◜██「⁴⁷⁸⁶⁵▒³██◜」⁴³⁴⁸⁷¹⁵██¹」⁴⁵⁶²¹",
 "⁸bld1x2_2\"\0ᵉR█‖R█マRaマと█‖とa‖と█マとaマRaよいa‖いaよいJ‖RJ‖RJよいJよ▒ᵉ█¹█‖⁴ᵉ\rᶜᵇ▒⁶◜██「⁴⁶⁷⁵⁴🐱¹¹██「⁴¹ᶜ\r⁸「⁴²¹⁸³🐱	██¹」⁴	ᵇᶜ¹」⁴⁵	¹⁴る\n█¹█‖⁴\n	⁵⁷‖⁴⁸\n⁷³▒	◜██「⁴	\nᵉᵇ¹\n██◜」⁴\n⁸\rᵉ¹²██◜」⁴²³⁷⁶",
 "⁶bld1x33\0ᶜお█◀a█◀お█ホおfホa█ホafホafWおfWお@◀a@◀お@Wa@W▒ᶜ█¹█‖⁴ᶜ\n	ᵇ🐱⁸◜██「⁴⁸ᵇ	¹「⁴⁸¹³⁴🐱²¹██「⁴²\nᶜ⁷「⁴²⁷⁶⁵り⁸██◜」⁴⁸⁷ᶜᵇ▒⁶█¹█‖⁴⁶⁷⁸⁴¹⁵██◜」⁴⁵⁶⁴³¹¹██¹」⁴¹	\n²",
 "⁶bld2x2*\0▮*█**[**█コ*[ココ█*コ[*コ█ココ[コさ[さ[[ささ[[[[[[█ささ█ささ█[[█[░⁸█¹█‖⁴⁸⁴\n	‖⁴ᵇᶜ²⁶‖⁴⁴²ᶜ\n‖⁴⁶⁸	ᵇ▒⁴¹██「⁴⁴³¹²▒⁸◜██「⁴⁸⁶⁵⁷りᶜ██◜」⁴ᶜᵇᶠ▮り	██¹」⁴	\n\rᵉAᵇ¹██「⁴ᵇ	ᵉᶠ¹\n◜██「⁴\nᶜ▮\r¹⁸██◜」⁴⁸⁷³⁴¹⁶██¹」⁴⁶²¹⁵",
 "⁸bld2x2_2H\0ᵉN█NN\\NN█ねね█Nね\\Nね█ねね\\ね█\\ねN\\██\\█N‖█N‖ね█‖ね█‖█▒\r█¹█‖⁴\rᶜᵇᵉ🐱	¹██「⁴	ᵇᶜ³「⁴²	³¹▒⁶◜██「⁴⁶⁷⁵⁴▒⁴██¹」⁴⁴⁵²¹🐱³██◜」⁴³ᶜ\r⁸」⁴⁶³⁸⁷B⁸█¹█‖⁴⁸\n⁵⁷‖⁴\n	²⁵▒\n◜██「⁴\n⁸\rᵉ¹	██¹」⁴	\nᵉᵇ",
 "⁷hang2x1 \0\nヨ█ぬヨaぬヨ█OヨaOᵉ█ぬᵉaぬᵉ█OᵉaO█PO█Pぬ▒	➡️²█‖⁴	⁴²\n▒⁸n²█‖⁴⁸	\n⁶▒¹◜██「⁴¹²⁴³▒⁷¹██「⁴⁷⁸⁶⁵▒³██¹」⁵³⁴	⁸⁷¹⁵██◜」⁵⁵⁶\n²¹",
 "⁶house1⁷\0\n3█33=33█ア3=アア█3ア=3ア█アア=ア█ ア█ 3▒¹¹██「⁴¹²⁴³▒⁷◜██「⁴⁷⁸⁶⁵▒³██◜」⁵³⁴	⁸⁷▒⁵██¹」⁵⁵⁶\n²¹▒	S	█•⁴	⁴²\n¹⁸て	█¥⁴⁸	\n⁶",
 "⁶house2ᵇ\0\nP█PP•PP█にP•にに█Pに•Pに█にに•に█\nに█\nP▒¹¹██「⁴¹²⁴³▒⁷◜██「⁴⁷⁸⁶⁵▒³██◜」⁵³⁴	⁸⁷▒⁵██¹」⁵⁵⁶\n²¹▒	S	█⁙⁴	⁴²\n¹⁸て	█□⁴⁸	\n⁶",
 "\nradiotower3\0000…○…★○★█¹█▒¹▒o○…m○★█¹█~¹▒o○om○m█¹█~¹~…○o★○m█¹█▒¹~t[s⬅️[stXs⬅️Xs😐[t😐[⬅️😐Xt😐X⬅️⬅️[😐t[😐⬅️X😐tX😐s[⬅️s[tsX⬅️sXty5x●5xy2x●2x♥5y♥5●♥2y♥2●●5♥y5♥●2♥y2♥x5●x5yx2●x2yる¹セ█&0⁴¹²⁴³0⁴	\nᶜᵇり\r&█&0⁴\rᵉ▮ᶠ▒■█p¹9⁴■□⁘⁙¹!█v¹9⁴!\"$#▒‖◜p█8⁴‖◀「▶¹%◜v█8⁴%&('り⁵セ○セ0⁴⁵⁶⁸⁷▒」█p◜9⁴」¥、•¹)█v◜9⁴)*,+▒。¹p█8⁴。゛ ゜¹-¹v█8⁴-.0/",

	-- aircraft
 "⁶cessna⁶\0006█S◀zeらzoも█b(█fV✽eら✽oもsY∧😐Y∧😐YxsYx⌂sしudせ⌂dせusし⌂djusg⌂sgudjラY⧗ラY🐱\rY⧗\rY🐱やYxやY∧BYxBY∧█pᵉ█S	█{ふ██ぬ█vぬ█{つu{♥u█🐱uv🐱u{}⌂{♥⌂█🐱⌂v🐱⌂{}]o◀けo◀]o%けo%⬇️o,|o,kYxqY∧●pみ█Y\n█Y。⌂sく█Y□り、█◜{」³、■□り゛¹██0⁴゛゜! ¹\"¹██0⁴\"#%$¹&¹██0⁴&')(▒ᶜ█ョ⧗」⁴ᶜᶠ³⁷▒□█◜█」⁴□■ᶠᶜ▒⁷█はル「⁴⁷³²⁶りᶠ³🐱▤‖⁴ᶠ\r²³¹0█◜█4⁶0¥▶◀•1り⁸█‖わ¥⁴⁸	ᵉ\r▒2ュ⌂▤‖⁴2⁷⁶ᵉ¹\r█¹●⁘⁴\rᵉ⁶²り⁘█◜█4⁶⁘‖「01」り2ュ⌂▤‖³2ᵉᶜ¹5ョ…█‖³5ᶜᵉり、¹}q‖³、⁙■A、¹██5³、36¹,░¹█4⁴,*、/り□◜}q‖³□▮、¹.|¹{4⁴.、+-り⁙█、1¥⁴⁙▮\nᵇA⁙○¹p⁘³⁙、▮²⁵¹██5³⁵、⁴5⁴、64⁴▒	ョ…█‖⁶	\n▮□5ᵉ¹⁸¹█☉‖⁶⁸\rᶠ■⁙ᵇ¹3¹██5⁴3。¹4",
 "⁵pitts⁴\0/█GᵉsXアsIょq@⬇️█=゜😐Xア😐IょrjsrB`♪js♪B`█[‖lVᵉ🅾️@⬇️pI⬆️◆hそphそ◆I⬆️█P7。<▒ヌ<▒•<さノ<さテgs!gs g❎トg❎ˇsうjsう∧rそirそˇx…jx…∧vへivへi|た∧|た█<ね🅾️i➡️qi➡️⧗Vᵉ_V*きV*●V6yV6rLe♪Leり\n█◜✽「⁴\n⁸■▮A$◜{▒1⁵$#゜。!A■ホを●5⁴■(。゜A'、ウ●5⁴'▮゛、¹%¹⬇️▒1⁵% 、゛\"A⁸⬇️¹z1⁴⁸■¥」▒\n⬇️◜✽1⁴\n▮•「▒‖█¹█1⁵‖▶&◀⁘りᶜ²☉m5³ᶜ	⁸¹*vョ⬆️1⁴*-ᶜ\rりᶜョ☉m5³ᶜ\nᵇ¹)せワ♪1⁴)ᶜ,+りᶜ█⁷V⁘³ᶜᵇ	¹⁵¹██1⁴⁵⁙ᶜ¹▒■¹{♥‖⁴■ᶠ³²🐱▮◜⬇️z‖⁴▮□/\n:⁴□ᵉᵇ/🐱⁸¹🐱z‖⁴⁸.ᶠ■:⁴.	⁴ᶠり⁷█¹▒⁘⁴⁷³ᶠ□▒ᶠ█ᶠむ¥⁴ᶠ⁴ᵉ□¹ᵉ█¹w•⁴ᵉ⁴	ᵇ▒²█z◜」⁴²³⁷⁶▒²█ルは「⁴²⁶▮■▒⁶◜○♥‖⁴⁶⁷□▮¹⁸█ョk「³⁸\nᶜ",
 "⁴do28	\0]☉X▤{eに{\\に░eに░\\にuliuSr⌂li⌂SruS◆⌂l◆ul◆⌂S◆■PpモPp■M…モM…\nN█レN█wl▥☉l▥█_⁘█Y⁘wX▤█W:█A!█C▶^lx^mす^cせllxlmすlcせ⧗lxlk▤くcせくmすくlxll◆⧗mす⧗cせ⧗k▤⧗l◆⧗c…くc…^c…lc…あs⬅️あ|♥あt▥あ|えあk♪あk★あsˇes⬅️e|♥et▥e|えek♪ek★esˇあ|🅾️e|▥e|🅾️e▒⧗あ|▥あ▒⧗_Y¥きY¥_Y-きY-○Y¥█Y¥⬇️Y-|Y-█V:█Pp█M…lY¥lY-⧗Y¥⧗Y-ulruY¥uY-|\\に█Y◀█Y◀⌂S◆あmすあlxemすelx▒²██◜。⁴²³⁵⁴り▶█¹w゛³▶	⁷りL¹██=⁴L▶•¥¹ᵉ█¹r>⁵ᵉMN▮□¹M█¹r>⁵Mᶠ⁙■N▒&◜██。⁴&%$-▒。¹██。⁴。、.゛▒\r█\0█゛⁴\r\n⁷	り!◜██。⁴!/゜ り\"¹██。⁴\",)(A*{¹~6⁴*‖ᵇ+▒#{◜▒6⁴#⁘ᶜ'▒²█ッけ◀⁴²⁴‖⁘▒◀█ョm◀³◀⁶⁸▒⁘█◝█◀⁶⁘‖ᵇ⁸⁶ᶜり◀¹█q。⁴◀▶⁷⁶りS¹██。³S⁶⁷¹O█¹█>⁴OTUP¹T█¹█>⁴THKU▒S¹██。⁴S⁷\nᶜりᶜ⁴○い。⁴ᶜ\n「⁘▒⁘³~❎。⁴⁘「³²¹V█²⬆️゛³V³「り◀◜zq。⁴◀⁸	▶▒W¹██=³WX▶¹I█¹█>⁴IQRJ▒ᵇ◜██。⁴ᵇ\r	⁸り⁴ュ█∧。⁴⁴⁵¹‖▒‖ャ}う。⁴‖¹\rᵇ¹¹█◀ん¥³¹Y\rり¹█◀ん¥⁴¹「\nY¹⁵█²⬆️゛⁴⁵V「¹¹W¹██=⁴WL」Xり)█\0█゛⁴),-$¹Q█¹█>⁴QEGR▒%█☉◜。⁴%()$▒-█⁷V゛⁴-,\"&れ0◜██=⁴0132=⁴45600³>CB¹Z█◜}◀⁴Z%&[¹(█◜}◀⁴(Z[\"り!█\0█゛⁴!゛./¹D█¹█>⁴DOPF▒。█☉◜。⁴。゛! ▒/█⁷V゛⁴/.、゜れ7◜██=⁴78:9=⁴;<=70³?A@¹\\█◜}◀⁴\\ ゜]¹\\█◜}◀⁴\\]、。",
 
 -- vehicles
	"⁵boat1ᵉ\0¥X█◀SlᵇX█イSlシせ█◀てlᵇせ█イてlシ██フ█lルiO🅾️il🅾️ilめiOる∧l🅾️∧O🅾️∧lめ∧Oるv4゜웃4゜l0゜⧗0゜⧗l2えl2ll2bl2り⁸█¹█」⁵⁸\n⁴²⁶りᶠ██¹」⁴ᶠ▮ᵇᶜ▒◀⧗す⁸0⁴◀⁘▶「▒⁙██¹0⁴⁙⁘◀‖¹⁙nこ⁷0⁴⁙‖¥」▒□█¹█⁘⁴□ᵉᵇ▮▒\r█えャ」⁴\rᵉ□■▒ᶜ¹██「⁴ᶜᵇᵉ\r¹■◜██「⁴■□▮ᶠ▒	ややチ□⁴	\n⁸⁷▒⁵█ゆ■□⁴⁵⁶²¹▒³Bやチ□⁴³⁴\n	▒¹⁴う█⁙⁴¹²⁴³¹⁷ャう█⁙⁴⁷⁸⁶⁵",
	"⁵boat2\n\0ᶠl█#em¥e█j\\mn⧗█#あm¥あ█jこmn██ゅ█mハ✽l██\0██f@█lひ█f█り⁸█¹█」⁵⁸\n⁴²⁶Aᶜ◜██4³ᶜ\rᶠ¹ᵇ¹●s5³ᵇᶜᵉ▒⁵█ほ\r。⁴⁵⁶²¹▒⁷ヨほs゛⁴⁷⁸⁶⁵▒¹ᶜのs゛⁴¹²⁴³▒	ヤのく゜⁴	\n⁸⁷¹³‖ゆか゜⁴³⁴\n	",
	"⁴car1⁴\0ᵉ^p◀d-#^pホくp◀い-#くpホい-…d-…^K◀^SホくSホくK◀くKよ^Kよ▒ᶜ█O\n•⁴ᶜ⁵²	▒\rュe█¥⁴\r⁷⁵ᶜ▒ᵉ³e█¥⁴ᵉ	²⁸り\r█³❎゜⁴\rᵇ\nᵉ▒⁷█‖わ•⁴⁷\rᵉ⁸¹⁷█¹█゜⁴⁷⁸²⁵▒⁴██¹゛⁴⁴ᶜ	¹▒³██◜゛⁴³\nᵇ⁶▒\r◜██。⁵\rᶜ⁴⁶ᵇ¹ᵉ¹██。⁵ᵉ\n³¹	",
	"⁴car2⁴\0▮Xp゛Xpヤせp゛せpヤき({_({XG゛XQヤせQヤせG゛せGアXGアXGvせGv_(ふき(ふり\r█¹█「⁴\r⁷\nᵉ▒ᵇ█5フ•⁴ᵇᶜᶠ▮▒⁵█l²•⁴⁵⁶\rᵉ▒\r⁴c█¥⁴\r⁶ᶠᶜ▒ᵉャc█¥⁴ᵉᵇ▮⁵¹▮█¹█□⁴▮ᶠ⁶⁵▒ᵇ█⁵き□⁴ᵇ	⁸ᶜ▒ᵉ◜██▶⁶ᵉ\n³⁴	ᵇ▒\r¹██▶⁶\rᶜ⁸²¹⁷▒³██¹◀⁴³\n⁷¹¹²██◝◀⁴²⁸	⁴",
	
	-- other
	"⁶bridge▒\0008¹█p¹█◆◜█p◜█◆めv◆Dv◆Dt◆めt◆DvpめvpめtpDtpM█rMvrM█yMvyW█rWvrW█yWvyM█●Mv●M█♪Mv♪W█●Wv●W█♪Wv♪そ█rそvrそ█yそvyの█rのvrの█yのvyそ█●そv●そ█♪そv♪の█●のv●の█♪のv♪`]◆か]◆か]p`]p_`pき`◆き`p_`◆ほt◆HtpHt◆ほtpりᵇ█¹█‖⁴ᵇ⁸⁷ᶜ⬇️4██◜0⁴47⁷-0⁴24-.0⁴⁸52.³3██¹0⁴38ᵇ/0⁴13/00⁴ᶜ610▒¹i²█「⁴¹ᶜ⁷²▒³∧²█「⁴³⁴⁸ᵇ⬇️\n██¹」⁶\nᵇ86ᶜ	」³³ᵇ\n」³	ᶜ¹⬇️⁶██◜」⁶⁶⁷75⁸⁵」³⁵⁸⁴」³²⁷⁶A⁵mョ█▮⁴⁵⁴³\nA²★ョ█▮⁴²⁶	¹A⁶█◜█▮⁴⁶⁵\n	るᶠ██◜「⁴ᶠ▮⁘⁙「⁴゜ $#り•◜██」⁴•、¥」▒'██◜「⁴'(,+▒)██¹「⁴)*&%▒%¹██」⁴%&('¹+◜██」⁴+,*)▒▶██◜「⁴▶「、•▒」██¹「⁴」¥◀‖¹‖¹██」⁴‖◀「▶り⁙◜██」⁴⁙⁘□■▒!██¹「⁴!\"゛。▒。¹██」⁴。゛ ゜¹#◜██」⁴#$\"!▒■██¹「⁴■□ᵉ\r¹\r¹██」⁴\rᵉ▮ᶠ",
	"⁵tower8\0▮r█rr•rr█♪r•♪♪█r♪•r♪█♪♪•♪i⁵ii⁵∧∧⁵∧∧⁵i∧⁵♪i⁵♪r⁵i∧⁵r▒ᵇ█¹█「⁴ᵇ\n	ᶜり³██◜」⁴³⁴⁸⁷▒⁸█にレ¥⁴⁸⁴\nᵇ▒⁸レに█•³⁸ᵇ\r¹⁴\nに█•³⁴ᵉ\nり¹¹██‖⁴¹²⁴³▒²█に\n¥³²ᶠ	¹⁴\nに█•⁴⁴²	ᵉり⁵██¹」⁴⁵⁶²¹▒²█に\n¥⁴²⁶ᶜᶠ¹⁶レに█•³⁶▮ᶜA⁷◜██‖⁴⁷⁸⁶⁵¹⁶レに█•⁴⁶⁸\r▮",
	"⁷stadium\\\0(W█4そ█4W█ょそ█ょL█ゆL█Aは█Aは█ゆ5l&Fl⁙みl⁙ゅlセみlムFlム5lセゅl&2█#C█▮も█▮イ█チも█ヤC█ヤ2█チイ█#⬇️rわ⬇️█わ🐱rわ🐱█わ{rわ{█わ{rわ{█わ⬇️r:⬇️█:🐱r:🐱█:{r:{█:{r:{█:▒\r█kョ「⁴\r‖◀ᵉ▒\n█k²「⁴\n□⁙ᵇ▒ᵇチe,「⁴ᵇ⁙「▮▒ᵉ#eク「⁴ᵉ◀▶ᶠ▒▮ョj█」⁴▮「⁘ᶜり⁸Q■V‖⁴⁸ᶜ\r⁴A⁷+ █「⁴⁷▮ᶜ⁸▒ᶠ²j█」⁴ᶠ▶■	り⁶な■た‖⁴⁶	\n¹A⁵ケ █「⁴⁵ᶠ	⁶A⁴█⁙>⁘⁴⁴\rᵉ³A¹█⁙り⁘⁴¹\nᵇ²A³な■V‖⁴³ᵉᶠ⁵A²Q■た‖⁴²ᵇ▮⁷🐱」██◜0⁴」¥、•0⁴。゛ ゜²!██◜0⁴!\"$#0⁴%&('¹	$d,「⁴	■□\n¹ᶜタdク「⁴ᶜ⁘‖\r"
}

function storestring(s)
	for i=1,#s do
		poke(addr,ord(s,i))
		addr+=1
	end
end

function storemodels()
	for s in all(mdl) do
	 storestring(s)
	end
	poke(addr,0)		-- stopper
	addr+=1
end


-->8
-- data

buildings=[[sprite,mdl,x,y,a,freq
120,mdl.bld1x3,4.5,3.5,
120,mdl.tower,4.5,1.5,
120,mdl.hang2x1,5,7.5,
120,mdlset.planes,3.4,7.25,-0.07,3
84,mdlset.houses,4,1,,5
84,mdlset.houses,4,7,,5
100,mdlset.houses,1,4,0.25,5
100,mdlset.houses,7,4,0.25,5
75,{mdl.bld1x1:mdl.bld1x1:mdl.bld1x1_2},0.5,6.5,,8
75,mdl.bld2x2,3,5,,8
75,{mdl.bld1x2:mdl.bld1x2_2},5.5,4,,8
75,{mdl.bld1x2:mdl.bld1x2_2},2,1.5,0.75,8
91,{mdl.bld1x1:mdl.bld1x1:mdl.bld1x1_2},3.5,6.5,,8
91,{mdl.bld1x2:mdl.bld1x2_2},0.5,7,,8
91,mdl.bld1x3,3.5,3.5,0.25,8
91,mdl.bld1x2_2,2.5,1,,8
91,mdl.bld2x2,7,4,,8
107,mdl.bld2x2_2,2,6,,8
107,mdl.bld2x2_2,6,6,0.5,8
107,{mdl.bld1x1:mdl.bld1x1:mdl.bld1x1_2},1.5,3.5,,8
107,{mdl.bld1x1:mdl.bld1x1:mdl.bld1x1_2},6.5,1.5,,8
121,{mdl.bld1x2:mdl.bld1x2:mdl.bld1x2_2},6.5,4,
123,mdlset.boats,5.5,0.95,0.75,2
123,mdlset.boats,5.5,2.05,0.25,2
123,mdlset.boats,5.5,2.95,0.75,2
123,mdlset.boats,5.5,4.05,0.25,2
123,mdlset.boats,3.5,2.95,0.75,2
123,mdlset.boats,3.5,4.05,0.25,2
123,mdlset.boats,5.5,4.95,0.75,2
123,mdlset.boats,5.5,6.05,0.25,2
124,mdlset.boats,2.5,0.95,0.75,2
124,mdlset.boats,2.5,2.05,0.25,2
124,mdlset.boats,2.5,2.95,0.75,2
124,mdlset.boats,2.5,4.05,0.25,2
124,mdlset.boats,4.5,2.95,0.75,2
124,mdlset.boats,4.5,4.05,0.25,2
124,mdlset.boats,2.5,4.95,0.75,2
124,mdlset.boats,2.5,6.05,0.25,2
109,mdl.bridge,4,2.5,
71,mdlset.cars,1.375,6,,1
71,mdlset.cars,3.375,6,,1
71,mdlset.cars,5.375,6,,1
71,mdlset.cars,2.375,2,0.5,1
71,mdlset.cars,4.375,2,0.5,1
71,mdlset.cars,6.375,2,0.5,1
69,mdlset.cars,6.5,1,,0.35
69,mdlset.cars,1.5,7,0.5,0.35
85,mdlset.cars,1,6.5,0.25,0.35
85,mdlset.cars,7,1.5,0.75,0.35
110,mdl.bld1x2_2,5,5.5,0.75,
110,mdlset.bld1x2,1.5,2,,3
110,mdlset.bld1x2,5,2.5,0.25,3
88,mdlset.houses,3.5,6.5,r,1
64,mdlset.boats,4,4,r,0.05
95,mdl.bld1x2_2,4.5,5.8,0.25,
104,mdl.radiotower,5,5.5,,5
111,mdl.stadium,4,3.5]]

scenes=[[name,plane,pt,pang,ct,cang
title,plane.cessna,{8871:-88:3056},{-0.01:-0.6596:0},{8863:-96:3040},{-0.035:-1.0494:0}
title1,plane.cessna,{11088:-2:6360},{0:0:0},{7674:-70:3917},{-0.04:-0.3798:0}
title2,plane.cessna,{7926:-121:2206},{-0.03:-0.9395:0},{7924:-119:2187},{-0.01:-0.9795:0}
title3,plane.do28,{4028:-492:5806},{-0.03:-0.8395:0},{4040:-510:5787},{-0.06:-0.8895:0}
title4,plane.cessna,{7035:-94:12664},{-0.01:-0.4997:0},{7079:-104:12693},{-0.02:-0.5997:0}
title5,plane.cessna,{5973:-2:13003},{0.01:-0.5697:0},{5951:-15:12995},{-0.02:-1.1794:0}
title6,plane.cessna,{5973:-2:13003},{0.01:-0.5697:0},{11047:-235:13155},{-0.04:-1.1394:0}
title7,plane.do28,{-7034:-79:19272},{0.03:-1.1794:0},{-7125:-44:19466},{0:-1.4092:0}
takeoff_menu,plane.cessna,{7759:-6:3589},{0.03:0.4997:0},{7746:-9:3602},{-0.01:-0.3898:0}
takeoff_intro,plane.cessna,{7760:-2:4058},{0:0.5:0},{7754:-5:4067},{-0.01:-0.4298:0}
taxi_menu,plane.cessna,{7852:-2:3795},{0:0.3798:0},{7876:-12:3802},{0:0.3398:0}
land_menu,plane.cessna,{7760:-8:3302},{0:0.9895:0},{7751:-5:3291},{0.03:0.9395:0}
lands_menu,plane.cessna,{7840:-77:2262},{0:0.1099:0},{7836:-74:2246},{0.01:0:0}
m1_menu,plane.cessna,{7759:-34:4448},{-0.02:0.4997:0},{7714:-74:4487},{-0.02:0.5597:0}
m1_intro,plane.cessna,{5968:-2:10466},{-0.02:0.4997:0},{5957:-10:10488},{0.01:0.5497:0}
crop_menu,plane.cessna,{11393:-8:12954},{0:0.02:0},{11379:-4:12978},{0.01:-0.3898:0}
crop_intro,plane.cessna,{11120:-98:12725},{-0.04:-0.1299:0},{11224:-70:12822},{-0.01:-0.1299:0}
drop_menu,plane.cessna,{15198:-235:2324},{0.01:0.7896:0},{15612:-10:2542},{0.05:0.3698:0}
drop_intro,plane.cessna,{11600:-2:6110},{0:0.5:0},{15378:-574:2346},{-0.2099:-0.1699:0}
cha_menu,plane.cessna,{11660:-64:15437},{-0.02:0.2499:0},{11690:-52:15396},{0.02:0.1499:0}
cha_intro,plane.cessna,{13904:-2:14117},{0:0:0},{11822:-178:15344},{-0.01:0.1999:0}
med_menu,plane.cessna,{3437:-32:6984},{-0.01:0.2499:0},{3458:-39:6974},{-0.01:0.1999:0}
med_intro,plane.cessna,{2878:-2:7003},{0.01:0.2499:0},{2361:-137:7199},{-0.02:-0.3698:0}
sc_menu,plane.cessna,{12926:-30:11065},{-0.01:-0.5197:-0.125},{12940:-35:11077},{-0.01:-0.6297:0}
sc_intro,plane.cessna,{14445:-20:8193},{0.02:-0.3098:0},{14425:-10:8221},{0.04:-0.3598:0}
land2_menu,plane.pitts,{7760:-8:3302},{0:0.9895:0},{7751:-5:3291},{0.03:0.9395:0}
lands2_menu,plane.pitts,{7840:-77:2262},{0:0.1099:0},{7836:-74:2246},{0.01:0:0}
do1_menu,plane.do28,{13864:-38:13891},{0.02:-0.5297:0},{13849:-35:13871},{0.05:-0.07:0}
do1_intro,plane.do28,{13903:-2:14818},{0:0.5:0},{13923:-20:14862},{0:-0.5397:0}
do2_menu,plane.do28,{9333:-24:2932},{0:0.7496:0},{9322:-2:2963},{0.07:-0.4198:0}
do2_intro,plane.do28,{8872:-141:2500},{-0.01:0.8595:0},{9114:-121:2699},{-0.01:0.8595:0}
pit1_menu,plane.pitts,{1907:-15:14394},{0.01:-0.9895:-0.15},{1918:-12:14376},{0.01:-0.8795:0}
pit1_intro,plane.pitts,{1907:-15:14394},{0.01:-0.9895:0},{2059:-240:13979},{-0.05:-1.899:0}
pit2_menu,plane.pitts,{5503:-33:11334},{0.03:0.03:-0.01},{5500:-33:11316},{0:0.01:0}
pit2_intro,plane.pitts,{5426:-24:10923},{0.01:-0.2898:0.1},{5437:-19:10904},{0.04:0.03:0}
airsh_menu,plane.pitts,{846:-15:15368},{0.01:0.01:0},{766:-70:15453},{0:-0.4098:0}
airsh_intro,plane.pitts,{846:-15:15368},{0.01:0.01:0},{337:-373:15617},{-0.04:-0.3498:0}]]

waypts=[[name,p,dlg,stop,maxv,maxh,maxd
takeoff_1,{7760:-1.25:4058},sET THE THROTTLE TO FULL.~tHEN ACCELERATE TO 55 KNOTS.,,,
takeoff_2,{7758:0:3694},pULL BACK TO RAISE THE NOSE~SLIGHTLY.~nOT TOO MUCH OR IT WILL~STALL!|lET YOUR SPEED REACH 75~KNOTS BEFORE CLIMBING MORE~STEEPLY.,,,
takeoff_3,{7748:-130:2156},,,,
taxi_1,{7852:-2:3795},uSE THE THROTTLE TO GET THE~PLANE MOVING.|kEEP THE SPEED UNDER 10~KNOTS AND USE THE RUDDER~CONTROLS TO TURN RIGHT~TOWARDS THE RUNWAY.,,,
taxi_2,{7773:0:3795},nOW TURN LEFT ONTO THE~RUNWAY.|uSE THE BRAKE TO STOP AT THE~RED WAYPOINT.,,,
taxi_3,{7760:0:3740},,true,,
land_1,{7760:-65:2500},tHE TRICK IS TO KEEP THE~SPEED AT 65 KNOTS BY~CONTROLLING THE PITCH.|aDD MORE THROTTLE IF YOU GET~TOO LOW OR LESS IF YOU GET~TOO HIGH.|tRY TO KEEP THE LANDING~LIGHT GREEN.,,,
land_2,{7760:-40:2820},,,,
land_3,{7760:-6:3310},tRY TO LEVEL OUT AT 10 FEET~ABOVE THE RUNWAY.,,,
land_4,{7760:-3:3500},sLOWLY DESCEND TO 5 FEET.,,,
land_5,{7760:-1.5:3650},nOW THROTTLE DOWN TO 0.|tRY TO FLY JUST ABOVE THE~RUNWAY FOR AS LONG AS~POSSIBLE.|aFTER LANDING APPLY THE~BRAKES TO STOP.,,,
land_6,{7760:0:3900},,true,,
lands_1,{7957:-75:2074},rEMEMBER~- 65 KNOTS~- kEEP IT GREEN~- lEVEL OUT AT 10 FEET~- dROP TO 5 FEET~- tHROTTLE TO 0|gOOD LUCK!,,,
lands2_1,{7957:-75:2074},tHE pITTS sPECIAL IS~A LITTLE FASTER THAN THE~cESSNA.|tRY TO APPROACH AT 78 KNOTS.,,,
lands_2,{7760:-65:2500},,,,
lands_3,{7760:-40:2820},,,,
lands_4,{7760:0:3900},,true,,
m1_1,{5968:-1.75:10466},cAREFUL!~tHIS IS A SHORTER RUNWAY SO~BE SURE TO ROTATE AS SOON AS~YOU HIT 55.,,,
m1_2,{6129:-186:6805},,,,
m1_3,{7600:-100:5623},,,,
m1_l,{7760:0:3650},,true,,
crop_1,{10200:-100:11800},,,,
crop_1a,{11134:-20:12100},,,,
crop_2,{11134:-15:13081},,,,
crop_3,{11136:-15:13210},,,70,100
crop_4,{11152:-15:13345},,,70,100
crop_5,{11133:-60:14400},tURN AROUND FOR THE SECOND~PASS.,,,
crop_6,{11227:-15:13353},,,,
crop_7,{11227:-15:13280},,,70,100
crop_8,{11220:-15:13176},,,70,100
crop_9,{13550:-100:12900},,,,
crop_10,{13900:-40:13600},,,,
crop_11,{13903:0:14554},,true,,
drop_1,{14509:-200:1682},bOMBS AWAY!,,,,50
drop_2,{15377:-150:2343},tHAT WAS THE LAST ONE.|lET'S LAND AT hIGH nUGGET.,,,,50
drop_3,{15697:-34:4008},,,,
drop_l,{15693:0:4831},,true,,
cha_1,{13615:-60:15188}
cha_2,{12464:-50:15362}
cha_3,{10970:-55:15513}
cha_4,{9305:-258:15359}
cha_5,{8289:-81:15572}
cha_5a,{7814:-46:16124}
cha_5b,{7163:-36:16147}
cha_6,{6918:-77:15810}
cha_7,{6278:-59:14956}
cha_8,{5956:-71:14262}
cha_l,{5967:0:12935},,true
med_1,{5200:-65:5514}
med_1a,{4454:-83:6770}
med_2,{4050:-43:6960},lAND ON THE HIGHWAY.|sTOP AT THE OTHER END NEAR~THE BUILDINGS.
med_3,{2830:0:7002},pATIENT IS ONBOARD!~tURN AROUND AND TAKE OFF.,true
med_4,{2857:0:6982}
med_5,{6090:-231:6279}
med_6,{7551:-75:5250}
med_l,{7760:-1:3580},,true,,
sc_1,{13690:-30:13033},,,,150
sc_2,{12962:-30:11188},,,,150
sc_3,{13466:-30:8317},,,,150
sc_4,{14144:-30:7488},tHAT'S THE LOW ALTITUDE~SECTION FINISHED.~tIME TO LAND AT hIGH nUGGET.,,,150
sc_5,{15599:-80:6800}
sc_6,{15652:-78:5748}
sc_l,{15692:0:4503},,true
do1_1,{13903:0:14818},yOU'LL NEED TO ROTATE AT 55~KNOTS.
do1_2,{13590:-159:12625}
do1_3,{12752:-154:11039}
do1_4,{11400:-179:8907},sTANDARD LANDING APPROACH.~aIM FOR 65 KNOTS.
do1_5,{11090:-62:7189}
do1_l,{11088:0:5888},,true
do2_0,{7759:0:4079},wHEN WE REACH THE STADIUM~THE GOAL IS TO FLY:~- lOWER THAN 100 FEET~- sLOWER THAN 55 KNOTS
do2_1,{8256:-67:2880}
do2_2,{9049:-26:2932},rEMEMBER:~- lOWER THAN 100 FEET~- sLOWER THAN 55 KNOTS
do2_3,{9279:-26:2932}
do2_4,{9405:-26:2932},,,55,100
do2_5,{9680:-55:3422},sWING AROUND FOR ANOTHER~PASS.
do2_6,{9342:-26:3449}
do2_7,{9342:-26:3018}
do2_8,{9342:-26:2843},,,55,100
do2_9,{8524:-100:2185}
do2_10,{7825:-75:2507}
do2_l,{7762:0:3787},,true
pit2_0,{5968:-1:10003},rEMEMBER!~sHORT RUNWAY!~rOTATE AS SOON AS YOU HIT~60 KNOTS.
pit2_1,{5901:-20:10768},,,,,50
pit2_2,{5603:-20:11165},,,,,50
pit2_3,{5481:-20:11452},,,,,50
pit2_4,{5097:-20:11653},,,,,50
pit2_5,{4924:-159:11634}
pit2_6,{4728:-20:11456},,,,,50
pit2_7,{4981:-20:11054},,,,,50
pit2_8,{5597:-20:10874},,,,,50
pit2_9,{5963:-20:10265},,,,,50
pit2_10,{6227:-20:9950},tIME TO SLOW DOWN AND GET~READY TO LAND.,,,,50
pit2_11,{6377:-65:9224}
pit2_12,{6050:-65:9296}
pit2_13,{5970:-16:9827}
pit2_l,{5970:0:10351},,true
airsh_0,{847:-1:14357},cAREFUL!~tHIS IS A SHORT RUNWAY!~rOTATE AS SOON AS YOU HIT~60 KNOTS.
airsh_1,{851:-10:15202},,,,,40
airsh_2,{845:-10:15486},,,,50,40
airsh_3,{993:-30:15708}
airsh_4,{1330:-10:15577},,,,,50
airsh_5,{1439:-10:15386},,,,,50
airsh_6,{914:-10:15281},,,,,40
airsh_7,{829:-10:15282},,,,50,40
airsh_8,{595:-176:15307}
airsh_9,{636:-47:15133}
airsh_10,{845:-10:15175},,,,,40
airsh_11,{920:-30:15540},sHOW'S OVER FOLKS!~tIME TO LAND.,,,,40
airsh_12,{838:-39:15275}
airsh_13,{846:-8:14861}
airsh_l,{846:-0:14403},,true]]

missions=[[name,stars,desc,plane,flg,menuscene,introscene,p,ang,waypts,dlg,th,fl,tr,v
takeoff,0,tAKING oFF,plane.cessna,0b010101,scene.takeoff_menu,scene.takeoff_intro,{7760:-1.25:4058},{0:0.5:0},{wp.takeoff_1:wp.takeoff_2:wp.takeoff_3},tAKING OFF IS EASY. jUST~DON'T STALL!,,,,
taxi,2,tAXIING,plane.cessna,0b000101,scene.taxi_menu,scene.taxi_menu,{7852:-1.25:3795},{0:0.3798:0},{wp.taxi_1:wp.taxi_2:wp.taxi_3},tHE KEY TO TAXIING IS NOT TO~GO TOO FAST!,,,,
land,4,lANDING,plane.cessna,0b001011,scene.land_menu,scene.land_menu,{7760:-65:2500},{-0.01:0:0},{wp.land_1:wp.land_2:wp.land_3:wp.land_4:wp.land_5:wp.land_6},oKAY WE'RE GONNA LAND THIS~PLANE!,0.6,0.667,-0.0155,{0:-1:32}
lands,7,sOLO lANDING,plane.cessna,0b001011,scene.lands_menu,scene.land_menu,{7957:-75:2074},{0:0.1099:0},{wp.lands_1:wp.lands_2:wp.lands_3:wp.lands_4},rEADY TO TRY SOLO?,0.6,0.667,-0.0155,{-22:-1:28}
m1,9,gROCERY tROLLEY,plane.cessna,0b001011,scene.m1_menu,scene.m1_intro,{5968:-1.25:10466},{0:0.5:0},{wp.m1_1:wp.m1_2:wp.m1_3:wp.m1_l},a SHIPMENT OF usb CABLES~JUST ARRIVED AT sPUDSY.|fLY IT OVER TO eASY mOT SO~THEY CAN RESTOCK THE GROCERY~STORES.,,,,
drop,12,aIR dROP,plane.cessna,0b00101001,scene.drop_menu,scene.drop_intro,{11600:-1.25:6110},{0:0.5:0},{wp.drop_1:wp.drop_2:wp.drop_3:wp.drop_l},bINGLE HAS RUN OUT OF~CHEESEBURGERS!~tIME FOR AN AIR DROP.|aLL YOU HAVE TO DO IS FLY~OVER THE TOP - i'LL TOSS~THEM OUT THE DOOR!,,,,
crop,12,cROP dUSTING,plane.cessna,0b11000001,scene.crop_menu,scene.crop_intro,{5969:-1.25:12810},{0:0:0},{wp.crop_1:wp.crop_1a:wp.crop_2:wp.crop_3:wp.crop_4:wp.crop_5:wp.crop_6:wp.crop_7:wp.crop_8:wp.crop_9:wp.crop_10:wp.crop_11},wILSON'S FARM HAS BOOKED~A CROP DUSTING IN hIBBLE~bAY.|yOU'LL NEED TO FLY LOW AND~SLOW OVER THE FARM.~nO HIGHER THAN 100 FEET.~nO FASTER THAN 70 KNOTS.|bE SURE NOT TO STALL!,,,,
lands2,15,pITTS sPECIAL lANDING,plane.pitts,0b001011,scene.lands2_menu,scene.land2_menu,{7957:-75:2074},{0:0.1099:0},{wp.lands2_1:wp.lands_2:wp.lands_3:wp.lands_4},rEADY TO LAND A pITTS sPECIAL?,0.6,0,0.0626,{-22:-1:28}
chart,19,cHARTER fLIGHT,plane.cessna,0b000011011,scene.cha_menu,scene.cha_intro,{13904:-1.25:14117},{0:0:0},{wp.cha_1:wp.cha_2:wp.cha_3:wp.cha_4:wp.cha_5:wp.cha_5a:wp.cha_5b:wp.cha_6:wp.cha_7:wp.cha_8:wp.cha_l},tOURISTS HAVE BOOKED A~CHARTER FLIGHT OVER hIBBLE~AND cHORTLEBATCH.|tIME TO SHOW THEM THE~SIGHTS!,,,,
pit2,22,pITTS sPECIAL pLAYGROUND,plane.pitts,0b000100101,scene.pit2_menu,scene.pit2_intro,{5968:-1:10003},{0:0:0},{wp.pit2_0:wp.pit2_1:wp.pit2_2:wp.pit2_3:wp.pit2_4:wp.pit2_5:wp.pit2_6:wp.pit2_7:wp.pit2_8:wp.pit2_9:wp.pit2_10:wp.pit2_11:wp.pit2_12:wp.pit2_13:wp.pit2_l},fANCY A BIT OF LOW LEVEL~FLYING?|lET'S TAKE THE NEW pITTS~sPECIAL OUT FOR A SPIN~AROUND sPUDSY AND cHIPSY.
scenic,22,sCENIC fLIGHT,plane.cessna,0b001010001,scene.sc_menu,scene.sc_intro,{13904:-1.25:14818},{0:0.5:0},{wp.sc_1:wp.sc_2:wp.sc_3:wp.sc_4:wp.sc_5:wp.sc_6:wp.sc_l},tHRILL SEEKERS HAVE BOOKED A~LOW ALTITUDE CHARTER FLIGHT~OVER qUIETREE.|tRY TO STAY LOWER THAN 150~FEET!,,,,
do1,25,dO28 dELIVERY,plane.do28,0b000000111,scene.do1_menu,scene.do1_intro,{13903:-2:14818},{0:0.5:0},{wp.do1_1:wp.do1_2:wp.do1_3:wp.do1_4:wp.do1_5:wp.do1_l},bOB's aPPLIANCES HAS~PRODUCED A LARGE BATCH OF~TOASTERS THAT NEED~DELIVERING TO eAST mOT.|wE'LL NEED THE dORNIER dO28 FOR THIS ONE.~iT'S A BIT LARGER BUT i'M~SURE YOU'LL MANAGE.
med,30,mEDICAL eMERGENCY,plane.cessna,0b000001101,scene.med_menu,scene.med_intro,{5200:-1.25:4372},{0:0:0},{wp.med_1:wp.med_1a:wp.med_2:wp.med_3:wp.med_4:wp.med_5:wp.med_6:wp.med_l},tHERE'S BEEN A MEDICAL~EMERGENCY AT pICO bAY!|tHEY CAN'T GET THE PATIENT~TO THE AIRFIELD SO YOU'LL~NEED TO LAND ON THE HIGHWAY~TO PICK THEM UP.|tHEN FLY THEM OVER TO~eASTMOT FOR TREATMENT.,,,,
airshow,32,aIR sHOW,plane.pitts,0b001100011,scene.airsh_menu,scene.airsh_intro,{847:-1:14357},{0:0:0},{wp.airsh_0:wp.airsh_1:wp.airsh_2:wp.airsh_3:wp.airsh_4:wp.airsh_5:wp.airsh_6:wp.airsh_7:wp.airsh_8:wp.airsh_9:wp.airsh_10:wp.airsh_11:wp.airsh_12:wp.airsh_13:wp.airsh_l},sPLOTTLE BAY CAN BE A BIT~QUIET SOMETIMES.|sO WE'RE GOING TO PUT ON AN~AIRSHOW!|sHOW THEM WHAT YOU CAN DO!
do2,36,gO sPORTS tEAM!,plane.do28,0b11000011,scene.do2_menu,scene.do2_intro,{7759:-2:4079},{0:0.5:0},{wp.do2_0:wp.do2_1:wp.do2_2:wp.do2_3:wp.do2_4:wp.do2_5:wp.do2_6:wp.do2_7:wp.do2_8:wp.do2_9:wp.do2_10:wp.do2_l},gOOD NEWS!|wE'VE BEEN HIRED TO FLY A~LARGE PLANE OVER A PACKED~STADIUM AT JUST OVER STALL~SPEED.|wHAT COULD POSSIBLY GO~WRONG?]]

function storedatastring(s)
 poke2(addr,#s) addr+=2
 storestring(s)
end

function storedata()
	storedatastring(buildings)
	storedatastring(scenes)
	storedatastring(waypts)
	storedatastring(missions)
end

-->8
-- main
function _init()
 cls()
 print("lOADING...",44,61,1)
 flip()
	launchgame()
end

function launchgame()

 -- upload content into high memory
	addr=0x8000
	storemodels()
	storedata()

	-- load main game cart	
	load"#mot_airpicogame"
end
__gfx__
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00700700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00077000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00077000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00700700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
