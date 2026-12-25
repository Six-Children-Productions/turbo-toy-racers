#Requires -Version 5.1
# Offline reconstruction into a new sibling folder. Never installs or starts a game.
[CmdletBinding()]
param([Parameter(Mandatory=$true)][string] $BaseRoot)
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
# Only three files are reconstructed. The base location is opened read-only.
# Run this from a new local folder outside the game after checking the script checksum.
$ExpectedCount = 676
$ExpectedGlobalBytes = 1697604
$BaseHash = '204101f0f2f8b39111f7cf2c3406b61edfffc66a77e4b5ee822f447ca1065947'
$CompositeHash = 'f819baea488cb3a6fff92899b20387864e47574e3009cf50826c59b42a946a19'
$DataFolder = 'TurboToyRacers_Data'
$DllName = 'TurboToyRacers_Data/Managed/Assembly-CSharp.dll'
$InfoName = 'TurboToyRacers_Data/app.info'
$GlobalName = 'TurboToyRacers_Data/globalgamemanagers'
$Inputs = @(
    @{Name='Asset and Audio Credits.txt'; Size=2088L; Hash='da4a24fa90b8c76dbe2ee3c8783b2346e83d7a0dbedf673d0e44c4f172dfaa20'}
    @{Name='D3D12/D3D12Core.dll'; Size=4725304L; Hash='625bd40005b1c3708695d5256ecf230d278e6b8edba5a88af70f3d91324f3052'}
    @{Name='Kenney Voice License.txt'; Size=486L; Hash='57d021b53ab176ba287ee0e32abe3a31df86a2449715bf437789cf9779cc1d4e'}
    @{Name='MonoBleedingEdge/EmbedRuntime/MonoPosixHelper.dll'; Size=611248L; Hash='227983cb6ea18d9d114b7581c0d26e42d3e1175cf1d7793cf1bfa181995aeff5'}
    @{Name='MonoBleedingEdge/EmbedRuntime/mono-2.0-bdwgc.dll'; Size=7831464L; Hash='0c2b29e9cd93aa6e086d0b4cf49783c4b3434f20c0f4ba098a270f6456addc16'}
    @{Name='MonoBleedingEdge/etc/mono/2.0/Browsers/Compat.browser'; Size=1605L; Hash='8a1082057ac5681dcd4e9c227ed7fb8eb42ac1618963b5de3b65739dd77e2741'}
    @{Name='MonoBleedingEdge/etc/mono/2.0/DefaultWsdlHelpGenerator.aspx'; Size=60575L; Hash='751861040b69ea63a3827507b7c8da9c7f549dc181c1c8af4b7ca78cc97d710a'}
    @{Name='MonoBleedingEdge/etc/mono/2.0/machine.config'; Size=29066L; Hash='e91782a27fa39fc6c1d6ee8b08529f5d35052310d0006034b878eb04b8f2af30'}
    @{Name='MonoBleedingEdge/etc/mono/2.0/settings.map'; Size=2622L; Hash='49c6160f9d54af4270a3b4e997fc4a8301f79b9e2070118fa46ddbcbbc44f9a2'}
    @{Name='MonoBleedingEdge/etc/mono/2.0/web.config'; Size=11635L; Hash='cf2b54339e069b9e42f7d6795eecbf562c50c1011f4ca8f65f578fe52d97ff92'}
    @{Name='MonoBleedingEdge/etc/mono/4.0/Browsers/Compat.browser'; Size=1605L; Hash='8a1082057ac5681dcd4e9c227ed7fb8eb42ac1618963b5de3b65739dd77e2741'}
    @{Name='MonoBleedingEdge/etc/mono/4.0/DefaultWsdlHelpGenerator.aspx'; Size=60575L; Hash='751861040b69ea63a3827507b7c8da9c7f549dc181c1c8af4b7ca78cc97d710a'}
    @{Name='MonoBleedingEdge/etc/mono/4.0/machine.config'; Size=33598L; Hash='e60aec2c5115d65b3acb3c55ea21576dbd770f579166c017125571e46ae560ed'}
    @{Name='MonoBleedingEdge/etc/mono/4.0/settings.map'; Size=2622L; Hash='ce1db1ad8a9512073164e3eccdc193f7eda036e1a9733caec4635de21b2865c8'}
    @{Name='MonoBleedingEdge/etc/mono/4.0/web.config'; Size=18802L; Hash='e38bb8cc68fe5b4edecdfd288d094b9e8ced7629039b2a347682aba0d8bd7492'}
    @{Name='MonoBleedingEdge/etc/mono/4.5/Browsers/Compat.browser'; Size=1605L; Hash='8a1082057ac5681dcd4e9c227ed7fb8eb42ac1618963b5de3b65739dd77e2741'}
    @{Name='MonoBleedingEdge/etc/mono/4.5/DefaultWsdlHelpGenerator.aspx'; Size=60575L; Hash='751861040b69ea63a3827507b7c8da9c7f549dc181c1c8af4b7ca78cc97d710a'}
    @{Name='MonoBleedingEdge/etc/mono/4.5/machine.config'; Size=34056L; Hash='ee950004b576fb28dc85f4b0435ed04bf96612de2e8b53be84d07afe85a0de6c'}
    @{Name='MonoBleedingEdge/etc/mono/4.5/settings.map'; Size=2622L; Hash='ce1db1ad8a9512073164e3eccdc193f7eda036e1a9733caec4635de21b2865c8'}
    @{Name='MonoBleedingEdge/etc/mono/4.5/web.config'; Size=18811L; Hash='c4cbddd4fd9347b58cc5a72b36dc4ba1ad2bb699e65869d05cd3fb9865f0d824'}
    @{Name='MonoBleedingEdge/etc/mono/browscap.ini'; Size=311984L; Hash='4ddd50f31fb968f30bedefc253a46dc3f2890192d05cdaa9e0a64a056eee807e'}
    @{Name='MonoBleedingEdge/etc/mono/config'; Size=3815L; Hash='5776169973a26a387b8b3e5c0f2301a7ab9a6dd7c7d3efa22a96abc47fbf8662'}
    @{Name='MonoBleedingEdge/etc/mono/mconfig/config.xml'; Size=25817L; Hash='0c56e34c69124510fa8c19e7b4c2ca6c1c4ff460ae19f798dd0ca035809e396d'}
    @{Name='Newtonsoft Third Party Notices.txt'; Size=4719L; Hash='f07d2ea4af53fd1c9800b345bb4fbfa3ab0181d8c87625d6c265cd65142df097'}
    @{Name='Newtonsoft Unity Package License.txt'; Size=481L; Hash='a5177bfecfea04d225e4a26a631db86721a03b4080350867847e71dc26b44f85'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.Antiforgery.dll'; Size=120616L; Hash='f417fe903c5fef3ad36cc6e9d73e5e4b9fbcb1bb855c7490aed7de60316419f0'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.App-LICENSE.TXT'; Size=1139L; Hash='d7a68596ab69b06f51ca278a6545148e4269a9381c26d597c13df5d88e08cf5b'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.App-THIRD-PARTY-NOTICES.TXT'; Size=56748L; Hash='307d014f65d8482314f1400ddeae7a0cbabb96c2207bcc77f6233cc10588e5d9'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.Authentication.Abstractions.dll'; Size=67408L; Hash='62bfde62231404dc637ce47d5cec6deee338824efffa03a8dde907d8d049ad60'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.Authentication.BearerToken.dll'; Size=71504L; Hash='02ff8274770af515792d3cc5b129092787d9ba3b2d999ba187be9971b2b82eaa'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.Authentication.Cookies.dll'; Size=116520L; Hash='76bda5478425897628c1a29a22a82056fa13b6cd756a47389de9cda4fcf59a36'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.Authentication.Core.dll'; Size=116520L; Hash='874392660a182a29ad1b5a22e9639293ac327ee9f5e989b8f5d9c87b7cd845f5'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.Authentication.OAuth.dll'; Size=100136L; Hash='736a5cbde674eae6973cfb12ec02d5bdbeddfeb9fd6fa4f544a8da495563e77a'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.Authentication.dll'; Size=153384L; Hash='73104deede0ab682e457e393832a9ed0fe25153349c974961f5a370f2ae2ad14'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.Authorization.Policy.dll'; Size=75600L; Hash='4a32fa113253f5d6e999ee96a59e2d147cf712c6a3cab29622f7adcb3da64f40'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.Authorization.dll'; Size=116520L; Hash='b41d6f875d0b1a99179fa65a1c5f92b2d2066047e681706b65906c2dbc23f413'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.Components.Authorization.dll'; Size=63312L; Hash='650717382403fe55378ee0062f40b5d9b093daaea4c398cdfac92b3ef2bc669d'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.Components.Endpoints.dll'; Size=706384L; Hash='6484fdff68008ed2841a6b9f769c6fdb31aee77734131907007e6d601e3795bc'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.Components.Forms.dll'; Size=104232L; Hash='d722a16bf0053741129ec60697b0b7502a178e0d01ccbe98c252046b189e18eb'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.Components.Server.dll'; Size=927528L; Hash='47bf8fb986982ac477ca6b4782d1ffd11a9c83294fce9fd9cd4e1d70b53120b7'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.Components.Web.dll'; Size=423720L; Hash='c7bfc2c74881b23586c743b7c9963a7bd69906b6d79d52525f2b3ac2fed382db'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.Components.dll'; Size=952104L; Hash='2030bb3a0d8d8fb76084ad4dbc3e31f372078d8111dd1fec6ae9c0ce23c583d7'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.Connections.Abstractions.dll'; Size=71464L; Hash='50e62c202b6eef678f763d0a96588a1ae4f8040594c06e9934992518bea63eb1'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.CookiePolicy.dll'; Size=55080L; Hash='ae4ad095bc6d74b4441c06c17d7b59ad21efb540f84452a15eaa6dc8d8ba82f3'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.Cors.dll'; Size=91944L; Hash='9fb130ef9b9ea9101a2dec73bdc518add30a1d8e7d8a5d6d2596a6e18e7ec1b8'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.Cryptography.Internal.dll'; Size=108328L; Hash='c9502c62d7f045da855d64acecabd0dd079869ec6323384468b831e33b13df82'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.Cryptography.KeyDerivation.dll'; Size=46888L; Hash='35beb19fa0106cd99f884fd80fb972cc3cbd02a8cef67b3cb1bb67c61a765e29'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.DataProtection.Abstractions.dll'; Size=50984L; Hash='3ee8801c29a292734945b38dcdb8a2e4483a5bbe4f74545093830ab55c843c0e'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.DataProtection.Extensions.dll'; Size=46928L; Hash='a66d9b8ef346ef2652200f81a3565154c3bba1875d5f9ffc9fa15d4ae1c36cbb'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.DataProtection.dll'; Size=456488L; Hash='913e251bcea27044f76c39be087f03721346a13d44dcf4a1dc34a19c22ae28fe'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.Diagnostics.Abstractions.dll'; Size=34640L; Hash='979242dcd88eeed2d08743cfb8af8fa9fa352033d3475079d7fd49f095fadd1b'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.Diagnostics.HealthChecks.dll'; Size=50984L; Hash='4f2af7ac899a7721425746ff8ffb08e91eedb6d9de67c779d2220597dc4844c2'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.Diagnostics.dll'; Size=464680L; Hash='de3248d54fee1e2873b3a2571a4b08b36c60805bb6eef976199b34ce636c9639'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.HostFiltering.dll'; Size=51024L; Hash='f611ece92c3026f3a4c1d18024c0fa704db9718946c441003535bcd5e3dc1b74'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.Hosting.Abstractions.dll'; Size=46928L; Hash='50eea9716964d7dfd8b30a286fe577da612cf567eceacf11e248f01d85a7333f'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.Hosting.Server.Abstractions.dll'; Size=26408L; Hash='9778d4dfe9956524d4bbc229d52e1de81cdca5f1dfed8a666ff8edbf9941f20f'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.Hosting.dll'; Size=477008L; Hash='917814acfe6637034ad97a7ec6e5716385f9a662b82d7561017dcc410ba31630'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.Html.Abstractions.dll'; Size=42792L; Hash='b5387e43b43e7873261cc2ce686a6f921bb198d2f3ddb3fb3a851ce9930ad9e8'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.Http.Abstractions.dll'; Size=325416L; Hash='1fae7aa024a039a404141ec7846a016e271fd9b8bc53960cb1b17a33ffbc1a89'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.Http.Connections.Common.dll'; Size=55080L; Hash='c29ea49777f9e881ad7a8fd675e960d9f95f24c31b08a58272c11ed0a5c677c8'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.Http.Connections.dll'; Size=321320L; Hash='602b709781f61ea25d2f4632b0f2c77283f500b443e9ea311f1336bc97822268'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.Http.Extensions.dll'; Size=739112L; Hash='76a2df901a0031491e8c1e663729117081f165578e7b4617f2a20eaf092d6808'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.Http.Features.dll'; Size=71504L; Hash='d3714725c1f38d791d93c4ce23296747051e6dfdb3ceea453b32408116390d2f'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.Http.Results.dll'; Size=280360L; Hash='3465398233e090aac6842bdb9272c836f4aaa39048444280ef05fa71362c9e92'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.Http.dll'; Size=300840L; Hash='32f6a181eb790eae12d0bbb0d31db74c4abe5841c16f7a1040e8f64ee96fd103'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.HttpLogging.dll'; Size=202536L; Hash='36fd6ac22f38cad83cde2141794bcb6f72b40c1d273a807b8f0e3aca15721304'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.HttpOverrides.dll'; Size=87848L; Hash='52312857bc3ff2dbb4df1a006dcfa0c3c2a4302887a24e6f889d5ffe24a5a3a0'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.HttpsPolicy.dll'; Size=50984L; Hash='110145daee3b763c2141cb4ed299722c23f83db7f22c34fac3b0222e0d1d2928'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.Identity.dll'; Size=1001256L; Hash='911cd530e60fcc80750985e259bde733b59c6198733b24e43a6752b6481738cc'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.Localization.Routing.dll'; Size=30504L; Hash='4e3d6145e6169a165388800b13aa0a9d656f666c73d4326f47f882817f05c4e4'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.Localization.dll'; Size=67368L; Hash='b2582393a0b4885dead8d8cd3a92149355fbcbf2960c7895bb49bfc2f4f59482'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.Metadata.dll'; Size=16208L; Hash='99c572500931b719c44a38a8b9bdc7c67cc85d6d3426737f20d4b3b3496d82f3'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.Mvc.Abstractions.dll'; Size=268072L; Hash='f53787e278fdd13e7755214f3d24082f4b8a9313e72f4a0966ed9ea7a18b1457'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.Mvc.ApiExplorer.dll'; Size=137000L; Hash='4807ac9cf2783691dc0d0773a8ee8c3e677af291927f6127ab3995fe73c1741e'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.Mvc.Core.dll'; Size=1931088L; Hash='1356da94b4d872025f64fd7e788e3065bf149a9edb920c892e331cad3dbaa4b6'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.Mvc.Cors.dll'; Size=50984L; Hash='88d6633b8bc7bffa3d0bacceb608d10fe972a52d0c494a4ef7d9fadeaf97eafd'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.Mvc.DataAnnotations.dll'; Size=104272L; Hash='bb03c333a404d742626ba11cb32039857c694139ba638a9e9ea713b6559eee9a'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.Mvc.Formatters.Json.dll'; Size=15656L; Hash='ff5737b57d2aa0962d7f5ab18b03707da7d6bcdb047c85fe567d35f7e0935444'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.Mvc.Formatters.Xml.dll'; Size=116560L; Hash='73f876621a230e2bc76c0611f45e921fd75e89ccdde7f63a46cd017b7efa8f45'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.Mvc.Localization.dll'; Size=50984L; Hash='817e6d5a8337e686cc4277176a1902d638fa6ee1958880b71eaa1a0b36d75173'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.Mvc.Razor.dll'; Size=239400L; Hash='f34e1ebb50fd360586d0ef28af06429df4eea42f8ab7ca1a04ba3a082cbd5478'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.Mvc.RazorPages.dll'; Size=448296L; Hash='521e78b18bb474a3b6cb6ccabd6b48fdfc94048bf87c1555f427571dc9b0d353'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.Mvc.TagHelpers.dll'; Size=284456L; Hash='dc3f1bb01059cc9096259943a1c7ccd72b9298fadb3a81390dd76830f173b737'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.Mvc.ViewFeatures.dll'; Size=726864L; Hash='4da923fa312615a49de69d655dff3b8227ed76116c42d02d33b28dca8b84cc03'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.Mvc.dll'; Size=42832L; Hash='a6c2e38221b2ee6f09adfc561613ef4370fdb46502720c695660c42a5671de9c'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.OutputCaching.dll'; Size=251728L; Hash='88c8dc020aa6741157855a83187bd85bf782c8dc1d6294b65d908b3850f6a8ff'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.RateLimiting.dll'; Size=108368L; Hash='92c6c0cf45bef5578c18dcfdc804b9a942efc2e360ec4182c97e75b2ecfff282'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.Razor.Runtime.dll'; Size=75600L; Hash='4f0eb5dfcc89ab1169a87a86f6379f0370907e6ebdea0de3e700aa68b9a0eec2'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.Razor.dll'; Size=67368L; Hash='1c7d05cf15cdd03879131a5769861c2632faef8b47861e78ccdeebcd9060afdd'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.RequestDecompression.dll'; Size=51024L; Hash='82473fd2a7c27ab0e2f589697547386c582d2169258281a0d0edec65eb7c3c81'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.ResponseCaching.Abstractions.dll'; Size=16168L; Hash='2f470d29afd6a575555150ef5bdc532d6c6a3f07b337b812878a1bed66ec5ec9'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.ResponseCaching.dll'; Size=149328L; Hash='9d373290ed9025e7cff722a49adad7f7b0e9eb16325e42100e4a79f3dc64d82d'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.ResponseCompression.dll'; Size=79656L; Hash='a6e64b82f82310844430d0d932270df7eefb4f32638a70aaf7ed8cbddf87c3af'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.Rewrite.dll'; Size=214864L; Hash='89d48414bfd147027f0826e47b2ff28927464c59e37806c32249b7c3a4c90d46'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.Routing.Abstractions.dll'; Size=59176L; Hash='ea601c608e0e51ba51136f7755af4eb6b47099cd1c41710faae2f8b096b63194'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.Routing.dll'; Size=861992L; Hash='69c76fd9e5cac492d689bc0aad3ae3de047ee4f0c4261f43446d53e8e14fcb16'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.Server.HttpSys.dll'; Size=816936L; Hash='402f2c60646e1145f45aaad978674eb141a6875c91d474b431c4339d554250fd'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.Server.IIS.dll'; Size=673576L; Hash='00299f6b4354341aa069aa993993be017296c4196d7b2211b822b73558f6e5f1'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.Server.IISIntegration.dll'; Size=50984L; Hash='e0d3536a9033a48b7d0c4c8695e838c4e7c618eac6436ff454070f5a74296c40'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.Server.Kestrel.Core.dll'; Size=2344744L; Hash='62b5ab79f5f896235e4068039450a15a7bcdb5bb4eb73f2f6bdf5a787d4cc239'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.Server.Kestrel.Transport.NamedPipes.dll'; Size=157480L; Hash='7ad9ac5286296e71f63d139dc2c4cffd66577874f21aaf0cadf0320ae7a03771'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.Server.Kestrel.Transport.Quic.dll'; Size=247632L; Hash='6a6919a866b014e392b18bb0f1bf26ae9ed51a063c77ed584a06cf4a2ab591de'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.Server.Kestrel.Transport.Sockets.dll'; Size=137000L; Hash='14bb84ef188ffa3d9a40799b04eda941184ab89bc001ef59c03debd8922ed139'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.Server.Kestrel.dll'; Size=34600L; Hash='f0de796d9d6b05c0f3ce877c2288f836a3f1dd5b5a374babc2af3deda73e94b7'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.Session.dll'; Size=87848L; Hash='9bdb8bfd19aa2483a758840036cc96cca263e506fbb84ccbcd8e1783e15b140e'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.SignalR.Common.dll'; Size=87848L; Hash='5cb4b0d29df4d1162de0a4fa3164cc930f221e7c7fb68f4f35efd40bffa45088'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.SignalR.Core.dll'; Size=530256L; Hash='2f059fa8c083f86dc97c91ebaa35cb0cc9ca71fca952255a9e6e622fd6469121'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.SignalR.Protocols.Json.dll'; Size=83792L; Hash='0d603d40218129a45f6dab1b50f019bdaa345d2ebd4acd2a93fc2d0f32769d94'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.SignalR.dll'; Size=38696L; Hash='d004216961d6f695344dfb797c494008f75371d5ea95a6f928f8c6be910ca0f7'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.StaticAssets.dll'; Size=194384L; Hash='1effdbf6f5f1be2cff2f22e62bc967c1d02b565ef585ed10f893a9660bb2b4a3'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.StaticFiles.dll'; Size=161616L; Hash='8a1d25ea401eb4d608732667afd5a88987c4366660d9fda1b07a980c222db069'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.WebSockets.dll'; Size=79656L; Hash='9223f23711bab429cb4a09f2bedf1845acf44d963279235774782cfb6ae20340'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.WebUtilities.dll'; Size=251688L; Hash='ee33396c44e552d8623c15e79bb033fdb63281597222575624256fd90213c7cd'}
    @{Name='PrivateRelay/Microsoft.AspNetCore.dll'; Size=116520L; Hash='3bfd8a9ad4aa79e4cf809fab1cf133e0ceb43c89e80dc6eff47405f27cbf779f'}
    @{Name='PrivateRelay/Microsoft.CSharp.dll'; Size=980776L; Hash='2000912f2fc52e0c64ed893d79f4e7b143502540fb7170b5ae5fcea7099ba431'}
    @{Name='PrivateRelay/Microsoft.DiaSymReader.Native.amd64.dll'; Size=2377016L; Hash='70e4b89978ce57ef87b28f4921f3140c383b04aa96e7f3bdb3c4ebb898fd8a72'}
    @{Name='PrivateRelay/Microsoft.Extensions.Caching.Abstractions.dll'; Size=75560L; Hash='d6c5e46c7c43834235abbbcb9767756f8e210f0fcc4b92137c57a2aa83b81b2e'}
    @{Name='PrivateRelay/Microsoft.Extensions.Caching.Memory.dll'; Size=100136L; Hash='50df53585dac029895a6d50a32212424aafbae87b9cc20ac0af5338677492983'}
    @{Name='PrivateRelay/Microsoft.Extensions.Configuration.Abstractions.dll'; Size=46888L; Hash='63a89b1becd68c2f5051df9c042b46bdf41fba72393bb1ef29b52b701b155c31'}
    @{Name='PrivateRelay/Microsoft.Extensions.Configuration.Binder.dll'; Size=87848L; Hash='26064491ae0cfb2dad631e672f6307a1a6659faeab3275b16b3f2b029841389e'}
    @{Name='PrivateRelay/Microsoft.Extensions.Configuration.CommandLine.dll'; Size=46928L; Hash='df0e50837bac953ea298507e4e251b64130abaee8a7d2b045810cb66c56aaeef'}
    @{Name='PrivateRelay/Microsoft.Extensions.Configuration.EnvironmentVariables.dll'; Size=42832L; Hash='f44e7a938bb4417e29925aa15dc121ac714157384819bc22e75f7af2e2779230'}
    @{Name='PrivateRelay/Microsoft.Extensions.Configuration.FileExtensions.dll'; Size=50984L; Hash='07b4726e83356d65ddc922ea4cf10da10b90dc8c074b845483786e840b47c17d'}
    @{Name='PrivateRelay/Microsoft.Extensions.Configuration.Ini.dll'; Size=46888L; Hash='2bc0d603201d4ede980d15a4d817233f7fa7edc6109b2f8448203d0a0b4c5d3e'}
    @{Name='PrivateRelay/Microsoft.Extensions.Configuration.Json.dll'; Size=50984L; Hash='49b6f5405bd45624edd3dd1286e82ccf7265eb5ed3befaa38902194395eff743'}
    @{Name='PrivateRelay/Microsoft.Extensions.Configuration.KeyPerFile.dll'; Size=38736L; Hash='1ac08e16c3fa84c1e3f9328eb2b150ce3bb93e17be423bfb89f10511623e5694'}
    @{Name='PrivateRelay/Microsoft.Extensions.Configuration.UserSecrets.dll'; Size=46888L; Hash='c41b46a33b97ecb715d9294763e335e65f277bd5217ff3a1222633313fc4e2d1'}
    @{Name='PrivateRelay/Microsoft.Extensions.Configuration.Xml.dll'; Size=63272L; Hash='8ffe68c3bb20c06ea4fc4ff329662398e7c0222dd47a4c550d2d4329dde9e64c'}
    @{Name='PrivateRelay/Microsoft.Extensions.Configuration.dll'; Size=91944L; Hash='b8fb3cee77f703ab623826f5585a9acecfbbd186b98e1912353784b0aa994fb6'}
    @{Name='PrivateRelay/Microsoft.Extensions.DependencyInjection.Abstractions.dll'; Size=141096L; Hash='0e2feec8beaa131967d1f0d70684500183227d1ef58c617b8fadb793c3387e93'}
    @{Name='PrivateRelay/Microsoft.Extensions.DependencyInjection.dll'; Size=227152L; Hash='6424c0b19a1cef1977db79eee164dcaeb3cba6abdaa583d6f5ff6413f7f7244a'}
    @{Name='PrivateRelay/Microsoft.Extensions.Diagnostics.Abstractions.dll'; Size=50984L; Hash='d99f6143691e8a409b4857bd65829189465c71ad7ef5dff0e63a36c9f8fae002'}
    @{Name='PrivateRelay/Microsoft.Extensions.Diagnostics.HealthChecks.Abstractions.dll'; Size=42792L; Hash='3df995e75029f967a5fc9b30523c0655fc70682495a2cb08e15a7aaaaee5a6af'}
    @{Name='PrivateRelay/Microsoft.Extensions.Diagnostics.HealthChecks.dll'; Size=108328L; Hash='1277a4a2879f8b7537f25e986fb6806c6cc074c07dbcbe98dacd0c02280478c6'}
    @{Name='PrivateRelay/Microsoft.Extensions.Diagnostics.dll'; Size=71464L; Hash='f2da53517fbd33cf08738dc8a439a3ba662b394fd8328d73107da635bc446f30'}
    @{Name='PrivateRelay/Microsoft.Extensions.Features.dll'; Size=46928L; Hash='9a37af53f48d4cbcafd3de646c60cdc5d142a95b49de1f82aade1a919c4aecff'}
    @{Name='PrivateRelay/Microsoft.Extensions.FileProviders.Abstractions.dll'; Size=38696L; Hash='f39acfb26fe3c3c977283e5efda4f0406418d58f446cfc0d4b1a843777a10651'}
    @{Name='PrivateRelay/Microsoft.Extensions.FileProviders.Composite.dll'; Size=34640L; Hash='121741c7d06cfb30476e5b35c51e253cc52a5a8eb8df491b966b952abdf8cd57'}
    @{Name='PrivateRelay/Microsoft.Extensions.FileProviders.Embedded.dll'; Size=71504L; Hash='e38f74e6126b082fa2f245bf80e9d6c64e682db9e51ab612d09e20b855f18b0f'}
    @{Name='PrivateRelay/Microsoft.Extensions.FileProviders.Physical.dll'; Size=91944L; Hash='79d43cd4ac4df4c45bb6d3af3cfa5d4c9218008430122af685cb3877e8737208'}
    @{Name='PrivateRelay/Microsoft.Extensions.FileSystemGlobbing.dll'; Size=100176L; Hash='8bfc34ee24e50eff81e18e6880bc55bc20c9efad1a2ee73bad2dc433c70f5e8a'}
    @{Name='PrivateRelay/Microsoft.Extensions.Hosting.Abstractions.dll'; Size=79656L; Hash='95f5e2e5ab0a8fc6c4fd35f1db331b7aa2852ab2cc7ca148be72320289bfedda'}
    @{Name='PrivateRelay/Microsoft.Extensions.Hosting.dll'; Size=149328L; Hash='22eb6edfc401db5d4ec30783474a913b7c39de13a76a6607128980c50b6cd521'}
    @{Name='PrivateRelay/Microsoft.Extensions.Http.dll'; Size=198440L; Hash='2cd8cf43d2b12b0c167e35fc6218945537f484899607279af8de23147755b695'}
    @{Name='PrivateRelay/Microsoft.Extensions.Identity.Core.dll'; Size=538408L; Hash='86028b37a48d38cf87df6fa92768764a4e972f895f17dfeec4096222287bca88'}
    @{Name='PrivateRelay/Microsoft.Extensions.Identity.Stores.dll'; Size=87888L; Hash='49315ad7f19d094cd53ede89877f18e7debc35237b9894afc039bd33c47617be'}
    @{Name='PrivateRelay/Microsoft.Extensions.Localization.Abstractions.dll'; Size=34600L; Hash='5d5e96ef35d1fa9da098ce574eb6af3b1ea7e83dddee0a729322746be1e2b90b'}
    @{Name='PrivateRelay/Microsoft.Extensions.Localization.dll'; Size=59176L; Hash='25822ccfe462e514879dbc62d7025a78efe4e28ac39c017bcb07902bb3830e49'}
    @{Name='PrivateRelay/Microsoft.Extensions.Logging.Abstractions.dll'; Size=153424L; Hash='90c41d68d297e54c4def3cfd38eb620513a744ab01131840ea3e2634cf973be3'}
    @{Name='PrivateRelay/Microsoft.Extensions.Logging.Configuration.dll'; Size=46888L; Hash='c4df0fd6bce42c6293a8fc59c16d21a98e64f90a2f13523cc3b82cfd42ef968c'}
    @{Name='PrivateRelay/Microsoft.Extensions.Logging.Console.dll'; Size=165712L; Hash='f2a8843474f346cd3d076d352345a6372f199ca11fdb863bdbb246c87bcc9068'}
    @{Name='PrivateRelay/Microsoft.Extensions.Logging.Debug.dll'; Size=34640L; Hash='4a261451703385f107746d051041270f46b2fd4272b5b1bc3e98b01677660658'}
    @{Name='PrivateRelay/Microsoft.Extensions.Logging.EventLog.dll'; Size=46928L; Hash='21fa039f689683993894c73c35a1611ed64d46bdcaffae86d8273e0c7a30a0a8'}
    @{Name='PrivateRelay/Microsoft.Extensions.Logging.EventSource.dll'; Size=63312L; Hash='5372914940d40ebb0e05dffc31011901be5a961fddf7e3d6bee4a3a7f6bd285f'}
    @{Name='PrivateRelay/Microsoft.Extensions.Logging.TraceSource.dll'; Size=38696L; Hash='258f9eb2f7e0c7fc21d6a3f8ee87d78d109e1984476eb1f2b4f215f6c4a83ece'}
    @{Name='PrivateRelay/Microsoft.Extensions.Logging.dll'; Size=100176L; Hash='afd93f320e217561e674f8c6d44ce1f0846d6ae2f26c0263f6b662476d4b570c'}
    @{Name='PrivateRelay/Microsoft.Extensions.ObjectPool.dll'; Size=42792L; Hash='e02787c8fb6a7d9dd4e302c4d7f25f5a5c887c3b65f2d356098d473547c5df82'}
    @{Name='PrivateRelay/Microsoft.Extensions.Options.ConfigurationExtensions.dll'; Size=38736L; Hash='1bcd901dbe6c5a148f42f6e1865a8bce598d24e87bd38f62e5a6108454d9a541'}
    @{Name='PrivateRelay/Microsoft.Extensions.Options.DataAnnotations.dll'; Size=38696L; Hash='6235cae954e81e89f87352be1c9455e0d818e0327a4c19e7b56f3eae43e60e61'}
    @{Name='PrivateRelay/Microsoft.Extensions.Options.dll'; Size=141096L; Hash='02a3cad0e05023f129c0717ba99d171ac524bf5f7c955863e17e3f7441107567'}
    @{Name='PrivateRelay/Microsoft.Extensions.Primitives.dll'; Size=83752L; Hash='5b40af41b1b354f88e64e5b04619f70aaefe693ff377ac0bb9bc7f70c4018cc1'}
    @{Name='PrivateRelay/Microsoft.Extensions.Validation.dll'; Size=87848L; Hash='96952ba9f4618bbe6998e0fe76c6dd28d24b835fecb83c579c2c42e648a1048e'}
    @{Name='PrivateRelay/Microsoft.Extensions.WebEncoders.dll'; Size=38696L; Hash='461ba0dde4de891204588ba5e4ed9174a499366dc93e8a78a04f74d45290b4c2'}
    @{Name='PrivateRelay/Microsoft.JSInterop.dll'; Size=169768L; Hash='6a283855c4e5e60c7ec9c81e3cad6201178fc232cc0d8dc022ca643d7a9c4138'}
    @{Name='PrivateRelay/Microsoft.NETCore.App-LICENSE.TXT'; Size=1139L; Hash='d7a68596ab69b06f51ca278a6545148e4269a9381c26d597c13df5d88e08cf5b'}
    @{Name='PrivateRelay/Microsoft.NETCore.App-THIRD-PARTY-NOTICES.TXT'; Size=78041L; Hash='6d15e10a101c6bfff2ab4429ed061bf76c456fc4b23ad6b03e0d0f8377148a21'}
    @{Name='PrivateRelay/Microsoft.Net.Http.Headers.dll'; Size=218920L; Hash='7b836d9e11acc47222d28cd02a54101f43464b047d84978d157d2d932b97a8e9'}
    @{Name='PrivateRelay/Microsoft.VisualBasic.Core.dll'; Size=1193768L; Hash='2666b24eb6e295476b44abd057ea250fd5957db9c1c7adee6a223a747ddfe3d2'}
    @{Name='PrivateRelay/Microsoft.VisualBasic.dll'; Size=17192L; Hash='e192508adde6a758138a5a8e28998dccb64e7f45eaf30d8ab3564f87749028b1'}
    @{Name='PrivateRelay/Microsoft.Win32.Primitives.dll'; Size=15656L; Hash='6c21472b0ae2f9b484a97614fad5485a22f18f9f19ee1adb9ceb3ed8ddb072d7'}
    @{Name='PrivateRelay/Microsoft.Win32.Registry.dll'; Size=116520L; Hash='76849cfde4369f3ae93e28261fe5e1010dbf1332f7da95c98543cba9b03961c0'}
    @{Name='PrivateRelay/System.AppContext.dll'; Size=15144L; Hash='d9dd9fa44e019f27172d6b2662e2b6038f48c270912ac8aae53d4d909da7e9be'}
    @{Name='PrivateRelay/System.Buffers.dll'; Size=15144L; Hash='a1a35f5524e2f831d08ca55f702fbddcb8c6dfecd264f0f563d81a1c8b8280bd'}
    @{Name='PrivateRelay/System.Collections.Concurrent.dll'; Size=231248L; Hash='082f4bc0da1141eb65111b6da633d75624adfb7bb067d7ee90c5622c8b30885b'}
    @{Name='PrivateRelay/System.Collections.Immutable.dll'; Size=976680L; Hash='b527dd7b2beb82c22aa39787298cbeb33f3eac9eb9b83a0f0271353421db28db'}
    @{Name='PrivateRelay/System.Collections.NonGeneric.dll'; Size=104232L; Hash='aa4d5216d066c91cb489f63c6cbfcaf1f47b6e74e070db45639d3460454fc60b'}
    @{Name='PrivateRelay/System.Collections.Specialized.dll'; Size=104272L; Hash='e31af1f866e880844e027be59f545b9a6b34108e0b0680ebe3fbc19a53070819'}
    @{Name='PrivateRelay/System.Collections.dll'; Size=296744L; Hash='df6f2037eabee28100184e92f7536427ba2f086c1110629804d466b124bc4d54'}
    @{Name='PrivateRelay/System.ComponentModel.Annotations.dll'; Size=198480L; Hash='e3be2d35d81e6475c64110cfc099895b71df22c8b46a18c2d7c76a913b8ba903'}
    @{Name='PrivateRelay/System.ComponentModel.DataAnnotations.dll'; Size=16720L; Hash='d40e8c7062e6b9ce11ba83eab3d26be0eec8066b99970ea88b8e87fb75f411bd'}
    @{Name='PrivateRelay/System.ComponentModel.EventBasedAsync.dll'; Size=46888L; Hash='cc84fe814ef5e58271d83193e328f8ec220efd4696d90af9a7c4690c10451495'}
    @{Name='PrivateRelay/System.ComponentModel.Primitives.dll'; Size=79656L; Hash='1e2451184c287409ea25acde3c90f25950bf34d16458a6e52a94ca4292434f62'}
    @{Name='PrivateRelay/System.ComponentModel.TypeConverter.dll'; Size=767784L; Hash='10dae312a6697718f8ce3dfcdb17d6ae4b74687c765d74d50de8a8e69e08f5e7'}
    @{Name='PrivateRelay/System.ComponentModel.dll'; Size=30544L; Hash='e3b6f75864ee944898540937c1f300e04f44a1b2729516f0bbf948589a8b14b2'}
    @{Name='PrivateRelay/System.Configuration.dll'; Size=19240L; Hash='3952a72e1f18774f16952b46c20e80ed2bc601a06eca01f33fa924c738022a9c'}
    @{Name='PrivateRelay/System.Console.dll'; Size=169808L; Hash='3b85daf02a3d9ed99b84bb1c639fe8b1ced46d8d157fa56f525f6b8c5be43b3e'}
    @{Name='PrivateRelay/System.Core.dll'; Size=23336L; Hash='ac23faf1b37fa49f1b117baad951a65609e799a6e669a6df06d3552677e0c086'}
    @{Name='PrivateRelay/System.Data.Common.dll'; Size=2770728L; Hash='66bdd62047ee460e2ce2c33d15dd1173ac97997b2745864a905179594f821acc'}
    @{Name='PrivateRelay/System.Data.DataSetExtensions.dll'; Size=15656L; Hash='aeeae0755c8c7f6747765cdf82fa43182e320e97f2035e3a0a19f21905e6c113'}
    @{Name='PrivateRelay/System.Data.dll'; Size=25424L; Hash='49f52958a2a6e461d0fd7a47e54a199eb263c69ecfcc0fc684b73b5918ebf466'}
    @{Name='PrivateRelay/System.Diagnostics.Contracts.dll'; Size=16208L; Hash='6c05cacd9b61b08ae75f2d783cc402b0b5fc848e3d68c29c10b93897cc083e8b'}
    @{Name='PrivateRelay/System.Diagnostics.Debug.dll'; Size=15656L; Hash='8b160ffe7518588bf64e13c01c6dcb2ef504d64f38bbf0f198d31e7b698db92c'}
    @{Name='PrivateRelay/System.Diagnostics.DiagnosticSource.dll'; Size=501544L; Hash='6267c1bd1bdf2bdd4b5748b885b0adcda10f18697adfea8488a19a009ad44fdb'}
    @{Name='PrivateRelay/System.Diagnostics.EventLog.Messages.dll'; Size=800552L; Hash='8f3def30d41d85e2bd87b2d2e7542d49d625f0b4d96a6dc9b03e0f49bd59b8ef'}
    @{Name='PrivateRelay/System.Diagnostics.EventLog.dll'; Size=366416L; Hash='56ea02ef5732bcbee7520349da873387419e711bd49943b2d139d5d2656ee339'}
    @{Name='PrivateRelay/System.Diagnostics.FileVersionInfo.dll'; Size=46928L; Hash='e94f158142e93834dec3100bde3313935517d549ff36c65819a06d3104dec427'}
    @{Name='PrivateRelay/System.Diagnostics.Process.dll'; Size=329552L; Hash='51a57fbe918f8b68930c090792b718fc0850ea12da869d50b97a3796af29a740'}
    @{Name='PrivateRelay/System.Diagnostics.StackTrace.dll'; Size=46888L; Hash='8f6397c1e2ba9b8b8bfa317962151b5035049ce8d6b3575e5027a0d0eeacc797'}
    @{Name='PrivateRelay/System.Diagnostics.TextWriterTraceListener.dll'; Size=67368L; Hash='1bf165cee916a854e1150f489e4348ce94755359d5fcdcc0bc2bbbe6a7102bdd'}
    @{Name='PrivateRelay/System.Diagnostics.Tools.dll'; Size=15144L; Hash='841c5e2b6c171fa9aaff0fc6295f3fbc93dc5dcab44118b62f1c942bb674aff2'}
    @{Name='PrivateRelay/System.Diagnostics.TraceSource.dll'; Size=141096L; Hash='8445c7f1bbaae6cffde60e2c9a8753faaa5100255fbe31d0a1927d9d9bb7f194'}
    @{Name='PrivateRelay/System.Diagnostics.Tracing.dll'; Size=16208L; Hash='9563d5eec35f94d13a5e62eaa9535dbe0e9ea474f055da132fb8af46b0b01263'}
    @{Name='PrivateRelay/System.Drawing.Primitives.dll'; Size=132944L; Hash='17585b32ca91bac8ccff2ef1c6ddf62ee9ea5efc552928c3a9d1b868394246e9'}
    @{Name='PrivateRelay/System.Drawing.dll'; Size=20304L; Hash='585a8da9952d715f8de7a7b1879b59d68ff8608b92f6ed1c5f0e1d251180d3c6'}
    @{Name='PrivateRelay/System.Dynamic.Runtime.dll'; Size=16168L; Hash='c0eac30c791db8c1a2b50b61c50d029f4ddd0eadfdd35433745001688a3e7466'}
    @{Name='PrivateRelay/System.Formats.Asn1.dll'; Size=239440L; Hash='a163fe5f96d1689f1bc1ac531b38c3aba95792ac7dd52231d325d658947fbcfd'}
    @{Name='PrivateRelay/System.Formats.Cbor.dll'; Size=173864L; Hash='87f7dbd2311b552a380f8e093689f35cf9cc79eb50a4cdd3c122079ac9abc3e6'}
    @{Name='PrivateRelay/System.Formats.Tar.dll'; Size=272168L; Hash='44c9984f269a158915195fd32007f22c3bb692dcfeb933cda8ea45a3ac6cd1ce'}
    @{Name='PrivateRelay/System.Globalization.Calendars.dll'; Size=15656L; Hash='e0f3f3f6e4acc7b6755782fed5cb075ecf70beee4fc5d404579ae99bc0883ef2'}
    @{Name='PrivateRelay/System.Globalization.Extensions.dll'; Size=15144L; Hash='be0390557cc72078a7217cf94fd44b9ab66aa30838c00a92aa78c62469c44aa0'}
    @{Name='PrivateRelay/System.Globalization.dll'; Size=15696L; Hash='66902cffd057673b4b77aa68faf80d33ffa4c94510e61db2a067943cc53b7702'}
    @{Name='PrivateRelay/System.IO.Compression.Brotli.dll'; Size=83752L; Hash='0a59a95787ee15784d73079fdd5dc555b78659a6c560b6cbbf0d7452e638df89'}
    @{Name='PrivateRelay/System.IO.Compression.FileSystem.dll'; Size=15184L; Hash='4aeec2c0189f73ba8122f05c0d759008ddae1a8873b167cc8a558d53f2af80e1'}
    @{Name='PrivateRelay/System.IO.Compression.Native.dll'; Size=937256L; Hash='4d174b78aa8b3516c7e3cec0355dfe9ae570894055c377d2e5565d077a9a7a1e'}
    @{Name='PrivateRelay/System.IO.Compression.ZipFile.dll'; Size=100176L; Hash='2da76eb281740be485b5637da8c60fe0ce12bc2848d1a1a81ce144fa74313e18'}
    @{Name='PrivateRelay/System.IO.Compression.dll'; Size=419624L; Hash='c942747f84b730887090f5e0cf86d164c0ee402e524dce2750e06a6df48513fb'}
    @{Name='PrivateRelay/System.IO.FileSystem.AccessControl.dll'; Size=104232L; Hash='f7f9ed6cdab35274711e9345266784ec332ae8040db184d141c70e7941fbbec5'}
    @{Name='PrivateRelay/System.IO.FileSystem.DriveInfo.dll'; Size=55120L; Hash='0a7f3dd2fb6147a3fc046aeac8501d764effe5a3d8cfa56d2b244aa50b874b98'}
    @{Name='PrivateRelay/System.IO.FileSystem.Primitives.dll'; Size=15144L; Hash='d3b21b8b38e48c6b4d1cb5cfe9adfe4abad7b3353601febd3c7e4027f9ef9c6b'}
    @{Name='PrivateRelay/System.IO.FileSystem.Watcher.dll'; Size=87848L; Hash='8ab1704e4bd171056ec5a11e886d5199d05a641c6d0233c53d4766bf30328dd3'}
    @{Name='PrivateRelay/System.IO.FileSystem.dll'; Size=15656L; Hash='c251f33b29382c47b773d907463edd9fe978a06e39efd5670ef3b3b1d4f8c2b7'}
    @{Name='PrivateRelay/System.IO.IsolatedStorage.dll'; Size=87848L; Hash='2272a8bde18ed0e7c9e54ece9b849b9be76c90b978909d2b2fc94cf0ccbce427'}
    @{Name='PrivateRelay/System.IO.MemoryMappedFiles.dll'; Size=83752L; Hash='6e8b281ecb2f0f5e7aad3980f61d8812caa6b37884737f542f95410a76663e0e'}
    @{Name='PrivateRelay/System.IO.Pipelines.dll'; Size=190248L; Hash='ee9f0fd6c659f50799afd103c6ed9c5e408967e28dfa059bddf4b0a3fd2557dd'}
    @{Name='PrivateRelay/System.IO.Pipes.AccessControl.dll'; Size=15656L; Hash='1102f25a6e88f2fae81e4cd3628d8ef826f847b9c9b6a4d32ff8b37e0300da35'}
    @{Name='PrivateRelay/System.IO.Pipes.dll'; Size=165712L; Hash='3804f9992861122e60990b0765d0b50b33cdc2e4d89d26d9dbf8641d1d0134a2'}
    @{Name='PrivateRelay/System.IO.UnmanagedMemoryStream.dll'; Size=15696L; Hash='ad6a5f859589e1951103a00f45566da079cf87bd8b03f0c6ad985a6f39f19c5a'}
    @{Name='PrivateRelay/System.IO.dll'; Size=15656L; Hash='388400ccb189b819d6ec5f1ef70710a39641d93ed5b870fc9324866b75dfb78b'}
    @{Name='PrivateRelay/System.Linq.AsyncEnumerable.dll'; Size=1292072L; Hash='925208e8ac40ac3f7b988aba6ccbbb58adac38ad1876a7d97ee137be6c21a653'}
    @{Name='PrivateRelay/System.Linq.Expressions.dll'; Size=3639080L; Hash='8830f4a6a6982f53cfbb54f992858ee36b4994a6ff6e6078c39627e77bef282f'}
    @{Name='PrivateRelay/System.Linq.Parallel.dll'; Size=775976L; Hash='aa6068e3d8f6b2e492cc63dcaad6b02942edbae445cb2b88c24f1850b25c49f5'}
    @{Name='PrivateRelay/System.Linq.Queryable.dll'; Size=182056L; Hash='b3b3a9c1b87a51dacd46a3f9ec392c5d05e449152d44d6bd495df0994350e2fa'}
    @{Name='PrivateRelay/System.Linq.dll'; Size=698192L; Hash='284d38945b6e92e847129bd28af458b19818d0f2181f79882888ab2003f4c519'}
    @{Name='PrivateRelay/System.Memory.dll'; Size=161576L; Hash='f8f9d38efd6b0de30954d6bf1f353e9617bfb36d3d245c013a3b12be9f6bd88a'}
    @{Name='PrivateRelay/System.Net.Http.Json.dll'; Size=128848L; Hash='a9fe81ba3c048f9977e0099800eefd570a49be723c555725da57ba797c92b4e0'}
    @{Name='PrivateRelay/System.Net.Http.dll'; Size=1746768L; Hash='b98ed0cb80dd54c33fc049f33af5448710752155bbd5cc8cbcd932e01f066801'}
    @{Name='PrivateRelay/System.Net.HttpListener.dll'; Size=534312L; Hash='3dfe11fb30c5f84c911d9562be6c2037113cd8976ef2def3550ac415ae58955b'}
    @{Name='PrivateRelay/System.Net.Mail.dll'; Size=481064L; Hash='b585a55ee67c80d7f02a84d50d626d279c7aa77fd3e38206b434bd20c181eedc'}
    @{Name='PrivateRelay/System.Net.NameResolution.dll'; Size=124712L; Hash='e786c0940f5322f0ad6e8e34e7b582e5b050df0fb2230329325307e61bfd994c'}
    @{Name='PrivateRelay/System.Net.NetworkInformation.dll'; Size=157520L; Hash='7e8791833eb2d0aea77b119fed3cab8bf501f6a553155cc1c4e5b1c02f65593b'}
    @{Name='PrivateRelay/System.Net.Ping.dll'; Size=91984L; Hash='06bb307343db955a312634d00ba5e097cf5168a901284437592c28d780804e33'}
    @{Name='PrivateRelay/System.Net.Primitives.dll'; Size=210728L; Hash='4dbb41a178ef013a898327152eccd146228dd2eb83859b9bb36078333b41f0f1'}
    @{Name='PrivateRelay/System.Net.Quic.dll'; Size=358224L; Hash='af5b52cdee62d014af677c411530a3fde5c1c368adecb8f83dcfe9246e8bbe73'}
    @{Name='PrivateRelay/System.Net.Requests.dll'; Size=374568L; Hash='ed82d9d0b7942b2b02c5744a4591fbe2316879618adfc5660c9f111f814155f2'}
    @{Name='PrivateRelay/System.Net.Security.dll'; Size=665424L; Hash='a78bd713e807729f15b0e085c67fd6cbfefa85736a2618512d4ff1212759eba5'}
    @{Name='PrivateRelay/System.Net.ServerSentEvents.dll'; Size=83752L; Hash='c0b1944020d0e5688b90fba9f29209e367674e29d2020f700c302994d5417eda'}
    @{Name='PrivateRelay/System.Net.ServicePoint.dll'; Size=15144L; Hash='84fa83cd96e62fda02991b8a8e99fa1c7b3ac08807b04f7486a896cfe6b4a760'}
    @{Name='PrivateRelay/System.Net.Sockets.dll'; Size=530216L; Hash='645c56d637ce15976998119e50722a911315682ce141b4aab98874ce1b063f3a'}
    @{Name='PrivateRelay/System.Net.WebClient.dll'; Size=165672L; Hash='defa7bbf90c77ed01d6add53f678e4adfbcf97f3b1152affec06e652d327f1a2'}
    @{Name='PrivateRelay/System.Net.WebHeaderCollection.dll'; Size=63312L; Hash='74d66f776b4c15936a7b887f47ceb8bf277dbe82e71a78dd3ea5d02502b081e7'}
    @{Name='PrivateRelay/System.Net.WebProxy.dll'; Size=42832L; Hash='408e3daabb3f42b4f1b72a1e1def38f12ba58eb9d23dca620086819cf7484195'}
    @{Name='PrivateRelay/System.Net.WebSockets.Client.dll'; Size=104232L; Hash='f308a69b9ee1ac982f53d1d94374f4972a7e3c700742901ff7c2bbfb570019d2'}
    @{Name='PrivateRelay/System.Net.WebSockets.dll'; Size=243496L; Hash='c014a074d408c71011e26eac69be85003a852cfe115e8608bb5d4fd70536eb2e'}
    @{Name='PrivateRelay/System.Net.dll'; Size=17192L; Hash='481b38c912f8779b3510cd00f079e45096ea22b6defdaab66780d5ac3ae6986a'}
    @{Name='PrivateRelay/System.Numerics.Vectors.dll'; Size=15656L; Hash='a9a980ee33ed0c798a5e1960c4557521f465ac9e0987dfd2c3049d53b1f2fa5a'}
    @{Name='PrivateRelay/System.Numerics.dll'; Size=15184L; Hash='35adc9360421b3b7a3d50399cb2c651c160158d7e8c302907acbce5f61f4a4f7'}
    @{Name='PrivateRelay/System.ObjectModel.dll'; Size=79656L; Hash='2179bb19f335b4fcacd0994ad2ccfdac6840deff09c7889debfe9dbb5b88a3e6'}
    @{Name='PrivateRelay/System.Private.CoreLib.dll'; Size=16033576L; Hash='1125acc8106c43fc8bad2d203c4c4485df6182d292846c2fff415c1040c54678'}
    @{Name='PrivateRelay/System.Private.DataContractSerialization.dll'; Size=2062120L; Hash='8c07a5333c4e938cad8ac8f24b5965121bc0622442a352cbe81c58f17c2349a8'}
    @{Name='PrivateRelay/System.Private.Uri.dll'; Size=255824L; Hash='b15c84d2120e1ec9612c66ba59bc3d7e67d841e2bce7b7d0478cb212537539b4'}
    @{Name='PrivateRelay/System.Private.Xml.Linq.dll'; Size=390952L; Hash='c832b73de9783e6929ca5ff4863fc313e13ef7cfb5965c52587c4f77f6e037a7'}
    @{Name='PrivateRelay/System.Private.Xml.dll'; Size=7788328L; Hash='d71e72a7a9de324352edd281a46466b51bd0bdd2831b1573f8d3bae8bd2dd4a6'}
    @{Name='PrivateRelay/System.Reflection.DispatchProxy.dll'; Size=75600L; Hash='bf93a361c0bba8497889c9f7713add5968ba39394f9e6bda27e86294c6c43560'}
    @{Name='PrivateRelay/System.Reflection.Emit.ILGeneration.dll'; Size=15656L; Hash='6b42ddd05b0ca1c7342d73ea9f401fe588044215d65c67b756deb780f0894a26'}
    @{Name='PrivateRelay/System.Reflection.Emit.Lightweight.dll'; Size=15656L; Hash='d2724a2b7b46146877ec1f6e400c49ea05f84bdd31f3bba52ae139ee68a4f779'}
    @{Name='PrivateRelay/System.Reflection.Emit.dll'; Size=309032L; Hash='09059981bbeea0fdc5df589be5d7e3937d57e22bec4d78ceb492c587926fc238'}
    @{Name='PrivateRelay/System.Reflection.Extensions.dll'; Size=15144L; Hash='ceb1b81e1eb488d87bd43d16dc54450b2a78e0b653c44c988aae2a20abc162bc'}
    @{Name='PrivateRelay/System.Reflection.Metadata.dll'; Size=1156904L; Hash='82973e772017944a0548e445f30757595d95fe99e1f5c4a446df8c4db04b1c18'}
    @{Name='PrivateRelay/System.Reflection.Primitives.dll'; Size=15656L; Hash='c2bbd885d03da5e880667c228ac1f56a5f3a72ea37d43f010ada000adc33da28'}
    @{Name='PrivateRelay/System.Reflection.TypeExtensions.dll'; Size=42792L; Hash='7cac73ed746ce05a4a2f1e61dd52d41322ecc6ba84cfec463380f49487031459'}
    @{Name='PrivateRelay/System.Reflection.dll'; Size=16168L; Hash='95059346d6271dd6d0322cc321e5fb8cceab662f550c67aee7615059e41739bb'}
    @{Name='PrivateRelay/System.Resources.Reader.dll'; Size=15144L; Hash='20bdb5d302b5e28f6042c9f281cfa3ae2f2358544cc40783052fe5abf6aa859b'}
    @{Name='PrivateRelay/System.Resources.ResourceManager.dll'; Size=15696L; Hash='f709eb5cf16e26679782784c428825019785fcc7085562092425d4999bece03d'}
    @{Name='PrivateRelay/System.Resources.Writer.dll'; Size=50984L; Hash='684836486b9ba2817efa3099118860d259fd16db0c4c0533d42cad8c6c165b62'}
    @{Name='PrivateRelay/System.Runtime.CompilerServices.Unsafe.dll'; Size=15184L; Hash='6e685ec0477b21a688cd38bfcafc673888cdf186c99df3c96fab352e96d6fdc8'}
    @{Name='PrivateRelay/System.Runtime.CompilerServices.VisualC.dll'; Size=30504L; Hash='5fd85d3d7b47a921bdf48bf938c6615a49a4a3d493e1ea199f1b997c709618f4'}
    @{Name='PrivateRelay/System.Runtime.Extensions.dll'; Size=17704L; Hash='3d7b517d4fd89ee58c53e0f642cc9be42e7a8669b51a85e861dafe118067cbfd'}
    @{Name='PrivateRelay/System.Runtime.Handles.dll'; Size=15656L; Hash='985457a3e6a67e96a445ee0fb69b2d58bcdadc4c964253fb63e2d5061a36b050'}
    @{Name='PrivateRelay/System.Runtime.InteropServices.JavaScript.dll'; Size=50984L; Hash='5ba32bcde2d72362db2d6e02763ece79fa35bc878b50493e956ce594307e997f'}
    @{Name='PrivateRelay/System.Runtime.InteropServices.RuntimeInformation.dll'; Size=15656L; Hash='c26d9f94329422bd000f28f6c65fdc162bf9397a6d29e418a189d4ca49c5c3ec'}
    @{Name='PrivateRelay/System.Runtime.InteropServices.dll'; Size=112464L; Hash='e5eb1679f3579c9141e2bb9dbdce62624a623f38d299805cc1de07bacd21841f'}
    @{Name='PrivateRelay/System.Runtime.Intrinsics.dll'; Size=17192L; Hash='b07694ec91f3a200acf0f8b37c6ce5fcf05126a9198ae156d839fa5ca8439dc5'}
    @{Name='PrivateRelay/System.Runtime.Loader.dll'; Size=15656L; Hash='9b9b2a4f0358d9146e76178ddb87d019be380c78baa7dac853493d45df089f03'}
    @{Name='PrivateRelay/System.Runtime.Numerics.dll'; Size=354128L; Hash='8ac94fb810c092a9297a903762e79a75ae07d7229d0721540c391f86d3d5d220'}
    @{Name='PrivateRelay/System.Runtime.Serialization.Formatters.dll'; Size=124712L; Hash='5e8e957c6b7a63132555ede5bcf5fe6a59934c83300e28074ec6e9845ecdd17f'}
    @{Name='PrivateRelay/System.Runtime.Serialization.Json.dll'; Size=15656L; Hash='2fd71e3545dab4fc89b3fe54d13a1142f26a0cf187ebe375b3f7fa210fcb2596'}
    @{Name='PrivateRelay/System.Runtime.Serialization.Primitives.dll'; Size=38696L; Hash='f96093940e64d8eead98c86de9773d3c9d12c2b033bc6b1312ac88398303fdf3'}
    @{Name='PrivateRelay/System.Runtime.Serialization.Xml.dll'; Size=16680L; Hash='eedb66ea2cd1a26cc45a46d6631209ccbec959af82208872a93b3ae52f189222'}
    @{Name='PrivateRelay/System.Runtime.Serialization.dll'; Size=17192L; Hash='d565fc261ca98cbd14833821f777860291e8a0f775de7aee91778a9f6647f6f4'}
    @{Name='PrivateRelay/System.Runtime.dll'; Size=44840L; Hash='76be53624f64b23d0249dfa0bbe85390086de7c44bfd490642ea86c6faaf44af'}
    @{Name='PrivateRelay/System.Security.AccessControl.dll'; Size=227112L; Hash='cdc304f9ddb32023adb8db8953e56711c9b64462e4341d0b62e87ccd19dc7b10'}
    @{Name='PrivateRelay/System.Security.Claims.dll'; Size=100176L; Hash='c53c8a7e95d8296f951872fdd2e6334d11c20bffd4322f1a088773bf9dcaa3c2'}
    @{Name='PrivateRelay/System.Security.Cryptography.Algorithms.dll'; Size=17232L; Hash='eb99ae7dbe058a1b015aba6769ce1f65155b7ff51ff9a7203fcf6d7cdea5fef7'}
    @{Name='PrivateRelay/System.Security.Cryptography.Cng.dll'; Size=16168L; Hash='7319f97896d92a7d0729cf28dc6c4d1f797c1520b656ee01a780eec726ec2c16'}
    @{Name='PrivateRelay/System.Security.Cryptography.Csp.dll'; Size=16208L; Hash='4002af141e9cb29875b677841adf64a9681e5672c2595492dcbc161460d4e121'}
    @{Name='PrivateRelay/System.Security.Cryptography.Encoding.dll'; Size=15656L; Hash='994494aec7760f40fade2264aa7c13eebae36360f0b1399a7134bb19c9d58fda'}
    @{Name='PrivateRelay/System.Security.Cryptography.OpenSsl.dll'; Size=15656L; Hash='1a8902bbad1b577a98bec62a8472105dc1e9a253e390f69fbe3d167e93206968'}
    @{Name='PrivateRelay/System.Security.Cryptography.Pkcs.dll'; Size=771880L; Hash='5d537dc5a92c4624e030bb5a453849287076e8bc9011ed77c007e3d2e089880d'}
    @{Name='PrivateRelay/System.Security.Cryptography.Primitives.dll'; Size=15656L; Hash='194cccea9354bb248e44c954b5373f9069163f8f21524b3ee4b3185fe436bc15'}
    @{Name='PrivateRelay/System.Security.Cryptography.X509Certificates.dll'; Size=16680L; Hash='7439c3b90bc2ee49a9275b28ed29052b4d48b45999ac1b7d25593033b1bb8dd6'}
    @{Name='PrivateRelay/System.Security.Cryptography.Xml.dll'; Size=452392L; Hash='6737fe63f658f394e49309df96f1b650ebf87723c20d0ab28e0d2cc52363cd2c'}
    @{Name='PrivateRelay/System.Security.Cryptography.dll'; Size=2549544L; Hash='e0a839a540e47343b53a936b32d91599a3470005228d50fd0b896f8bbdcc65b0'}
    @{Name='PrivateRelay/System.Security.Principal.Windows.dll'; Size=178000L; Hash='2311a3f92971de918943573dfb66e04e25c1d543663951eb24e8eb1a0dcd4251'}
    @{Name='PrivateRelay/System.Security.Principal.dll'; Size=15144L; Hash='1d3e351058be3a33214b23b308fe57f78cd6fd4d8fad448fc84cbbe7376129f9'}
    @{Name='PrivateRelay/System.Security.SecureString.dll'; Size=15696L; Hash='73aac97072b7deefa4de9647bf822162224f1452ad467841b989ff89d4d94595'}
    @{Name='PrivateRelay/System.Security.dll'; Size=18256L; Hash='d8efd304765e859369698efef9b3ca707defa8e142721fe5605d7a2de7d38375'}
    @{Name='PrivateRelay/System.ServiceModel.Web.dll'; Size=16680L; Hash='ce91013ee3a9a9d69a85e258f7749e6ece488295d7cb66f7c1079f2e8678fc5e'}
    @{Name='PrivateRelay/System.ServiceProcess.dll'; Size=15696L; Hash='63fc498c9d04e3c4345dfdb8016ad0639d54562dd7d8c707c072792c854df944'}
    @{Name='PrivateRelay/System.Text.Encoding.CodePages.dll'; Size=862032L; Hash='226e216e33c94ef7594bdffe670ba4dc5907151c113cb41ac9e9d570227e1765'}
    @{Name='PrivateRelay/System.Text.Encoding.Extensions.dll'; Size=15656L; Hash='8f51b9535db64fe027a40d6076200b1a6b0889bf05f62bb8e68c3eb083c7f113'}
    @{Name='PrivateRelay/System.Text.Encoding.dll'; Size=15696L; Hash='5e347db6b4f9b2746d50e1ac85be2d9cc7dc4038fde98ac4295bc7030c83cda9'}
    @{Name='PrivateRelay/System.Text.Encodings.Web.dll'; Size=124752L; Hash='d20431f20d992e71a4e82e5f25c822474e2f4097d8527972d3d78ea1f26e47c3'}
    @{Name='PrivateRelay/System.Text.Json.dll'; Size=1890128L; Hash='fa99f413be21ed5f484a09093fe5f0beba7de3062cf9cc9f847dbf8108dba55a'}
    @{Name='PrivateRelay/System.Text.RegularExpressions.dll'; Size=1034064L; Hash='060bcc88a688e687ff1404b83b5fb5cf17e19ec57f33d5b8a48ab494da83c134'}
    @{Name='PrivateRelay/System.Threading.AccessControl.dll'; Size=75560L; Hash='66d618b5522b3e4f7a3c7f2bd872fc378fa6f9bbdca3636854eb1a8cb948e631'}
    @{Name='PrivateRelay/System.Threading.Channels.dll'; Size=157480L; Hash='afc5deb3c32b3f64bced2025d0b01b316d41b691ebc6ccb1a2ec445ad4c15e39'}
    @{Name='PrivateRelay/System.Threading.Overlapped.dll'; Size=15696L; Hash='89fde15f8e520c4bcbc6cbfdceba2baed8670cdf52399a4cd7a21c6efb276c1a'}
    @{Name='PrivateRelay/System.Threading.RateLimiting.dll'; Size=165712L; Hash='6dc24a23d99818b2cb2dfb8a1bcf1fab64ff6f4f48b0532bdd633fc22ee9284f'}
    @{Name='PrivateRelay/System.Threading.Tasks.Dataflow.dll'; Size=472872L; Hash='a895b0c73d3a1afc4d89c1d9e445ed447af12864c25aad2c4cb7398ff50aa934'}
    @{Name='PrivateRelay/System.Threading.Tasks.Extensions.dll'; Size=15696L; Hash='f148e3a1414b7c2763ae21529ad79ad759f7cfd3c885256b64b0d2209dec2613'}
    @{Name='PrivateRelay/System.Threading.Tasks.Parallel.dll'; Size=132904L; Hash='6fa359bdbebb56be96339f244ed41658afcead5e010074da470df1115d1e7699'}
    @{Name='PrivateRelay/System.Threading.Tasks.dll'; Size=16680L; Hash='f80b21f7dae04377b73945456cabe25e2ab1f4b564095aed546c2aa571644567'}
    @{Name='PrivateRelay/System.Threading.Thread.dll'; Size=15696L; Hash='ce71949bb1ea67b686e799128582015ebf8758f1107e59e43f342ece3f662930'}
    @{Name='PrivateRelay/System.Threading.ThreadPool.dll'; Size=15656L; Hash='58fbc6c4b9c72087152fd0f0670a527098c00b0c19ba8d0979d3ca5ce07c6936'}
    @{Name='PrivateRelay/System.Threading.Timer.dll'; Size=15144L; Hash='9e4620846572f49aeb476aa99405071b4bbd0df4323e4e232787ed73642b1ee5'}
    @{Name='PrivateRelay/System.Threading.dll'; Size=83792L; Hash='6c32ed1bf8067e4169e8feddd15e6489b89d19d1c7aae1520a551b57745d0a60'}
    @{Name='PrivateRelay/System.Transactions.Local.dll'; Size=640808L; Hash='8d0283a311a16333ffb6f966d9765e4d8b866777ad99291a93b30db349a15bc4'}
    @{Name='PrivateRelay/System.Transactions.dll'; Size=16720L; Hash='56abfca0350c111d077b3d86a2469ea3da4fccc1871f7c51a8b4fdb664bb0ede'}
    @{Name='PrivateRelay/System.ValueTuple.dll'; Size=15696L; Hash='07a5347f6a597e5e0d72109efa1a525697e8c3f74fb0029005500f8ebbf9187a'}
    @{Name='PrivateRelay/System.Web.HttpUtility.dll'; Size=63272L; Hash='2cedef51b0a2c2b84240583339ecf2422c650e3388aa46f3494160b93b673887'}
    @{Name='PrivateRelay/System.Web.dll'; Size=15144L; Hash='bc260b3db247ad9a6e4a82a275da85c3691a41272cc745cb7eaefcf1f31cc817'}
    @{Name='PrivateRelay/System.Windows.dll'; Size=15696L; Hash='716eee98ceee87d38f0b301224462f8442aa793f4b1b9c3ffac315753320ab37'}
    @{Name='PrivateRelay/System.Xml.Linq.dll'; Size=15696L; Hash='ae04903b25717fa4695e7e63489091f0d461e791e0bd264c6c85250d668f540d'}
    @{Name='PrivateRelay/System.Xml.ReaderWriter.dll'; Size=21840L; Hash='8e48fed4d12bcffff01e8059caafb564697275797d2f5ec6823fdd82b87fe938'}
    @{Name='PrivateRelay/System.Xml.Serialization.dll'; Size=16208L; Hash='489694401c60905cb6dca8ef0bf738cb609cd45b337126a01c825b913086ba43'}
    @{Name='PrivateRelay/System.Xml.XDocument.dll'; Size=15696L; Hash='3ff858607de5146051498a7124ef983bea280d86e165f993516c6c26af81cfb5'}
    @{Name='PrivateRelay/System.Xml.XPath.XDocument.dll'; Size=30504L; Hash='5bcd27a7e93515b745993f6dda51391033883cb8a1a8a2e3dad5caed3548f0da'}
    @{Name='PrivateRelay/System.Xml.XPath.dll'; Size=15656L; Hash='c817b11c58d95fa942fbc62a4cfa8219e16dafa5641eb004cb2be424028ed5d8'}
    @{Name='PrivateRelay/System.Xml.XmlDocument.dll'; Size=15656L; Hash='a50b9b3a03596e36e73e7a7d54f4d018e8dcfaa7fe79e8cf900af8838ef3ec36'}
    @{Name='PrivateRelay/System.Xml.XmlSerializer.dll'; Size=17744L; Hash='0b7d057c2b5b2272e8d4096a755edfd96f3cf03ab9aaa3fef54b462bf48d517e'}
    @{Name='PrivateRelay/System.Xml.dll'; Size=23376L; Hash='277a84ba155fe7808a514f32694a8157ec9f0eeeef00ef9643e5250004054ff0'}
    @{Name='PrivateRelay/System.dll'; Size=50472L; Hash='ef135f0bda0c41e142fdbd67b93e5aa7911916cb250f7df302f4151a3bbfa380'}
    @{Name='PrivateRelay/TtrBridge.deps.json'; Size=51599L; Hash='2a346d9ce1f887fef98ddaff3b6d7b82aa4baac75eba7aa59f2784c28d579186'}
    @{Name='PrivateRelay/TtrBridge.dll'; Size=59392L; Hash='f5710789baf6a5b8ee3f9db9f1ba72148f4ac5f0d97801c706dc9cb7be08e809'}
    @{Name='PrivateRelay/TtrBridge.exe'; Size=162304L; Hash='ea7a02a36b834100f68d718e5235709ad95fcbc1b6f79b5ee211d4bbd87e3d1d'}
    @{Name='PrivateRelay/TtrBridge.runtimeconfig.json'; Size=575L; Hash='9093708a868e3a3f140e51171e80c99988bdb8e0da36761e33e962c03f2fbd36'}
    @{Name='PrivateRelay/WindowsBase.dll'; Size=16208L; Hash='0ec46a38f29a234b9a4d0ae9364c8322f661a47c831c5b948f2787b7ca12dbbd'}
    @{Name='PrivateRelay/aspnetcorev2_inprocess.dll'; Size=392488L; Hash='3a0131399a65dd63d50f325b62dfdb891ddacc80a1a9180897af159651fcb5a5'}
    @{Name='PrivateRelay/cloudflared-LICENSE.txt'; Size=11357L; Hash='58d1e17ffe5109a7ae296caafcadfdbe6a7d176f0bc4ab01e12a689b0499d8bd'}
    @{Name='PrivateRelay/cloudflared-THIRD-PARTY-NOTICES.txt'; Size=191870L; Hash='a6455455d1b54f53c99c73ec01360f2e10c83f8791f66387041810d24cec4071'}
    @{Name='PrivateRelay/cloudflared.exe'; Size=56006800L; Hash='6957105acaf646bd45a85f651057bde93738a7124dc41d6324f8abfe530a7264'}
    @{Name='PrivateRelay/clretwrc.dll'; Size=317736L; Hash='7a2186201c87bbc597a1b8b26facd88e68f03be4c4a4211fd65cc6595c72e45b'}
    @{Name='PrivateRelay/clrgc.dll'; Size=674088L; Hash='65e2f97d263824bfb9f75f92e66ebd22229aaf3a5faddef9345811d856c8840e'}
    @{Name='PrivateRelay/clrgcexp.dll'; Size=711464L; Hash='23a8050ec68542989b6da6cc906a90faf8a14e6416fd2871a260b781b1c374ae'}
    @{Name='PrivateRelay/clrjit.dll'; Size=2092328L; Hash='0749d8fc8e944d0576e1bb47120f87add8f875e5cd8968995633063fc79256f6'}
    @{Name='PrivateRelay/coreclr.dll'; Size=4614992L; Hash='128aee8c62a673d64739e585e3876b61133571cec83a46240a62581d5465639b'}
    @{Name='PrivateRelay/createdump.exe'; Size=71552L; Hash='315307159925d33eb604186a512901d080ecfc4cd8b8198030a7d398c6af2b0b'}
    @{Name='PrivateRelay/hostfxr.dll'; Size=379688L; Hash='838591885c5396fb0588a3aedc2f3e841d3afc67570868b1bce615264005a44c'}
    @{Name='PrivateRelay/hostpolicy.dll'; Size=378664L; Hash='e92a2e71eeeaf7c574e905935b3e3724ef29bade44317659dbe06f505e99dbe0'}
    @{Name='PrivateRelay/mscordaccore.dll'; Size=1356640L; Hash='86c29a7b945525135de16c3dcb71e3b8517848c459cbb21395b352d4e6bba09c'}
    @{Name='PrivateRelay/mscordaccore_amd64_amd64_10.0.1226.42308.dll'; Size=1356640L; Hash='86c29a7b945525135de16c3dcb71e3b8517848c459cbb21395b352d4e6bba09c'}
    @{Name='PrivateRelay/mscordbi.dll'; Size=1237888L; Hash='753e92805f3886221f56dcfc07191ad7ee44235bf689db0490bdf777f25e9175'}
    @{Name='PrivateRelay/mscorlib.dll'; Size=59728L; Hash='b698595367a7d4fa57ccacab73751fde0bb8f2415345c62cdfe7ced890da2c0c'}
    @{Name='PrivateRelay/mscorrc.dll'; Size=133968L; Hash='f0d8c7491d4659a4c5a4c00615255a60e05634f311162c2775a51e03c070c9e0'}
    @{Name='PrivateRelay/msquic.dll'; Size=536344L; Hash='b7158d427b01c70483bb3d80c5211e387dd98e9471c8a70e4484d449de9157e8'}
    @{Name='PrivateRelay/netstandard.dll'; Size=100648L; Hash='3dc81dbc9dacd28261632c94410859eda24c2db50cd6c14309cbb2a434b50c57'}
    @{Name='PrivateRelay/source.txt'; Size=240L; Hash='a6b03140b8597c931bcd8d5d8b87fc2af957a1ff79e4b1d3fbedbe5a75e166b8'}
    @{Name='Read Me.txt'; Size=6445L; Hash='a607a3886b42113ad10a8275bf8f9ffa602606d20c83fceed6cfc21e84a6bdc0'}
    @{Name='TurboToyRacers.exe'; Size=667648L; Hash='5526fb9c77b78fd6c568aaf784d354c579e0b814c98bc3e1c46701a940c92ad4'}
    @{Name='TurboToyRacers_Data/Managed/Assembly-CSharp.dll'; Size=1547054080L; Hash='a698fa9eb43f4a167085bd9b2c5b4d78b6d5c43035f1b85a3e4ad809a116cf98'}
    @{Name='TurboToyRacers_Data/Managed/Mono.Security.dll'; Size=241152L; Hash='1849437c1d2fe7698c0fde2a9a6aad9a864372a373b7c1d887da902a36965b36'}
    @{Name='TurboToyRacers_Data/Managed/Newtonsoft.Json.dll'; Size=691712L; Hash='3e1bf108aafe4817574e4015a715b9dcc9923aaac2fa9526d5b87a45d4584271'}
    @{Name='TurboToyRacers_Data/Managed/System.Buffers.dll'; Size=4608L; Hash='762f8fdbe975e05b76be5fe996c53ce7c75e4a2830f2f50b02a5948ef6ba0aeb'}
    @{Name='TurboToyRacers_Data/Managed/System.Collections.Immutable.dll'; Size=252680L; Hash='5b1b1c83ba3d135c2fdfe425842fbe9c7432878b7e468623acb554c69b4c130f'}
    @{Name='TurboToyRacers_Data/Managed/System.ComponentModel.Composition.dll'; Size=257024L; Hash='335d76d10ae5b80d1faae4833937b9166551ccc9e79ee8262d2da4d58843f79d'}
    @{Name='TurboToyRacers_Data/Managed/System.Configuration.dll'; Size=124928L; Hash='d7139dd6b622233d316aac733b392b9c1a545375804f62685f57f9d36f1c7ac2'}
    @{Name='TurboToyRacers_Data/Managed/System.Core.dll'; Size=1113088L; Hash='a4637c44a11ea827d686313cfca3f5191225d2a96f7eaf0f10aa32de446380d2'}
    @{Name='TurboToyRacers_Data/Managed/System.Data.DataSetExtensions.dll'; Size=29696L; Hash='80432a96154f8d2935b2f1c9e61b2ee6109fd6234e281327b3b297451c8931ba'}
    @{Name='TurboToyRacers_Data/Managed/System.Data.dll'; Size=2125312L; Hash='ab47d362cff6f6e665cadbc8c6c81f9fa3612f23483a44d08b339347ac99f116'}
    @{Name='TurboToyRacers_Data/Managed/System.Drawing.dll'; Size=489984L; Hash='3c3586ba170c1788a8d3a4e419eb1f50f092070f4d81e90238b2fe6c5405cf2c'}
    @{Name='TurboToyRacers_Data/Managed/System.EnterpriseServices.dll'; Size=44544L; Hash='00595c8eea345fe0e47da702100e460aaaf8f14d27a24950b71d926cbf1201c4'}
    @{Name='TurboToyRacers_Data/Managed/System.IO.Compression.FileSystem.dll'; Size=18432L; Hash='f45ca89827639a880dcbeab1917af99a5bd18aec4433fbcb2d7774ccf9fe7121'}
    @{Name='TurboToyRacers_Data/Managed/System.IO.Compression.dll'; Size=114688L; Hash='a2803c059bd49c7fe520673f7e2b06657bb0419b253a5267e3f1da14b357dd5a'}
    @{Name='TurboToyRacers_Data/Managed/System.Memory.dll'; Size=4608L; Hash='c4f030a2cba7da7cdcf493257c24560e203d355904aee490d645a935842f834a'}
    @{Name='TurboToyRacers_Data/Managed/System.Net.Http.dll'; Size=122880L; Hash='128b31fec424c70356952314abff2f6b1408f64b7613d2ae4bde5e84c2f8ac03'}
    @{Name='TurboToyRacers_Data/Managed/System.Numerics.dll'; Size=119296L; Hash='b968dc8852985029fd5dd08a1a9c3a6b8750ea4470cd677a5051c33fc5a08639'}
    @{Name='TurboToyRacers_Data/Managed/System.Reflection.Metadata.dll'; Size=487584L; Hash='afcfd6c166fe0d59f45cc6363082806f6a7ea8ceed9dc6c75eec9fd79ccb5717'}
    @{Name='TurboToyRacers_Data/Managed/System.Runtime.CompilerServices.Unsafe.dll'; Size=19256L; Hash='fd67abc4c4af10affbcd42fd68a2a7bc361b26714afe6965d4d0d139459d8297'}
    @{Name='TurboToyRacers_Data/Managed/System.Runtime.Serialization.dll'; Size=934400L; Hash='685123acdbb6ac313e503e89f4831fed096be838ccb000b85b33ee903562807f'}
    @{Name='TurboToyRacers_Data/Managed/System.Runtime.dll'; Size=12288L; Hash='e0a7334b7ba419aaab6bd3bb6992d693e689341a9178172c9bf99c2aa6a085bd'}
    @{Name='TurboToyRacers_Data/Managed/System.Security.dll'; Size=320000L; Hash='02d51b98dc8c877124fea386c9fbf7264790aae381ab15577eb0e2d082d1bcc4'}
    @{Name='TurboToyRacers_Data/Managed/System.ServiceModel.Internals.dll'; Size=215040L; Hash='077333adc8bf20eb40e94d1909db2d07a16925a9192b69064f34eaf128804c8b'}
    @{Name='TurboToyRacers_Data/Managed/System.Transactions.dll'; Size=35328L; Hash='6557e5029469211193ccec80dd4d3ad090f5eb87d80f5d5341d77a6d3506b64b'}
    @{Name='TurboToyRacers_Data/Managed/System.Xml.Linq.dll'; Size=136704L; Hash='fd300e794b9ccd85d95bbab54e282da1333faa20a9209457944e831c27452b00'}
    @{Name='TurboToyRacers_Data/Managed/System.Xml.dll'; Size=3160064L; Hash='32129a7d847a5efeacee6bd4b0d6bbffc8923551c5446a8c216d8ef1191b1de1'}
    @{Name='TurboToyRacers_Data/Managed/System.dll'; Size=2641920L; Hash='d26cada0fc3dcae061f0fa421df15a082cb35ccf81ccaeebc8b0e2d2e6877099'}
    @{Name='TurboToyRacers_Data/Managed/TurboToyRacers.TrackCore.Runtime.dll'; Size=855552L; Hash='19b0396cf0e590acc7998ff4363f27fbad8f5b53977106bd78f12d409c386639'}
    @{Name='TurboToyRacers_Data/Managed/TurboToyRacers.TrackStudio.Runtime.dll'; Size=204800L; Hash='388713fb0d869bffb602e0c9f466cbdceceab917ad0c111f240a27e0996d363f'}
    @{Name='TurboToyRacers_Data/Managed/Unity.Burst.Unsafe.dll'; Size=5632L; Hash='9d9c1ff52411decbee5d9f0d1cd61ebeaa222077aa77a52101ea3debafae98e2'}
    @{Name='TurboToyRacers_Data/Managed/Unity.Burst.dll'; Size=304640L; Hash='140b110045b84ff022ee5fbf2950abf3a896279ce42e778d585588b7ccc99c1e'}
    @{Name='TurboToyRacers_Data/Managed/Unity.Collections.LowLevel.ILSupport.dll'; Size=5120L; Hash='ff50383f807f9692e4913b97e47d86fefcb8faa33d6d48cd3e3fd6fc7ffb448d'}
    @{Name='TurboToyRacers_Data/Managed/Unity.Collections.dll'; Size=461824L; Hash='c2a08067fc5cf215df16ead1610640f3be936b115fd99cee6327c5283e22e30c'}
    @{Name='TurboToyRacers_Data/Managed/Unity.InputSystem.ForUI.dll'; Size=16896L; Hash='b06c9f0424cbb8c3b13bdd63a4fc1e290127334e16721910f23b535a505e33f5'}
    @{Name='TurboToyRacers_Data/Managed/Unity.InputSystem.dll'; Size=1144832L; Hash='1d9a7611f3de2904050fe23aeeacc861db3799e5d3d6d1e54cc39b84ad80d5bc'}
    @{Name='TurboToyRacers_Data/Managed/Unity.InternalAPIEngineBridge.004.dll'; Size=5120L; Hash='491fabc82dac0670d7ab56c1517030ab9214a095e5439047eae806ff1d413bc4'}
    @{Name='TurboToyRacers_Data/Managed/Unity.InternalAPIEngineBridge.RenderPipelines.Core.Runtime.Shared.dll'; Size=4096L; Hash='db94d36a0f0f3a4387664a860c02feb349d43e47c4fdac387e343ad2a2b94b2f'}
    @{Name='TurboToyRacers_Data/Managed/Unity.Mathematics.dll'; Size=6144L; Hash='3f2affc701272f234edc39858c2fa67de8e60a3b9705c70f2c08aa679598285f'}
    @{Name='TurboToyRacers_Data/Managed/Unity.Multiplayer.Center.Common.dll'; Size=10752L; Hash='25b731a3b8c2eca18c03356b32127200765ed87f098773eff1a6be7bc699dd97'}
    @{Name='TurboToyRacers_Data/Managed/Unity.PathTracing.Runtime.dll'; Size=153600L; Hash='bc27a4a475f2e8d0831558feaccb05858bea87d3d039e1eebc1609ba336f4aa2'}
    @{Name='TurboToyRacers_Data/Managed/Unity.Pipeline.Attributes.dll'; Size=5632L; Hash='91fea8ccce7074134502f697f1f5c90831d4037fd378be220f29a7fd14a168a6'}
    @{Name='TurboToyRacers_Data/Managed/Unity.RenderPipeline.Universal.ShaderLibrary.dll'; Size=9216L; Hash='21c9c49fe81a86c5bd484da48c06285c0371f4753125e17ad5d0e10eb70f81f9'}
    @{Name='TurboToyRacers_Data/Managed/Unity.RenderPipelines.Core.Runtime.Shared.dll'; Size=12800L; Hash='168d9a6a46267416952838158a14c2d281a59a87443e870a0469408dab926b59'}
    @{Name='TurboToyRacers_Data/Managed/Unity.RenderPipelines.Core.Runtime.dll'; Size=1138176L; Hash='dd4ccbee4156e292da7e8eb36a583f4e291da4aabf39c3501ffe865e8d60d2a2'}
    @{Name='TurboToyRacers_Data/Managed/Unity.RenderPipelines.Core.ShaderLibrary.dll'; Size=4608L; Hash='9c7a5a9ef7b9c81df3d9290447099919b43d1d9e4e1259ede133a3369752dad1'}
    @{Name='TurboToyRacers_Data/Managed/Unity.RenderPipelines.GPUDriven.Runtime.dll'; Size=281088L; Hash='ad9f8db35c06dcb8e0b8c288e79bbbeb46274a67421f088afa55a954c575cf00'}
    @{Name='TurboToyRacers_Data/Managed/Unity.RenderPipelines.ShaderGraph.ShaderGraphLibrary.dll'; Size=4608L; Hash='18f81aff000eb69f443d63359a6edc6fa558085d6011c8d103276813f176b84e'}
    @{Name='TurboToyRacers_Data/Managed/Unity.RenderPipelines.Universal.2D.Runtime.dll'; Size=211456L; Hash='04747b7c071b1909154c52692bee9a7c6b8428d0305526a7f149f4f766d15e9b'}
    @{Name='TurboToyRacers_Data/Managed/Unity.RenderPipelines.Universal.Config.Runtime.dll'; Size=5632L; Hash='0d886bb3b77deaae8d7280be005ce063d3db00ea4b39aa09b72f98b84a259753'}
    @{Name='TurboToyRacers_Data/Managed/Unity.RenderPipelines.Universal.Runtime.dll'; Size=757760L; Hash='359bad366eaff79bc24758926f8bc784dc133b08caa13ed75c6218b21cca5aa2'}
    @{Name='TurboToyRacers_Data/Managed/Unity.RenderPipelines.Universal.Shaders.dll'; Size=4608L; Hash='16cd32294f81898fd916877125998d3c285dcf576b4851a5b7b428f0fd5f066c'}
    @{Name='TurboToyRacers_Data/Managed/Unity.Scripting.dll'; Size=68016L; Hash='0e1c5124b41abd055f149e818c955be34b33ef3b3b30c93fbda076c8928c395a'}
    @{Name='TurboToyRacers_Data/Managed/Unity.SurfaceCache.Runtime.dll'; Size=4096L; Hash='79964e868a306f023f3440cabb46ebb15ba1dcf72ec24cd4fa9af9bd42cf3b10'}
    @{Name='TurboToyRacers_Data/Managed/Unity.TextMeshPro.dll'; Size=449536L; Hash='08329db8b840b2018f57c5f5d22e902520b1317f9deb310e7c1477d9281f4ccf'}
    @{Name='TurboToyRacers_Data/Managed/Unity.UnifiedRayTracing.Runtime.dll'; Size=99328L; Hash='f1112fa0cc3fa2913e9278188c8ad944693478cfcc45d810bf997487cd96f32b'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.AIModule.dll'; Size=86440L; Hash='d3cab6d28f31a69cf6a5e2df0f200f00aff841d32fc95f7a127b48de014bddc4'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.AMDModule.dll'; Size=21928L; Hash='19bfe7440979d143b963ab8d3544950d3e0cc57807c728b36c1a35e2655d29a0'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.ARModule.dll'; Size=27048L; Hash='a960d611d7044807b5680d149ec35e6f57ff0b0097f1afc267540fed723c7eec'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.AccessibilityModule.dll'; Size=49576L; Hash='88e2d5093906a25e9e23b6eab8483888e9f2b26b32cc515d70c83f3b9ac9878a'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.AdaptivePerformanceModule.dll'; Size=117672L; Hash='b5fa75afdae72bf655e7aa3e6623ff07bd2d73b72ff607cb8742179c516fe062'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.AndroidJNIModule.dll'; Size=120752L; Hash='8f24b47b71c50a2a5de949c77271c981f1dd223a369eb712978758abfc1155bf'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.AnimationModule.dll'; Size=218536L; Hash='f441829c5118946e83e6458752bc4c5540f902a42cc9d15418f2dc79f97bf39b'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.AssetBundleModule.dll'; Size=42408L; Hash='eabfcf38f61bdb6cbc1cc4971d87492a686101fb54b1c0a27f33bbfb70f5cd36'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.AudioModule.dll'; Size=142768L; Hash='27c130fe8b579bebedc9434adea705d9adcc5ead066043b7b9270d2dbdb1e1d7'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.ClothModule.dll'; Size=37296L; Hash='e3c7f6be9629101f17fdd0366551d5acbb9901ba3a15de124ae1055f664fb3a7'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.ClusterInputModule.dll'; Size=29104L; Hash='a1b8b271f2dbd1a722916fb85b70a1e03ca887bb4cadd39a70c9498c5c6883ee'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.ClusterRendererModule.dll'; Size=28080L; Hash='77682d6ae14eb82ae12dddd2b05c3272b8c38c323822cb1875d18585aa491d0b'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.ContentLoadModule.dll'; Size=46512L; Hash='9f3992e00a45a430a59b44c2e369bfa0455351685eecaadb505a1f1e89c82237'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.CoreModule.dll'; Size=1973672L; Hash='77e957ed886485c9357262d79c4756383822606aa8dbc6a6aaaf8db8e17db8ec'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.CrashReportingModule.dll'; Size=28080L; Hash='cf1c3816e5465e102d71648faf504e514d8df89ff2e437478be4f3b563e156e9'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.DSPGraphModule.dll'; Size=32688L; Hash='a17f443768fc82c2e0c0c9ef56b5191e127477c1385d587e8511e5085af65492'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.DirectorModule.dll'; Size=41896L; Hash='38a4f00f38c66228e73245c7ca1582018d1efde82cf18786ce86273ca42c9383'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.GIModule.dll'; Size=25512L; Hash='33fe122e90bfc0f05033a34ff9c54ed360a0f9d73a6dd8f417ceaeda94254a91'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.GameCenterModule.dll'; Size=45488L; Hash='2e14408d3d11af40892f6e4f6e6e5989c6e0e054d590d6103a1c62b5d0487ef7'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.GraphicsStateCollectionSerializerModule.dll'; Size=14248L; Hash='32dc5225c012ea9eb4a386b0037c506190ef2bc48ab0837834d2947c3954e8e1'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.GridModule.dll'; Size=32176L; Hash='6ea1caa0bcaaa4255a42636e4c42d2a615469fa1518870af683eafeaa89bb6b1'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.HierarchyCoreModule.dll'; Size=105392L; Hash='6b0d30f4ef55abcdc6d8b7b0b3cb3a71627e2393c05238d5a85aafb6f351be12'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.HierarchyModule.dll'; Size=100272L; Hash='ed65ce530e6feb7e6d543f356ef9718ce2629f07fed354d56ca0b1a4fa22cd04'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.HotReloadModule.dll'; Size=25520L; Hash='1e5c1267ffcf77b596f3287c7d27211378bf9140a997e569a17692804fa5a117'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.IMGUIModule.dll'; Size=188840L; Hash='67388404d65e714b767fc7bd215dee7353b310cd051f354e62f5e926361bb5f3'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.IdentifiersModule.dll'; Size=15280L; Hash='c2c97070159a29cc659fc99daa93551b39dbfa09d5fd084c066b9af2ca623d00'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.ImageConversionModule.dll'; Size=33704L; Hash='a5212bb407dab6eb570428c69ce77e8bd113526eed4b4fe25c493f05711fc875'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.InputForUIModule.dll'; Size=55720L; Hash='764db59d582b509e316b9440ef67ae60dd8790069f552c568a1ef4ffcb8cfe89'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.InputLegacyModule.dll'; Size=41392L; Hash='e91e45dd8ad58e7d9b8d168f384064a10f7c1f7fc6c2b3d49bfdc96429043ced'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.InputModule.dll'; Size=30632L; Hash='0f7081c594c15d201d621cf216a323a094fc0779188a492e0ac588da0031b2b0'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.InsightsModule.dll'; Size=15792L; Hash='b8571231c0755326bd024d50725ff5f04bb168bae2379361cdcc04e4419a0da2'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.JSONSerializeModule.dll'; Size=28080L; Hash='cda31ed0c821a3bab9040e617a482547d423002fb24e7676bb21157c960686fa'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.LocalizationModule.dll'; Size=28080L; Hash='68023a8a89f999d1e0ed1c08a46193b89195eafb9915f9ce997244259d88dc81'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.MarshallingModule.dll'; Size=97200L; Hash='935b1e9509ed7179bc707947d2c79194fb732e4a04778e2629ce0647078d2f24'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.MathematicsModule.dll'; Size=740776L; Hash='af8972de02d9bed2cce5fc5c59747818b59677629655a3bf756c72c1a36a01ce'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.MultiplayerModule.dll'; Size=17840L; Hash='eb904084ff8c01693eb2667499d48b7e0c06c8417e58fa09571332bbb9828a79'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.NVIDIAModule.dll'; Size=40360L; Hash='85729200f7f728fcc76bfce537bffad879c4773595615a6b4418d59d40c86731'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.ParticleSystemModule.dll'; Size=168872L; Hash='260be71d8fe10461ff957c36ada08fc80a868d5d9c5aa25abd4b721fbb1ba379'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.PerformanceReportingModule.dll'; Size=26544L; Hash='c404b588257ca09c6892fa6c3234880a5fcd03e135e30ed1b4c2a92d3c22a0c1'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.Physics2DModule.dll'; Size=222128L; Hash='29ec4b2fbeaa6c974e73dadcb693909ccbb44f6cb96bd26ae39a5a77bda5ca58'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.PhysicsBackendPhysXModule.dll'; Size=14256L; Hash='acee22c0b9bc9f9dfb6e6a1ed752d187037d7c171a50fe78124dee92061aa630'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.PhysicsCore2DModule.dll'; Size=441776L; Hash='80d44a62035712accaa56afda00ce8f137e04b465dc27aeb24ace5968f8b0286'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.PhysicsModule.dll'; Size=180144L; Hash='7232d53c5da517fdc523dea8938b095d32f11b6a5373b6a427fc38dd9ef742b4'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.PropertiesModule.dll'; Size=124336L; Hash='2819fb26630866847697ca451a2342da94a50e53880758a1dce8ffb2fd2bcdfd'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.RenderAs2DModule.dll'; Size=27056L; Hash='9d0e094c513b53ee5d3665c7a1303d8ea3d52991e84ce18450b6cfe5746687f1'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.RuntimeInitializeOnLoadManagerInitializerModule.dll'; Size=25520L; Hash='daed5545d857c5446acdfbeb440c432efcb4f5ce8c11399934c0097ed9800dd0'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.ScreenCaptureModule.dll'; Size=27568L; Hash='60276b0173b87b5aff01174fb955a2f209562e7cd76eebb0d3d5606599c13d2a'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.ScriptingModule.dll'; Size=27560L; Hash='405b54ce29b9da97162a0df4354137689fd70381f7642ebddd48c118fdda0a13'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.ShaderVariantAnalyticsModule.dll'; Size=25512L; Hash='4c1902dc9cec525090237d2d8a89275104fd9b351648c09a359614b26924cf6e'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.SharedInternalsModule.dll'; Size=36784L; Hash='1b9f296117bcbb7ab964415c49a189366b48fefb252ef03c702f045af33f488f'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.SpriteMaskModule.dll'; Size=29608L; Hash='8b2ade320169728a9590a5981ae2d6f6055c42a0e353bfbdc6554059c13bc598'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.SpriteShapeModule.dll'; Size=33704L; Hash='91d77b22edf0581a1ec515ef8484b34f4e3583e1100ba3e61d7342d721974ff2'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.StreamingModule.dll'; Size=27048L; Hash='6eaca3c074445b389275eb83b139c0512dbe217aa4cf8a5f326ebb24e81dafdb'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.SubstanceModule.dll'; Size=30640L; Hash='69e8fba991d9b49a5bbe4415482f49fa49aa59b56ba37087c2e1c3266530cb9e'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.SubsystemsModule.dll'; Size=42416L; Hash='bbbc619cdc76ddac4e91d7442747b23691f905d2818a223215bdb71a6c18096d'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.TLSModule.dll'; Size=33192L; Hash='196c624fd7e9981efd79c8e764e169edbdc0386613d7652ab2ef9df163367f22'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.TerrainModule.dll'; Size=131504L; Hash='d5140ec190dfd63f4cb1c66522adead6b43828ae36f84324254bf3792df0dbe8'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.TerrainPhysicsModule.dll'; Size=27056L; Hash='09d5b2caa713b19ef49f45f67134726570ff318196c09d4f645b6ec0342adc52'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.TextCoreFontEngineModule.dll'; Size=77736L; Hash='113cb2ff3db868f0a4aff19672660b5ac7b17f863ddf4fdd768aa0d080c9040a'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.TextCoreTextEngineModule.dll'; Size=330664L; Hash='1558e1375ebc0d36439aa8056aeba122949b6bd2e6eb48350b25254ffe4d70c7'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.TextRenderingModule.dll'; Size=38824L; Hash='5cd7c7736c70760d4e4f00a07c4de007641b67056fc8b002da619d7bc9d05041'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.TilemapModule.dll'; Size=75184L; Hash='f343e0782a8264013a7af6ee45526694690c1df6362e11f00626034f20035138'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.U2DRuntimeModule.dll'; Size=26536L; Hash='8a87388ddf1c4d24d3b5018e0795df892ee6af4e17730d09a03827bbddab0df2'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.UI.dll'; Size=276992L; Hash='39d05ad0c68442e8e09af2e1bb120e9355069096f83af5030a28465484dca88f'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.UIElementsModule.dll'; Size=2348464L; Hash='47c34c9f091673912272d4b54cfd47a8f17b73059cba30af7c9ccc3f799902a5'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.UIModule.dll'; Size=54184L; Hash='6e296408f75fdb3450bf2c6d3cb6831832885de825829452a89fc30d59fcbe33'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.UmbraModule.dll'; Size=25512L; Hash='21e5d822bbc03b55617d55c3a515f24e05488f8094b0998df65fa8ee531e4d80'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.UnityAnalyticsCommonModule.dll'; Size=35760L; Hash='ee854c89086b726b983995787d4457892a493d64eb996a5f7e0d748b3af21208'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.UnityAnalyticsModule.dll'; Size=60336L; Hash='67fc121403fa1d58fa86aee44cae2833ec14388c77e400c09420039a9fc4d48f'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.UnityConnectModule.dll'; Size=28592L; Hash='ee4ae272f8adca20b301f77d3df587677c0eefde19b9e4b218fd21a7bbe0ce52'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.UnityConsentModule.dll'; Size=16296L; Hash='8810500356c0481297b548ff77e6fc40e731d24a66b40fea2d8b1eb847f2eebb'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.UnityCurlModule.dll'; Size=27568L; Hash='7affe54309df1044d9cc186ddfe2396c47efcb4bf074744a52145cf2ecf33095'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.UnityWebRequestAssetBundleModule.dll'; Size=29608L; Hash='cc33940f166d870c95f0d347a6ff869bc84a489fccd2e7d8987535f3821b1e14'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.UnityWebRequestAudioModule.dll'; Size=29608L; Hash='5afc1968ee25820f101cd1d38a9121cb2074510ea906d9a879ff59818767b376'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.UnityWebRequestModule.dll'; Size=79280L; Hash='d820435b971f07c9f2bd16b30a87022b8297d3d71d2d9545c6fb380e8b96200a'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.UnityWebRequestTextureModule.dll'; Size=28592L; Hash='9da9cc959f73d5f4a2f37fca101c58ab1b76044455d0c19fd008f6ca53c21c3b'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.UnityWebRequestWWWModule.dll'; Size=36784L; Hash='d1863abbdc782ea454c2c58e72db70e97d5a05c0b282a2c619ec7c6736edd3a4'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.VFXModule.dll'; Size=81832L; Hash='ddc94bef8af1a359b7ac5d98cbe6375d12dd7de50ce3881ca4cde56bb1a6e8d0'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.VectorGraphicsModule.dll'; Size=227752L; Hash='48c282018ccd61518884a8cec61068278c5f3e819d02285601e29056d0480bda'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.VehiclesModule.dll'; Size=32680L; Hash='b0ffd5ae102b91d719cd7edf65676e1c33650b71177f48e56961b9aeecdaeb39'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.VideoModule.dll'; Size=48560L; Hash='6bd90485e326913a45772fec18aa106ff2d1268bd0fde296984ec7d1355be370'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.VirtualTexturingModule.dll'; Size=43440L; Hash='9e46f4316c04ccc55128b479c44cd06d71f3508a8a0869d332701ce577ce8407'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.WindModule.dll'; Size=27560L; Hash='86b44ac91017bdad66856534aab702b9b66201bc9c1c5e73d11a8e750bfe4ee9'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.XRModule.dll'; Size=95656L; Hash='f5d939e48336f97c30bb39f40207e305f1037c8cc93fff6ef6487d2fa08cd40e'}
    @{Name='TurboToyRacers_Data/Managed/UnityEngine.dll'; Size=210352L; Hash='aee0435065d85dfb2d8b23e2db3ef9da7a4a5dd065fdf25cb195178f9b4f40d6'}
    @{Name='TurboToyRacers_Data/Managed/mscorlib.dll'; Size=4632064L; Hash='f7698bd46af58d3ee9dac59a286cfedfd28e51f71c0fe3940671a3ccc7af5711'}
    @{Name='TurboToyRacers_Data/Managed/netstandard.dll'; Size=90112L; Hash='6ae62e082dc494a2433984177f60ca4db5fae69b1f360a8b33754172b310b8c5'}
    @{Name='TurboToyRacers_Data/Plugins/x86_64/TTRRaceTire.dll'; Size=131072L; Hash='6df21542ef6779b1602c1d8da19e42821b40cf3411884db2fe8e92f8d3160a71'}
    @{Name='TurboToyRacers_Data/Plugins/x86_64/lib_burst_generated.dll'; Size=448000L; Hash='d3d22406c1e72f2c2ab3aff82b9b413770c9923a1ea62e3d69aff00cb50309a8'}
    @{Name='TurboToyRacers_Data/Resources/unity default resources'; Size=5881648L; Hash='8a2af10a03beff92706eddcd6a8dbac8abddbee6866849123a79c21a03992661'}
    @{Name='TurboToyRacers_Data/Resources/unity_builtin_extra'; Size=398472L; Hash='ab4cda2e54e2aba72585c1a9bf191e721a293fb0ec0f5e9eab61be7904d14bd4'}
    @{Name='TurboToyRacers_Data/RuntimeInitializeOnLoads.json'; Size=13716L; Hash='1be666f77420406e365702b9d1be098240eb42d78eda23e1edaad7515a0130a4'}
    @{Name='TurboToyRacers_Data/ScriptingAssemblies.json'; Size=4462L; Hash='81f4a9aebafde34481dbb499037fa3f1c84daf4aa83695163f16530dbef5247d'}
    @{Name='TurboToyRacers_Data/StreamingAssets/AfterHoursCup/alpine_summit.mp4'; Size=14663972L; Hash='9815641e9e2a03bc643ceb65dcaee751e9dd44101c91eb1fd3b9809b2e4e9d25'}
    @{Name='TurboToyRacers_Data/StreamingAssets/AfterHoursCup/army_battlefield.mp4'; Size=9657735L; Hash='68eb81e2162865f8ec57da9d08833e204d6e11ba9b4e1b75b4ad894263d8603f'}
    @{Name='TurboToyRacers_Data/StreamingAssets/AfterHoursCup/attic_airstrip.mp4'; Size=10339787L; Hash='9e00a856f36927a50c99e69a2f20fc8e9a7317dac39724c73718b62ebb7dc5fd'}
    @{Name='TurboToyRacers_Data/StreamingAssets/AfterHoursCup/basement_blastway.mp4'; Size=12010726L; Hash='f4566f1f74feeb22f46894494093d4b1cf21f9c7c2597d8b2841e362497d1678'}
    @{Name='TurboToyRacers_Data/StreamingAssets/AfterHoursCup/bedroom_speedway.mp4'; Size=56220801L; Hash='a6f63d37190f6281069684c995d618bf42fec2c7f155eb061b2f2c677e33775a'}
    @{Name='TurboToyRacers_Data/StreamingAssets/AfterHoursCup/cloud_kingdom.mp4'; Size=14137763L; Hash='04830bef72073ac690753c6435a2b34d516f70ee3aa918408d7cb3684c374784'}
    @{Name='TurboToyRacers_Data/StreamingAssets/AfterHoursCup/comet_run.mp4'; Size=21791185L; Hash='69a9fa61657dd882c4f34cf85f657ff0bea6fa13815dcbbdfd2d1560b7c6f94d'}
    @{Name='TurboToyRacers_Data/StreamingAssets/AfterHoursCup/craft_table_circuit.mp4'; Size=12446810L; Hash='ffb3a3e9ff911eaf1245f8039f30cfaf377b5b3916444ad59922ad89b4159f55'}
    @{Name='TurboToyRacers_Data/StreamingAssets/AfterHoursCup/desert_mirage.mp4'; Size=19875515L; Hash='d967af4836739b3e14bbc3a6af0ad1d1f16dda2faf70f1460255b03e520acc06'}
    @{Name='TurboToyRacers_Data/StreamingAssets/AfterHoursCup/desktop_dash.mp4'; Size=13382933L; Hash='5a1b93546abd0e595d49b01d5d1ec0690e9018d618aa6672544bf73d303c007f'}
    @{Name='TurboToyRacers_Data/StreamingAssets/AfterHoursCup/earth_orbit.mp4'; Size=12916452L; Hash='8ff91a1f941179080c50cf8b8be3bcd675268c45e243b025b1bc16cd9d79f471'}
    @{Name='TurboToyRacers_Data/StreamingAssets/AfterHoursCup/ending.mp4'; Size=24689024L; Hash='3e1fa005d12bedf74702089d615b2995bb67640f1980031d613fe6e483dc0494'}
    @{Name='TurboToyRacers_Data/StreamingAssets/AfterHoursCup/europa_ice.mp4'; Size=16775117L; Hash='ea8252898597fc5fc94f62a78f1895256a5b21ebba0334c59be1f787068b0b41'}
    @{Name='TurboToyRacers_Data/StreamingAssets/AfterHoursCup/forest_wildlife.mp4'; Size=11893489L; Hash='1c361e8d02a0b05d0768f2c089dc64b576596e10e1fa93ef424f254dfc0eebbb'}
    @{Name='TurboToyRacers_Data/StreamingAssets/AfterHoursCup/garage_grand_prix.mp4'; Size=28765222L; Hash='76dc9b19526f80703d3031386b9bb05c98f1adfe6e34a752b465eb9f1cd1740d'}
    @{Name='TurboToyRacers_Data/StreamingAssets/AfterHoursCup/jungle_canopy.mp4'; Size=13272237L; Hash='e979676beb635f76987f3dcf63227a1f46499a0aec59314a656b53b8d1e15682'}
    @{Name='TurboToyRacers_Data/StreamingAssets/AfterHoursCup/kitchen_counter_rally.mp4'; Size=14880496L; Hash='c0a1cd02077d70d18a9beff1e4f7cd01465f4b9f3e33ed8cb749379f3ee8db85'}
    @{Name='TurboToyRacers_Data/StreamingAssets/AfterHoursCup/laundry_lane.mp4'; Size=17898235L; Hash='5519da8a8b1acdc8e8eb4cd38f63e755f9d8fb2d48d4c44b9d5c4a85e93833d9'}
    @{Name='TurboToyRacers_Data/StreamingAssets/AfterHoursCup/lunar_outpost.mp4'; Size=12341121L; Hash='0841848d807a682c75377a8208873c90bacb700ae587de275406137ce9ba9d34'}
    @{Name='TurboToyRacers_Data/StreamingAssets/AfterHoursCup/mars_canyon.mp4'; Size=20447060L; Hash='afb502e4714be5921c685f83e5eda623d2a1bd1e72dc6fbc12218e87e32286fc'}
    @{Name='TurboToyRacers_Data/StreamingAssets/AfterHoursCup/mercury_basin.mp4'; Size=16503118L; Hash='282147f8da8e9ebd61d6398de7808d2eb865585315402ee3f8973401ec07d1e2'}
    @{Name='TurboToyRacers_Data/StreamingAssets/AfterHoursCup/nebula_cruise.mp4'; Size=24403964L; Hash='4aa894ab6c0d1526ba125bf889a8ef801064cacb332d8eb756756c7634d7191c'}
    @{Name='TurboToyRacers_Data/StreamingAssets/AfterHoursCup/neptune_storm.mp4'; Size=18528386L; Hash='7945b67a3c351a62f123372f1e42190548651c2b3f65a4589c37db201819430c'}
    @{Name='TurboToyRacers_Data/StreamingAssets/AfterHoursCup/ocean_float.mp4'; Size=13660900L; Hash='02557bb68c0e8c974697293eb41d6d6167e864464127e6b0ed100ddad57f7fd3'}
    @{Name='TurboToyRacers_Data/StreamingAssets/AfterHoursCup/pencil_case_pass.mp4'; Size=14331620L; Hash='524d5db05e756dacf97b7c6c3eb6e4a572450c6c66b4bac4ad643d35f78dad46'}
    @{Name='TurboToyRacers_Data/StreamingAssets/AfterHoursCup/titan_lakes.mp4'; Size=11166703L; Hash='943996edb729075b5eb5bd4230c462d700662ab43c5eb419806207870db9d987'}
    @{Name='TurboToyRacers_Data/StreamingAssets/AfterHoursCup/toy_box_turnpike.mp4'; Size=15772560L; Hash='8b0c42f8577a5de17e1d538b1263fdb3ce21390b289ea51ef1ec63829699a7f1'}
    @{Name='TurboToyRacers_Data/StreamingAssets/AfterHoursCup/undersea_reef.mp4'; Size=25554995L; Hash='142ee35561f0173da1053ec68ccbb79e7bad22ddc0a30868ec44cd523a27611d'}
    @{Name='TurboToyRacers_Data/StreamingAssets/AfterHoursCup/venus_skies.mp4'; Size=11790156L; Hash='94dc85c3309ff81bcf240f49370cf2fa2ac77bf23eab4053a257f9777a01dc54'}
    @{Name='TurboToyRacers_Data/StreamingAssets/AfterHoursCup/volcano_caldera.mp4'; Size=11894162L; Hash='a98e90e2e8190ef43361fac2ab5a049a81cbd291cc0135fd38c3f28bdfc50135'}
    @{Name='TurboToyRacers_Data/StreamingAssets/AfterHoursCup/waterfall_canyon.mp4'; Size=19365209L; Hash='4afcfb5e3e28f385e642829ce50c7a26cacd87b30968e685d5bd3cbefe793641'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Art50_SOURCE_CREDITS.txt'; Size=775L; Hash='4830383f74539cf4f5633dbe953b6fedf47a1ef8cb67e11d00d11399eed9a9c5'}
    @{Name='TurboToyRacers_Data/StreamingAssets/RaceLoading/Loading.png'; Size=98753L; Hash='b137b339b0909e6aba1666871f3cd918a4feecbe487b855988aed75b23bc27ea'}
    @{Name='TurboToyRacers_Data/StreamingAssets/RaceLoading/RaceTire.png'; Size=1092182L; Hash='47784e4548ed4038da3c60d396d6ca8b6b41ff8ebb145927b9d874783c08566c'}
    @{Name='TurboToyRacers_Data/StreamingAssets/RaceLoading/SpeedLines.png'; Size=768782L; Hash='ebe0f8c2c3f7c44ef3eb4906de51eeb8edb5ee2b5536bff98a82c6c0895a4419'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Imported/Attic Airstrip.ttrtrack'; Size=1176569L; Hash='1521c04b3dff9165e9eceaeb6daff9f49817aa6cb8f71c8d5d402d60f288027a'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Imported/Attic Airstrip_preview.png'; Size=12193L; Hash='8571378289f2f9a5a881bc274d76b0cf5f2e21e818d1126bba1421600f8223ff'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Imported/Basement Blastway.ttrtrack'; Size=1244014L; Hash='911bcb12d5583b069754d4594f881c851e3deaf85701eb35040160dda160529e'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Imported/Basement Blastway_preview.png'; Size=12994L; Hash='9a4461ff70053c500c46c2df97328e609e3ccd83879221990cd9a1e527a00599'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Imported/Bedroom Speedway.ttrtrack'; Size=795345L; Hash='1dd64f206885b94b4fbc0fa1e8664095d5add238ad5b624adfa8764c37cd183c'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Imported/Bedroom Speedway_preview.png'; Size=11841L; Hash='d29b1c405a93d5f6f37f785b8f7a6f3fc9b3503244430876befa4521b276175d'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Imported/Craft Table Circuit.ttrtrack'; Size=1202013L; Hash='1b7c38322bcfd2f23f68553ad339071c575d501c726e9f85a533fb80b732c09b'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Imported/Craft Table Circuit_preview.png'; Size=17078L; Hash='6a51a73ca43091e30217e9c56152fa1e841cf946d1932a89c05522935230b8f5'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Imported/Desktop Dash.ttrtrack'; Size=904546L; Hash='2511c740ca2eba60fb0b7932bfaeda784c2832e97cb39ad4fcde4c08ec082ad8'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Imported/Desktop Dash_preview.png'; Size=14931L; Hash='958a70513fa1e9c25b4d7be20e6402c3b1e56aadc10d44a3035b5c363d3cc776'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Imported/Garage Grand Prix.ttrtrack'; Size=1023998L; Hash='35c9ac1dd193506d99080bad70d426780c4c63c05318ee7d5cab386c21700520'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Imported/Garage Grand Prix_preview.png'; Size=12841L; Hash='6bd39882d00c1274910dff6c5a4e5a483c51dc27def3c4ecd64f12d7a18fffa2'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Imported/Kitchen Counter Rally.ttrtrack'; Size=1012589L; Hash='24e280d975fe9b9c22beb07e354e1a02c5034803b238d82cbfc78aed0a82ef95'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Imported/Kitchen Counter Rally_preview.png'; Size=14382L; Hash='b2b16254f7475713cf7bf1c63cdfb409133a99cbcdaf0b3603dba863ef7933a8'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Imported/Laundry Lane.ttrtrack'; Size=968579L; Hash='11a1e6e95fb3d48358dfa10a652f18150cf10d5a288b4d538a0d98503f42c610'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Imported/Laundry Lane_preview.png'; Size=15545L; Hash='4ac70ea29cc0d79529850e95efa3b77f717250ef58763fb48cca1101df417f02'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Imported/Pencil Case Pass.ttrtrack'; Size=1139150L; Hash='d974a6746becc03a2b1c53ef3697bd6c62cff84ddfeff4ca0c8f46080533028f'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Imported/Pencil Case Pass_preview.png'; Size=15145L; Hash='9790befd3bc1cb104550d46289faae569fe38b484e3210f9bfadb1373c24d7da'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Imported/Toy Box Turnpike.ttrtrack'; Size=1217246L; Hash='055c739cc5ee08e94212c9f316cd2f9881a47615dc68846336e9deaec02ca7aa'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Imported/Toy Box Turnpike_preview.png'; Size=11285L; Hash='9dfaa32da911748fa484ccd97bb341e4a37e377b6c2154e1f7b7846f6635dd58'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Production/Abyssal Reef.ttrtrack'; Size=1647406L; Hash='7ab70c2162bd9c629ebebc49c52f072701c6157072d648d88ea4b044d7d7fe0b'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Production/Abyssal Reef_preview.png'; Size=14412L; Hash='df089174578d414bca55bc8659c9faa4071713d895b39e14fef14edc2df28ac7'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Production/Alpine Avalanche.ttrtrack'; Size=1926290L; Hash='4688d152dc9ffafed926a2e779f5ee70afceda3e241ded126e8c0cb6b6355884'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Production/Alpine Avalanche_preview.png'; Size=15633L; Hash='5f2a86e2351ede4903f6f216c224f979f33590c9791615647472c72ddd1b2c7b'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Production/Attic Airborne.ttrtrack'; Size=6559826L; Hash='f01abd52e4cccf8a4fa0d1bda36b1ac5c6ae4bf405dd120e95dc43ccde3f0dbe'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Production/Attic Airborne_preview.png'; Size=16033L; Hash='9ddcc8b3a9213a8cc2444ba15c82489a89c97887a58608d3e527eb6bcb20a3ac'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Production/Basement Boiler Blast.ttrtrack'; Size=5930894L; Hash='29888fb189103e00825b7186621ee7d62fcf637e38027d3e255d537592154ad7'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Production/Basement Boiler Blast_preview.png'; Size=15353L; Hash='6646f78087de33ff59dda8cb94b869e4a1189962cc775f1091eb65a88c47ee21'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Production/Bedroom Bedlam.ttrtrack'; Size=6582510L; Hash='829d279a14b40ecb05f340a6c9aa241fa29156efcb64b676c804a788c794500f'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Production/Bedroom Bedlam_preview.png'; Size=15406L; Hash='8264edcb38202af4e452ee1ad2a64e369fe97bce476c600f35affcbe1cd40fe2'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Production/Caldera Rush.ttrtrack'; Size=1908176L; Hash='50b3e43ab3478557e5b0502e8d2d6887f6ad22b07fef4c9b4559d1710120a4f9'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Production/Caldera Rush_preview.png'; Size=16209L; Hash='2df6322d1717c5bc50e30d4c677c9f61a6705c3bb59908dc726ace52d908e7a3'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Production/Cascade Canyon.ttrtrack'; Size=1586547L; Hash='bdb3e129c99a93e7b0c69a90b7bde1883825da18ab78673b94f33bab10b63b41'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Production/Cascade Canyon_preview.png'; Size=14901L; Hash='5089f858590986c455328635493a9de9dee779a3877050a964d5d61d569055bb'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Production/Cloudtop Circuit.ttrtrack'; Size=1924755L; Hash='c58dd3dd7011fe955a0a101e8e6efb98ff8165355c1deab4f6a5ba1ed8e4b71a'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Production/Cloudtop Circuit_preview.png'; Size=14872L; Hash='d83c4a77f9adb1ed782df2ef7453145330e0e3f4051414f7f14dc3c26b1c2043'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Production/Comet Tail Run.ttrtrack'; Size=1694404L; Hash='db8d69e7dc1623c054e083000f9b40c23047a7d6c3ae3dfd61a544ec0d91b22e'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Production/Comet Tail Run_preview.png'; Size=14349L; Hash='f053d89f0658bfbbabf84f09d455cda52ab235ac2d3f411fcc3e1e978b973477'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Production/Countertop Calamity.ttrtrack'; Size=4932853L; Hash='62878c91b0823b16bf568e7f660e98403028e632bc1e0e64b93a84de1e12992d'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Production/Countertop Calamity_preview.png'; Size=16328L; Hash='f4deebb5919ed83ca4305fb1a7e10db348f38a07dd5fdcb02b7bc492aa9a8215'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Production/Craftroom Cardboard Clash.ttrtrack'; Size=4605189L; Hash='71bec4c554f258929a99947f5d0075de0cf4e2828413f8901de9bdfb8a899f57'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Production/Craftroom Cardboard Clash_preview.png'; Size=16084L; Hash='8d64fb70f9dcd5161acdedc4da18e86d28fffd79cd2805417bbe18b1461738be'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Production/Desktop Doodle Dash.ttrtrack'; Size=5342557L; Hash='dbb1b54479fe24f8f9c1bd6e2c954c55b87cac34d7033411cc9eff6258c0ef10'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Production/Desktop Doodle Dash_preview.png'; Size=16427L; Hash='5bddd12dddcddb0a85e3ff6c3d52d8f0b132eb03cd23e920cf90e420b3d3d66b'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Production/Europa Icebreak.ttrtrack'; Size=1634804L; Hash='c05b7a53cc7139d5d14036c813b0b47e21c8a308daeafc9a638aa226a49cad6c'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Production/Europa Icebreak_preview.png'; Size=14215L; Hash='3237fcad7c8f42233f12c3a03a5983a3b86e97c3e6e6cfade326ab7117b90bf7'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Production/Garage Gearstorm.ttrtrack'; Size=7224826L; Hash='222286823e2b8e49898a14629634b011383e607212d09e331d58f98dea8d5003'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Production/Garage Gearstorm_preview.png'; Size=16345L; Hash='ba08a998e4fb166e8c156c76588b6e44b1662fd73738b3d533a6e3255f32831f'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Production/Jungle Canopy Run.ttrtrack'; Size=1208385L; Hash='0f43d6f7ae9203d9c248b04c8c810e5e109222be85e0c3a6d071a4967b542f18'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Production/Jungle Canopy Run_preview.png'; Size=16334L; Hash='dfcebcfa94ddd91997a5fae9762278c8a4a0107b077ec6d1a0c6ab1023543f26'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Production/Laundry Basket Loop.ttrtrack'; Size=7060844L; Hash='869dd52a6f93c54801526d18e9d3865c8e4e6fac2a0217a3eb91c28b8d1025e7'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Production/Laundry Basket Loop_preview.png'; Size=16942L; Hash='6c3dab89f9a369a1df7a11521483d383f24c983b8cfa4a74fbce6d57cd424cab'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Production/Lunar Outpost.ttrtrack'; Size=1633880L; Hash='f1fcf06439173c18b6891b21e998d4cf44072172999f82c66a090e6ccb6e1cdd'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Production/Lunar Outpost_preview.png'; Size=14341L; Hash='d7760f4e4f3466a4188f4c6150325559e1503b4505083fe3ec87b8f2fd2ff68c'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Production/Mercury Furnace.ttrtrack'; Size=1673950L; Hash='075cd1cad84670818917c201ab5fa58ec4301e173c7674e04c70cee57b31a14f'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Production/Mercury Furnace_preview.png'; Size=13764L; Hash='698d5f432499b9e9c2d0912fad044337eec1149bae4b1c890c5c0a0aee2fde49'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Production/Mirage Dunes.ttrtrack'; Size=1580843L; Hash='c859894657548c43c4804cedc4be5424e82be862eaea08a12812f5d570c0480c'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Production/Mirage Dunes_preview.png'; Size=13493L; Hash='2b79ea988ff58c254da71d5a84e10016a71c4c0f6fce0d852319e7abfe49cd6e'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Production/Nebula Ribbon.ttrtrack'; Size=1701632L; Hash='b0aca317c346d2b29b5c035afde6d6338d067a88dd9eb8c1a854115f81d90d60'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Production/Nebula Ribbon_preview.png'; Size=13070L; Hash='8bf849260dcb0c055c9374f79f3f3b69fd94fddc2f9fe69f0d07bd50998578e2'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Production/Neptune Stormway.ttrtrack'; Size=1591091L; Hash='371ce1a3a9692f7664fb9c645895af13593f9bc331e7022b13ca694df5c56ea4'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Production/Neptune Stormway_preview.png'; Size=16171L; Hash='5cd74c009a86c53c16707395a5f15b66398d3989850b96ad6068cf3ff97963e4'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Production/Ocean Drift.ttrtrack'; Size=1688662L; Hash='06ac974a3c53f618af9ac998ffda951e8724fc8b22002a016f0284de0aaf9b0c'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Production/Ocean Drift_preview.png'; Size=16120L; Hash='e5c7d7d4cc85ebcc68cf69092cbedb5b6d3ec583220f198d634e78b2036be5c9'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Production/Orbital Grand Prix.ttrtrack'; Size=1263354L; Hash='e76870efda16eedcd0bb0581fd84ca2a10d072c9b2af9194b9e595e898dc9adf'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Production/Orbital Grand Prix_preview.png'; Size=12203L; Hash='873737185333f1c1a16e057d68da22ffa06cfb6a43d59e579b315f405b95593e'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Production/Pencilcase Panic.ttrtrack'; Size=4560312L; Hash='e27e44bb779e32a34b8cd2a2864ed934965d91a65c3e0fd85285c4f0468cc394'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Production/Pencilcase Panic_preview.png'; Size=15087L; Hash='d751a91f5c3c990ff7a62fb12b39380c469b147d6f98da93a9d7a318ab47447e'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Production/Plastic Patrol.ttrtrack'; Size=1338462L; Hash='a8f9d276bf05833c677267c09b771d98da8986e9e7e46d10116a8fa5386e1f08'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Production/Plastic Patrol_preview.png'; Size=13139L; Hash='4f57d887454b44e4179cbf65d293af0f2b5dc8210f16ea4bb3e043153e10a7b7'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Production/Red Planet Rally.ttrtrack'; Size=1691036L; Hash='30797aa7ce9181de7918382529c3bef138ed7c70a463d66275235c82267f1856'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Production/Red Planet Rally_preview.png'; Size=15062L; Hash='a1164ee197e0b92a198048ba5e3beae26929d288edddb2610dee1dc795a864df'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Production/Titan Lakes.ttrtrack'; Size=1568759L; Hash='3c574305b227b4206342d481f164b3c3a97052e881364493d240ae5a7f42bd0a'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Production/Titan Lakes_preview.png'; Size=15071L; Hash='b2ac6b30b238135f054bcc8f4482b6f91d9d8d1cab7a2b10ed14eda58108d593'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Production/Toybox Turbo Trouble.ttrtrack'; Size=4415876L; Hash='090b0106e69358b551ddb35aff0d2fedca7b9c9fa61711dbacf036c303cef1ce'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Production/Toybox Turbo Trouble_preview.png'; Size=14748L; Hash='338b9f8454f99b563205fd83a7e1bbb2f95f253b673a3bcab15480c6a2609b3d'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Production/Venus Cloudway.ttrtrack'; Size=1627642L; Hash='360ffa132da37b8ec4556e973a649c02f3bb019a9caa9a7557e61b6c376ab740'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Production/Venus Cloudway_preview.png'; Size=13547L; Hash='0405a72cd202b7ef0491b49a76a79f531c73319cc03288e381022e6b4612ecc4'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Production/Wildwood Trail.ttrtrack'; Size=1584610L; Hash='60e9b0d59bfb01375a62ba6eaf6bde5d13b4e138f49757d363bdb6d2b78b74a9'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Production/Wildwood Trail_preview.png'; Size=14962L; Hash='fcbc74148c2ab8d08979d7a57cca14b171e58a8d6baeaf6f5de977451e98f3a3'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/Production/track_catalog.json'; Size=19701L; Hash='ed21c42b0f1ffee1d3410c3f34d76982c73ca121d87483fd291e99cf00f39994'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/ProductionPending/Attic Airborne.ttrtrack'; Size=6559826L; Hash='f01abd52e4cccf8a4fa0d1bda36b1ac5c6ae4bf405dd120e95dc43ccde3f0dbe'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/ProductionPending/Attic Airborne_preview.png'; Size=16033L; Hash='9ddcc8b3a9213a8cc2444ba15c82489a89c97887a58608d3e527eb6bcb20a3ac'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/ProductionPending/Basement Boiler Blast.ttrtrack'; Size=5930894L; Hash='29888fb189103e00825b7186621ee7d62fcf637e38027d3e255d537592154ad7'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/ProductionPending/Basement Boiler Blast_preview.png'; Size=15353L; Hash='6646f78087de33ff59dda8cb94b869e4a1189962cc775f1091eb65a88c47ee21'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/ProductionPending/Bedroom Bedlam.ttrtrack'; Size=6582510L; Hash='829d279a14b40ecb05f340a6c9aa241fa29156efcb64b676c804a788c794500f'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/ProductionPending/Bedroom Bedlam_preview.png'; Size=15406L; Hash='8264edcb38202af4e452ee1ad2a64e369fe97bce476c600f35affcbe1cd40fe2'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/ProductionPending/Countertop Calamity.ttrtrack'; Size=4932853L; Hash='62878c91b0823b16bf568e7f660e98403028e632bc1e0e64b93a84de1e12992d'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/ProductionPending/Countertop Calamity_preview.png'; Size=16328L; Hash='f4deebb5919ed83ca4305fb1a7e10db348f38a07dd5fdcb02b7bc492aa9a8215'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/ProductionPending/Craftroom Cardboard Clash.ttrtrack'; Size=4605189L; Hash='71bec4c554f258929a99947f5d0075de0cf4e2828413f8901de9bdfb8a899f57'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/ProductionPending/Craftroom Cardboard Clash_preview.png'; Size=16084L; Hash='8d64fb70f9dcd5161acdedc4da18e86d28fffd79cd2805417bbe18b1461738be'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/ProductionPending/Desktop Doodle Dash.ttrtrack'; Size=5342557L; Hash='dbb1b54479fe24f8f9c1bd6e2c954c55b87cac34d7033411cc9eff6258c0ef10'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/ProductionPending/Desktop Doodle Dash_preview.png'; Size=16427L; Hash='5bddd12dddcddb0a85e3ff6c3d52d8f0b132eb03cd23e920cf90e420b3d3d66b'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/ProductionPending/Garage Gearstorm.ttrtrack'; Size=7224826L; Hash='222286823e2b8e49898a14629634b011383e607212d09e331d58f98dea8d5003'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/ProductionPending/Garage Gearstorm_preview.png'; Size=16345L; Hash='ba08a998e4fb166e8c156c76588b6e44b1662fd73738b3d533a6e3255f32831f'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/ProductionPending/Laundry Basket Loop.ttrtrack'; Size=7060844L; Hash='869dd52a6f93c54801526d18e9d3865c8e4e6fac2a0217a3eb91c28b8d1025e7'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/ProductionPending/Laundry Basket Loop_preview.png'; Size=16942L; Hash='6c3dab89f9a369a1df7a11521483d383f24c983b8cfa4a74fbce6d57cd424cab'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/ProductionPending/Pencilcase Panic.ttrtrack'; Size=4560312L; Hash='e27e44bb779e32a34b8cd2a2864ed934965d91a65c3e0fd85285c4f0468cc394'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/ProductionPending/Pencilcase Panic_preview.png'; Size=15087L; Hash='d751a91f5c3c990ff7a62fb12b39380c469b147d6f98da93a9d7a318ab47447e'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/ProductionPending/Toybox Turbo Trouble.ttrtrack'; Size=4415876L; Hash='090b0106e69358b551ddb35aff0d2fedca7b9c9fa61711dbacf036c303cef1ce'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/ProductionPending/Toybox Turbo Trouble_preview.png'; Size=14748L; Hash='338b9f8454f99b563205fd83a7e1bbb2f95f253b673a3bcab15480c6a2609b3d'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Tracks/track_menu_index.json'; Size=361624L; Hash='1799f4614e1d04adf1f1d337ff6931c469c7fa37a369a5694ca7c3344446b8e5'}
    @{Name='TurboToyRacers_Data/StreamingAssets/Video/TurboToyRacers_Intro.mp4'; Size=67429612L; Hash='43d4683c60d4b686c25bd3c59bbcaa40976ce28a0cf9b7097014f2ac866943be'}
    @{Name='TurboToyRacers_Data/app.info'; Size=26L; Hash='7ea75dd4bc2c8ed6023cb32786bae65bad14e6726edc7eb194854e51b3fd7182'}
    @{Name='TurboToyRacers_Data/boot.config'; Size=156L; Hash='536a3bd2c0eb4e630c92707b0352855d4a7509102b8530c8c0b78fd019cb6233'}
    @{Name='TurboToyRacers_Data/globalgamemanagers'; Size=1697604L; Hash='f5820fe3e123600a75d386e1de6a894d4beea8940b06eaa26379c42c0a461892'}
    @{Name='TurboToyRacers_Data/globalgamemanagers.assets'; Size=931836L; Hash='e7fa681b038e088e254b8f558cfe89ca0895175553d8dbb679a7f09a503cf30b'}
    @{Name='TurboToyRacers_Data/globalgamemanagers.assets.resS'; Size=5716192L; Hash='f2e891f1a2eca090fd71651b299b57c89b6f16599aee6dd338e290ba791e314b'}
    @{Name='TurboToyRacers_Data/level0'; Size=1152L; Hash='07a4a6290cdba1c46f1c392be49d69f9d7472e7e766ca78d6a136360f55f8d09'}
    @{Name='TurboToyRacers_Data/level1'; Size=243440L; Hash='1a5ec43c09d12d804f5ec5d6d21ba79fc0ccc573b258aaa855e0842d13bb1149'}
    @{Name='TurboToyRacers_Data/level2'; Size=66980L; Hash='e32ba9fb05a5ada8a2ab0f8a8cc4d2e27b3cbb3dddc8cd0a1c0670d2b1aba192'}
    @{Name='TurboToyRacers_Data/level3'; Size=66980L; Hash='e32ba9fb05a5ada8a2ab0f8a8cc4d2e27b3cbb3dddc8cd0a1c0670d2b1aba192'}
    @{Name='TurboToyRacers_Data/resources.assets'; Size=1199287316L; Hash='3c30d33eda91413dce05804092d3c0992a8bae0b8b2ecd4dd1f00cb5b52c0137'}
    @{Name='TurboToyRacers_Data/resources.assets.resS'; Size=2981281184L; Hash='0b909b0f3b086eef270e054b97201b2163832abbd5bf9e293e5a1deb9684ed88'}
    @{Name='TurboToyRacers_Data/resources.resource'; Size=184003872L; Hash='af1a80d8eb07c30b112ee47a8ba11876b4e0f8c98d000aa6f5fefff98549c7ba'}
    @{Name='TurboToyRacers_Data/sharedassets0.assets'; Size=7920L; Hash='3d4e9526322c848a4245e4abf2bd1da3dedea1f8b7644efc9f0a0d7115798c50'}
    @{Name='TurboToyRacers_Data/sharedassets0.assets.resS'; Size=524288L; Hash='87a4847eade1de49f6aac782a74b9929acbdb3c0f8b36d7750474215f1880479'}
    @{Name='TurboToyRacers_Data/sharedassets1.assets'; Size=2048L; Hash='c431951cc1792e9f02a1199cefc6c7b7c8e7cf2b23c8be3de806734c1b61bf68'}
    @{Name='TurboToyRacers_Data/sharedassets2.assets'; Size=27664L; Hash='e1d0f2dfc688f6cbe6613de728d6e48ce48d0a0653f6f45e241d75b238178f38'}
    @{Name='TurboToyRacers_Data/sharedassets3.assets'; Size=897L; Hash='47a5c47cfdf7cee7364c986f89a27a137e61075125111fb51e8f5af5be4f5717'}
    @{Name='UnityCrashHandler64.exe'; Size=1723824L; Hash='12482768adfbf313a0506af5391df4ad738184c142d0c87cb7dc33eb07f17878'}
    @{Name='UnityPlayer.dll'; Size=37099952L; Hash='dbacf5deb74cedda61c2777e9b3fecf2e12678e4798a682b74a3ae7e2c4bd781'}
    @{Name='dstorage.dll'; Size=206904L; Hash='cae65787f61514bec6f012f44546e68b19e39d8854a9ab52af813370d44b272a'}
    @{Name='dstoragecore.dll'; Size=1482784L; Hash='cf85b19a92a8276f8baca0db9bbcd60735bad50768deb303d310e84d5f4fdd11'}
)
$Pieces = @(
    @{Name='Update.tdp.001'; Size=737280L; Hash='b5ae856815b02b8874dc1c1c5bd7611ba2bbff5027a562b1b5ac64a2a4465cbb'}
    @{Name='Update.tdp.002'; Size=737280L; Hash='70ad1a9913ff20cabbca29215fbfdf7e6a945d934d150a6d6508b7f0a6b80f54'}
    @{Name='Update.tdp.003'; Size=737280L; Hash='8fc22dcfd1fa7196087f61f87554e3f3252b99edc368bc358fcb7df29de936e5'}
    @{Name='Update.tdp.004'; Size=737280L; Hash='2cfbfc089c1daeb55d3857edc41d5669f74fa555954b077e64926e846a837d5d'}
    @{Name='Update.tdp.005'; Size=737280L; Hash='cb399503dcea50c4cf0ce98e829fd7f75e4e7c95c37f9346bc91efb1a73794cc'}
    @{Name='Update.tdp.006'; Size=737280L; Hash='96753b4363381a8308d98e40e6be0363c297c8270aed5a6b519ebc3e14e0b8ae'}
    @{Name='Update.tdp.007'; Size=737280L; Hash='9134cbcca1b809a1d1859c2a3547c9791c80b7efcd5bd61571e83dd0c692bb96'}
    @{Name='Update.tdp.008'; Size=737280L; Hash='abc804cefafadc7512bb0e6d0182423d614f607b2dbdf1c8d0f782d97b7b3fa0'}
    @{Name='Update.tdp.009'; Size=737280L; Hash='3128dd9034dba0f58948b3b38549312797da5320e3d93329f693bf727a1632a1'}
    @{Name='Update.tdp.010'; Size=737280L; Hash='773d1d9dda49ee332d57a82f38d5f94210faad1cbcb24b9c29a4d9f46765e97a'}
    @{Name='Update.tdp.011'; Size=737280L; Hash='161d36d39b6e57779bd53ded66cc19941bf8e38d1ff08f39c0a2b7ab405235fb'}
    @{Name='Update.tdp.012'; Size=737280L; Hash='475c14177e3651d568dde76d2253271c9285fa76ff3de9cb4a50b1ff0161b8bf'}
    @{Name='Update.tdp.013'; Size=737280L; Hash='d1a224bdbdcfdef49ea6e3f7fc40cf52b2cae9928b39d64add4985515be2a61e'}
    @{Name='Update.tdp.014'; Size=737280L; Hash='e8ec345a82109bc4411fbfea58392b3acb863eac816b729011d9ef903c244695'}
    @{Name='Update.tdp.015'; Size=737280L; Hash='e31d566ad17fdc563d416cffdfb411a24d3d1277968c95e918158a01f2deb5d2'}
    @{Name='Update.tdp.016'; Size=737280L; Hash='2c8791688994d9b740c038bc3bf439391519845dc0733444697fb2c393d49b58'}
    @{Name='Update.tdp.017'; Size=737280L; Hash='40660875a8ba920730dacdf598d95c16d65180ea0a54591d2c508434ae8cbc54'}
    @{Name='Update.tdp.018'; Size=737280L; Hash='bc12da7bf5c89a04ceafc6a02bff185c2e84d2bb188a2cc6be811bc2267d9d3b'}
    @{Name='Update.tdp.019'; Size=737280L; Hash='fd711d77c776866282fb341c42125b9069fd98f9409e5fa8a596ac1b695c3476'}
    @{Name='Update.tdp.020'; Size=737280L; Hash='cb386f050efeb88f0fb0bab246809b30f50fc92e972970e069dbf7cd695c27b3'}
    @{Name='Update.tdp.021'; Size=737280L; Hash='aa60e1c49cc79464acf3766a17082f2525e33bf109e84d2321ec7f5aca9be910'}
    @{Name='Update.tdp.022'; Size=737280L; Hash='eb931c99ad92772b820dd55d504f378cbe0e185495a0d9e925d8325c7103890a'}
    @{Name='Update.tdp.023'; Size=737280L; Hash='0b898999f3f404071c74f1b0bf5a8377e25febad58ccbac4656eddeef29386fe'}
    @{Name='Update.tdp.024'; Size=737280L; Hash='dbe4abd3d082aca63bcfc62315176edf19188ef3ec99a9bd5c428df299787f1f'}
    @{Name='Update.tdp.025'; Size=737280L; Hash='3a27a4c84f5717db907f87166a551824690c23e7ffd279c48f6eba6b91bb3bd1'}
    @{Name='Update.tdp.026'; Size=737280L; Hash='874347204c58d0c1429cb7a5476b3b16b12273994b43abe41f36dca3ad05cd3b'}
    @{Name='Update.tdp.027'; Size=737280L; Hash='770f71a73ddbcf047d94de8e16546339db4967123eb5bbd3d7b01334b5c22511'}
    @{Name='Update.tdp.028'; Size=737280L; Hash='1070981d54352b6978c8827e50e6bbf45071aba16f7df77b0de48515e28be3ef'}
    @{Name='Update.tdp.029'; Size=737280L; Hash='38bc063565daa606808606ea9356a1e38ac94410cc378c90c6c17fd9c71b430b'}
    @{Name='Update.tdp.030'; Size=737280L; Hash='fbe49069c302c517e7d93432682e5697f7575cc9943e433ede900ca88dea9c38'}
    @{Name='Update.tdp.031'; Size=737280L; Hash='e603cf37c9ba9c5c63dfc6cb94b32b16c575899109fcc5839faa4ccfc9d7cc41'}
    @{Name='Update.tdp.032'; Size=737280L; Hash='0f214e43af45a729fff755415fe83be174d2e7d16572d5b53a25867984acf746'}
    @{Name='Update.tdp.033'; Size=737280L; Hash='46b7ced319b14d97972718160b4ec21574b3eb13e03b48f6cb9b9ef5168dd495'}
    @{Name='Update.tdp.034'; Size=737280L; Hash='fa220cb1ddb51f4bd011f0589da260fe5a5458c91511f659e8e5e645ca2e2698'}
    @{Name='Update.tdp.035'; Size=737280L; Hash='deed8d92839fbea8d10947abeb0485062532c107b80241608b0ac24260885eb7'}
    @{Name='Update.tdp.036'; Size=737280L; Hash='3c0ae53ebf6704d8b9a46253d0b92f6bf4ebb31691d5186c735e9ea430ce367a'}
    @{Name='Update.tdp.037'; Size=737280L; Hash='f21eafc136465245d1fe2ba2cae4ae85d04ed0e1b7efd67a0acac3d481a4cd32'}
    @{Name='Update.tdp.038'; Size=737280L; Hash='68ec9b4479bb3201f92456a3c4e4074c0ebc132e57a25f39b650af805e5462d7'}
    @{Name='Update.tdp.039'; Size=737280L; Hash='734a43db3a87d854ad37fde9c82d7e0e19b4c0813f4b431219788dd1293d88c7'}
    @{Name='Update.tdp.040'; Size=737280L; Hash='000f3a17c408563a6d8247a874064a35380e062c785aaf965e141fc4b23aa3ae'}
    @{Name='Update.tdp.041'; Size=737280L; Hash='a3e8c83acc475c1ac537c7671d0b50c90a23923af6753e165d520d28e97193d0'}
    @{Name='Update.tdp.042'; Size=737280L; Hash='32710ee90254a8ada0f7888de66156eff1cafb89766c793132a7930a65a0ec75'}
    @{Name='Update.tdp.043'; Size=737280L; Hash='d1831532e22483e48dd8a89adabfaa0a08bd61c4b9392275d4ee10059748a460'}
    @{Name='Update.tdp.044'; Size=737280L; Hash='1b230005aa3735c9d6d47b02dae0477dedb49875616f0f4dbb4a858ba301978b'}
    @{Name='Update.tdp.045'; Size=737280L; Hash='4207032d019a0cce83009c75f0a591e9abfd88ea5905420d7b9a33e991946ba1'}
    @{Name='Update.tdp.046'; Size=737280L; Hash='b3e819257b6650a052255f6851a50e7cb522daeaf6cb4e324049b5166038922c'}
    @{Name='Update.tdp.047'; Size=737280L; Hash='92df6e95e81bedd238ce5ad9871b7a61ef2cbb61609cc4da5a6b15332c199110'}
    @{Name='Update.tdp.048'; Size=737280L; Hash='55f19c1a8bef5e6b6ff5293cbd511feca0e706ea342a1c4c8e335c14c490d802'}
    @{Name='Update.tdp.049'; Size=737280L; Hash='59451e4b97423abd8a0f452953da9d3febcc9c09a05642ecf779c2e9d987ea4c'}
    @{Name='Update.tdp.050'; Size=737280L; Hash='cb45e0eb54826b7e5435c9880c7f232253bdc1cf3cf52da4f6be9c4299d1effd'}
    @{Name='Update.tdp.051'; Size=737280L; Hash='f405c0de2174db59bdd516f37b19a2faa6a4453fdb14afcc2251f496f4630a13'}
    @{Name='Update.tdp.052'; Size=737280L; Hash='a609fa562210427ce49184207ea86cb105af5c5c764919557116969f2b7f4756'}
    @{Name='Update.tdp.053'; Size=737280L; Hash='ef7c48c60477755f3f916cc691ea48c584fd2f2c1a4597db06fd7c28961cfdad'}
    @{Name='Update.tdp.054'; Size=737280L; Hash='5e3c12ba38e15d1e857df95149ab02f6f79c92d6192e8b399690dc96f07b6e66'}
    @{Name='Update.tdp.055'; Size=737280L; Hash='0cf1cfc73176d18c5b2d54f1f4c2a846b910f52ece304f3891d01a67d3cbc062'}
    @{Name='Update.tdp.056'; Size=737280L; Hash='b89d1d390d1a8ff509af36efcc715a9d57b4157f1251018e0e4ca89182506d01'}
    @{Name='Update.tdp.057'; Size=737280L; Hash='59f3935dc3f528b25cb729db8d643e1342c34bc1422e7ba689100a3dd51deb22'}
    @{Name='Update.tdp.058'; Size=737280L; Hash='e0e180a910f68812ce6e899dd66460e09e9c91189ab63c7d9218aba5381eb31e'}
    @{Name='Update.tdp.059'; Size=737280L; Hash='1548e378b087d2dac2af4a6640cc098aff578dfee1fb12c1f954768435f66fd4'}
    @{Name='Update.tdp.060'; Size=737280L; Hash='79f14100dab0c5606d097f10cf902e2a44ac17f7a96b115592fafa588767d723'}
    @{Name='Update.tdp.061'; Size=737280L; Hash='5228be5ae1be4ebf420ffed6d62641841c62490d1e987fb382c979b58df83907'}
    @{Name='Update.tdp.062'; Size=737280L; Hash='54fd4865d45f685f400713478e602163e9604abaa1eef43ec7c8e708ea860d97'}
    @{Name='Update.tdp.063'; Size=737280L; Hash='ea27e21df5fcb0ec8c4cf17121783248047ffae58a96648cbdf079bf3d18a4a7'}
    @{Name='Update.tdp.064'; Size=737280L; Hash='843f3f36f798c457046e65f0d682e5d88907e5c9c121e830eb369f997506e334'}
    @{Name='Update.tdp.065'; Size=737280L; Hash='8c2c3867437b5ee5543eccfbbccd08097aee23ad28cf13ffabb01836a487065a'}
    @{Name='Update.tdp.066'; Size=737280L; Hash='fa5abe4ef0cb9ee47aa2e666f6dd0c1d427e0e1251901730e8252572023670ad'}
    @{Name='Update.tdp.067'; Size=737280L; Hash='3491dea4c33e6bf7cfc239e4f306dda8a81193f8d2fdea035552a309ea6a5dc7'}
    @{Name='Update.tdp.068'; Size=737280L; Hash='0941aa159292c4f71af3e74fdf459ce74c6fdb595821a018e4e6715a33237a3e'}
    @{Name='Update.tdp.069'; Size=737280L; Hash='79f1e3362aa18c3ec268ad4f9c3891bb243348b582a99b3fd563dbad8276aafc'}
    @{Name='Update.tdp.070'; Size=737280L; Hash='b0ff6bbd5feacf7727e2a803efa78a3a6771f67796673d76a45c666c7efe3221'}
    @{Name='Update.tdp.071'; Size=737280L; Hash='0b8ae26b4347c6079232230524c7e03a5f772d76f9d83ab285e003c66a0171af'}
    @{Name='Update.tdp.072'; Size=737280L; Hash='69a758e812f1e7615db88dfd6e28d04a4f2d602be7e06c8817a7d52e0b4af31e'}
    @{Name='Update.tdp.073'; Size=737280L; Hash='aa7ec7cab9ee86eb124beb06e365a3d9834db07093c86efeb5c5ff88f286b297'}
    @{Name='Update.tdp.074'; Size=737280L; Hash='8a406b5c629877dd9e61452ad55a7314d59a5d65956b00dbc8cc5d01a2939d65'}
    @{Name='Update.tdp.075'; Size=737280L; Hash='0cd95b1eef0ba826b96ab7faf845ba098fd92b81486b1a05c5ab7046792bfbff'}
    @{Name='Update.tdp.076'; Size=737280L; Hash='638ab1a808f9e4c6309ba9c831235d56983841d7a6c6c947ee21144a385a7754'}
    @{Name='Update.tdp.077'; Size=737280L; Hash='a9bfba502ae7ae1975fede25b2a96ceeab39fafcca710e7e08b5ce6dfed234c6'}
    @{Name='Update.tdp.078'; Size=737280L; Hash='1c80f719911a700b3e437a44b983fe8ce2b299abad6cfa45e42a3cf57bc591aa'}
    @{Name='Update.tdp.079'; Size=737280L; Hash='cfdb5730c43f73040cf93f9b4c587cb2a1879d5589cdf522018a27d8c42b591a'}
    @{Name='Update.tdp.080'; Size=737280L; Hash='6741bb54931a32d197dd0e262e758e5295c5bca7bd2f14488f81123e8668f4a7'}
    @{Name='Update.tdp.081'; Size=737280L; Hash='f8d5dea9e5e190c05dcadc7b6ee918e867ff23a53d36d83757b56143aa9dede9'}
    @{Name='Update.tdp.082'; Size=737280L; Hash='3f13cc6823616cbf028493042d1b5aa3d0ac1da6ff1dbe33cfa2152f7fcfffce'}
    @{Name='Update.tdp.083'; Size=737280L; Hash='d3bfd0ca90cbb7ab9b923525581875149617f8ae2d5f9c78957504b7195cd73f'}
    @{Name='Update.tdp.084'; Size=737280L; Hash='a5aaa9e183e790b82cec319fa92a381324e94a0c970538af9efcc270d244155c'}
    @{Name='Update.tdp.085'; Size=737280L; Hash='9a8d934ff7b7f7fbcec1355fad8e40c1d610dc10d08d4017f755bd0aaf7024f9'}
    @{Name='Update.tdp.086'; Size=737280L; Hash='cfe4d72df61e1a97d41777436f9cac4b2c115f329bc9833ac9edd00afd3ed0ec'}
    @{Name='Update.tdp.087'; Size=737280L; Hash='dd4069e554c8fa9cfe49bcdd90e18d5d3897ef370aedab9ee2d49ecabe7d92dd'}
    @{Name='Update.tdp.088'; Size=737280L; Hash='9de3830c24f6f3f218e97a0fbbbd60109cd78d9bc2e07f2bdbe7c0853b02545c'}
    @{Name='Update.tdp.089'; Size=737280L; Hash='80e4e8d30ea6099a6d2fc55ff889025c20fce452640850f38121a35aed270da9'}
    @{Name='Update.tdp.090'; Size=737280L; Hash='c80cf64f9b6aec71bfb2bf0a0f19f16cd44ebc8999f78c1683ace2b52b3579a2'}
    @{Name='Update.tdp.091'; Size=737280L; Hash='3eaf61429338372b6b0f44573821513e03c633ed3c18fb7a54887625950cf760'}
    @{Name='Update.tdp.092'; Size=737280L; Hash='b7804ad6d4b6776be0fe100f93c651adc1a2d9e1a827a5ea52f21a35aaa5fe35'}
    @{Name='Update.tdp.093'; Size=737280L; Hash='8c6d9862736a68102bc691ca677157bfc94c7fa4867ba5e68b495c668995d713'}
    @{Name='Update.tdp.094'; Size=737280L; Hash='8e012d88dbaf4d58fb988a9a59d648d473bbffc47171f0a62dfd14b693b4ce53'}
    @{Name='Update.tdp.095'; Size=737280L; Hash='183e60bfb186a9abfd00821109e8deea0194134f3e7e6272464f6aa2005f019b'}
    @{Name='Update.tdp.096'; Size=737280L; Hash='772a5a757c4fba4efd9fa23f1df4806c9bbe5819f633345f9f855eeae2d9df9f'}
    @{Name='Update.tdp.097'; Size=737280L; Hash='724b03bfe50f0a5cad231710770f5b366682a73949d1f44dab05238cb0b3d6f3'}
    @{Name='Update.tdp.098'; Size=737280L; Hash='4b7bbb56d88f373a40d8a44f3e4c7be99962fce282c47e6e315c9f65433531bb'}
    @{Name='Update.tdp.099'; Size=737280L; Hash='80e5f9b6ed656a2d719a0d5043e8e84da60249fdd0075b7c90c8d37d4fbdf867'}
    @{Name='Update.tdp.100'; Size=737280L; Hash='5a11cb5bf0031127bd4f81bb06999d956cd4b62616dca9e95aac145e718a1883'}
    @{Name='Update.tdp.101'; Size=737280L; Hash='bf91c9068db177f18b3e542076092384987b68b2787ece9c3a68f1aef7485b25'}
    @{Name='Update.tdp.102'; Size=90390L; Hash='15b95bd32195fefb06049b6998e175e04118296e86379baae57f3b1b49af055c'}
)
$DataHash = '009afdc979f0c15e2ad5e497b362db5b2f1a0f4ebbf7f3d3ae17d86fab22f610'
$DataSize = 74555670
$OutputHash = 'b7585f5ad32bb9ffb6a000ec38ee304ef32d03b90a9d6c5304d3a2ee75f1d0e9'
$OutputSize = 1625679872
$ReviewIdentity = $true
$ReviewCompany = 'TTRReview2412B'
$ReviewProduct = 'TTR Preview'
$ReviewInfo = '5ca4bac148d2cf3c337ccdab62efcb105ffbf11718ca1dd8fbb740e2e2c9c530'
$ReviewGlobal = '7a79acc63ffba721adc49f7b2f9eac1522364796375912f54a06560d7d28c34d'
$Block = 4194304

function Get-LocalFolder([string] $Value) {
    $p = $Value.Replace('/', '\')
    if ($p -notmatch '^[A-Za-z]:\\[^\\]' -or $p.Substring(3) -match '[:?*"<>|\[\]\x00-\x1F]' -or $p.Length -gt 200) {
        throw 'Use an absolute local folder on a drive, without wildcard or device syntax.'
    }
    if ($p.EndsWith('\')) { $p = $p.Substring(0, $p.Length - 1) }
    $root = $p.Substring(0, 3)
    $d = [IO.DriveInfo]::new($root)
    if ($d.DriveType -notin @('Fixed','Removable','Ram')) { throw 'Network and unknown drives are unsupported.' }
    foreach ($piece in $p.Substring(3).Split('\')) {
        if ($piece -match '(^$|[. ]$|~[0-9]|^(CON|PRN|AUX|NUL|COM[0-9]|LPT[0-9])(\.|$))') {
            throw 'Use a canonical path without reserved names, aliases or dot segments.'
        }
        $root = [IO.Path]::Combine($root, $piece)
        $flags = [IO.File]::GetAttributes($root)
        if (($flags -band [IO.FileAttributes]::ReparsePoint) -or -not ($flags -band [IO.FileAttributes]::Directory)) {
            throw 'Use real directories without junctions or links.'
        }
    }
    return $root
}

function Get-Digest([IO.Stream] $Stream) {
    $algo = [Security.Cryptography.SHA256]::Create()
    try {
        $Stream.Position = 0
        $digest = [BitConverter]::ToString($algo.ComputeHash($Stream)).Replace('-', '').ToLowerInvariant()
        $Stream.Position = 0
        return $digest
    } finally { $algo.Dispose() }
}

function Open-Checked([string] $Folder, [string] $Rel, [long] $Size, [string] $Expected) {
    $p = [IO.Path]::Combine($Folder, $Rel)
    $null = Get-LocalFolder ([IO.Path]::GetDirectoryName($p))
    $flags = [IO.File]::GetAttributes($p)
    if ($flags -band ([IO.FileAttributes]::ReparsePoint -bor [IO.FileAttributes]::Directory)) {
        throw "Links and directories are invalid inputs for $Rel."
    }
    $s = [IO.File]::Open($p, 'Open', 'Read', 'Read')
    try {
        if ($s.Length -ne $Size -or (Get-Digest $s) -cne $Expected) {
            throw "Wrong length or SHA-256 for $Rel. Use the matching unmodified base and data."
        }
        return $s
    } catch { $s.Dispose(); throw }
}

function Read-Fixed([IO.Stream] $Stream, [int] $Size) {
    $bytes = [byte[]]::new($Size)
    $pos = 0
    while ($pos -lt $Size) {
        $got = $Stream.Read($bytes,$pos,$Size-$pos)
        if ($got -le 0) { throw 'Short input.' }
        $pos += $got
    }
    return ,$bytes
}

function Copy-Fixed([IO.Stream] $Source, [IO.Stream] $Target, [long] $Size, [byte[]] $Buffer) {
    while ($Size -gt 0) {
        $want = [int][Math]::Min($Size, [long]$Buffer.Length)
        $got = $Source.Read($Buffer,0,$want)
        if ($got -le 0) { throw 'Unexpected end of data.' }
        $Target.Write($Buffer,0,$got)
        $Size -= $got
    }
}

function Get-Package([string] $Folder) {
    if ($DataSize -lt 12 -or $DataSize -gt 134217728 -or $Pieces.Count -lt 1 -or $Pieces.Count -gt 999) {
        throw 'Bad package limits.'
    }
    $names = @([IO.Directory]::EnumerateFileSystemEntries($Folder) | ForEach-Object {
        $leaf = [IO.Path]::GetFileName($_)
        if ($leaf.StartsWith('Update.tdp',[StringComparison]::OrdinalIgnoreCase)) { $leaf }
    })
    if ($names.Count -eq 1 -and $names[0] -ceq 'Update.tdp') {
        $files = @(@{ Name='Update.tdp'; Size=$DataSize; Hash=$DataHash })
    } elseif ($names.Count -eq $Pieces.Count) {
        $files = $Pieces
    } else { throw 'Use either one complete data file or all matching numbered parts.' }
    $ms = [IO.MemoryStream]::new([int]$DataSize)
    try {
        $i = 0
        foreach ($item in $files) {
            $i++
            if ($names -cnotcontains $item.Name -or $item.Size -le 0 -or $ms.Length + $item.Size -gt $DataSize) {
                throw "Missing, extra or invalid piece $i."
            }
            $infile = Open-Checked $Folder $item.Name $item.Size $item.Hash
            try { $infile.CopyTo($ms) } finally { $infile.Dispose() }
        }
        if ($ms.Length -ne $DataSize -or (Get-Digest $ms) -cne $DataHash) { throw 'Logical data hash failed.' }
        return $ms
    } catch { $ms.Dispose(); throw }
}

function Invoke-Reconstruction([IO.Stream] $Package, [IO.Stream] $Old, [IO.Stream] $OutFile) {
    $br = [IO.BinaryReader]::new($Package, [Text.Encoding]::ASCII, $true)
    $buffer = [byte[]]::new(1048576)
    try {
        if ([Text.Encoding]::ASCII.GetString($br.ReadBytes(8)) -cne 'TTRDATA1') { throw 'Unknown package.' }
        $count = $br.ReadUInt32()
        if ($count -lt 1 -or $count -gt 4096) { throw 'Invalid operation count.' }
        for ($i=0; $i -lt $count; $i++) {
            $op = $br.ReadByte()
            [long]$a = $br.ReadUInt32()
            [long]$b = $br.ReadUInt32()
            if ($op -eq 67) {
                if ($b -le 0 -or $a + $b -gt $Old.Length -or $OutFile.Position + $b -gt $OutputSize) {
                    throw 'Copy range out of bounds.'
                }
                $Old.Position = $a
                Copy-Fixed $Old $OutFile $b $buffer
            } elseif ($op -eq 68) {
                if ($a -le 0 -or $a -gt $Block -or $b -le 0 -or $b -gt $Block + 8192 -or
                    $Package.Position + $b -gt $Package.Length -or $OutFile.Position + $a -gt $OutputSize) {
                    throw 'Literal range out of bounds.'
                }
                $bytes = [IO.MemoryStream]::new($br.ReadBytes([int]$b), $false)
                try {
                    $z = [IO.Compression.DeflateStream]::new($bytes,[IO.Compression.CompressionMode]::Decompress)
                    try {
                        Copy-Fixed $z $OutFile $a $buffer
                        if ($z.ReadByte() -ne -1) { throw 'Unexpected extra decompressed bytes.' }
                    } finally { $z.Dispose() }
                } finally { $bytes.Dispose() }
            } else { throw 'Unknown operation.' }
        }
        if ($Package.Position -ne $Package.Length -or $OutFile.Position -ne $OutputSize) {
            throw 'Unconsumed or missing data.'
        }
        $OutFile.Flush($true)
        if ((Get-Digest $OutFile) -cne $OutputHash) { throw 'Reconstructed file did not match its pin.' }
    } finally { $br.Dispose() }
}

function Get-ReviewIdentity([IO.Stream] $App, [IO.Stream] $GlobalFile) {
    $ascii = [Text.Encoding]::ASCII
    $bytes = Read-Fixed $App 26
    $g = Read-Fixed $GlobalFile ([int]$GlobalFile.Length)
    if ($bytes[14] -ne 10 -or $ReviewCompany -cnotmatch '^[A-Za-z0-9]{14}$' -or
        $ReviewProduct -cne 'TTR Preview') { throw 'Invalid identity fields.' }
    $updated = $ascii.GetBytes("$ReviewCompany" + [char]10 + "$ReviewProduct")
    foreach ($field in @(@{ At=1352; Start=0; Length=14 },@{ At=1372; Start=15; Length=11 })) {
        if ([BitConverter]::ToUInt32($g,$field.At-4) -ne $field.Length) { throw 'Identity length mismatch.' }
        for ($j=0; $j -lt $field.Length; $j++) {
            $c = $bytes[$field.Start+$j]
            if ($c -lt 32 -or $c -gt 126 -or $g[$field.At+$j] -ne $c) { throw 'Identity field mismatch.' }
            $g[$field.At+$j] = $updated[$field.Start+$j]
        }
    }
    return @(@{ Rel=$InfoName; Bytes=$updated; Hash=$ReviewInfo },
             @{ Rel=$GlobalName; Bytes=$g; Hash=$ReviewGlobal })
}

function New-Folder([string] $Name) {
    if ([IO.Directory]::Exists($Name) -or [IO.File]::Exists($Name)) { throw 'Folder already exists.' }
    $null = Microsoft.PowerShell.Management\New-Item -Path $Name -ItemType Directory -ErrorAction Stop
    $null = Get-LocalFolder $Name
}

# The input list is fixed. No file is discovered from a game folder.
function Get-ManifestDigest([array] $Rows) {
    $text = [Text.StringBuilder]::new()
    $previous = ''
    $seen = [Collections.Generic.HashSet[string]]::new([StringComparer]::OrdinalIgnoreCase)
    if ($Rows.Count -ne $ExpectedCount) { throw 'Wrong number of pinned files.' }
    foreach ($r in $Rows) {
        if ($r.Name -cnotmatch '^[A-Za-z0-9_./ ()+-]{1,120}$' -or
            $r.Hash -cnotmatch '^[0-9a-f]{64}$' -or $r.Size -lt 0 -or
            [string]::CompareOrdinal($previous,$r.Name) -ge 0 -or -not $seen.Add($r.Name)) {
            throw 'Invalid file name, pin or manifest order.'
        }
        foreach ($segment in $r.Name.Split('/')) {
            if ($segment -match '(^$|[. ]$|^(CON|PRN|AUX|NUL|COM[0-9]|LPT[0-9])(\.|$))') {
                throw 'Invalid local file path in manifest.'
            }
        }
        $previous = $r.Name
        $number = ([long]$r.Size).ToString([Globalization.CultureInfo]::InvariantCulture)
        $null = $text.Append($r.Name).Append([char]9).Append($number).Append([char]9).Append($r.Hash).Append([char]10)
    }
    $m = [IO.MemoryStream]::new([Text.Encoding]::ASCII.GetBytes($text.ToString()),$false)
    try { return Get-Digest $m } finally { $m.Dispose() }
}

function Confirm-Composite([string] $NewRoot, [hashtable] $Unchanged) {
    $replacement = @{
        $DllName = @{Size=$OutputSize; Hash=$OutputHash}
        $InfoName = @{Size=26; Hash=$ReviewInfo}
        $GlobalName = @{Size=$ExpectedGlobalBytes; Hash=$ReviewGlobal}
    }
    $used = 0
    $rows = foreach ($item in $Inputs) {
        if ($replacement.ContainsKey($item.Name)) {
            $pin = $replacement[$item.Name]
            $stream = Open-Checked $NewRoot $item.Name $pin.Size $pin.Hash
            try {
                @{ Name=$item.Name; Size=$stream.Length; Hash=$pin.Hash }
                $used++
            } finally { $stream.Dispose() }
        } else {
            # Original bytes were checked and the very same file handles still deny writes.
            $stream = $Unchanged[$item.Name]
            if (-not $stream.CanRead -or $stream.Length -ne $item.Size) { throw 'Lost a base file.' }
            $item
        }
    }
    if ($used -ne 3 -or (Get-ManifestDigest $rows) -cne $CompositeHash) { throw 'Composite image verification failed.' }
}

if ((Get-ManifestDigest $Inputs) -cne $BaseHash) { throw 'Base manifest check failed.' }
$location = Get-LocalFolder $PSScriptRoot
$base = Get-LocalFolder $BaseRoot
if (($location+'\').StartsWith(($base+'\'),[StringComparison]::OrdinalIgnoreCase)) {
    throw 'Keep the recovery kit outside the base folder.'
}
$ancestor = [IO.DirectoryInfo]::new($location)
while ($null -ne $ancestor) {
    if ([IO.Directory]::Exists([IO.Path]::Combine($ancestor.FullName,$DataFolder))) {
        throw 'Move the kit outside any existing game folder.'
    }
    $ancestor = $ancestor.Parent
}
$final = [IO.Path]::Combine($location, 'Restored-' + $OutputHash.Substring(0,12))
if ([IO.File]::Exists($final) -or [IO.Directory]::Exists($final)) {
    throw 'The restored destination already exists. Move the kit into another empty folder.'
}
$work = [IO.Path]::Combine($location, 'Pending-' + [Guid]::NewGuid().ToString('N'))
if (($work + '\' + $DllName).Length -gt 230) { throw 'Use a shorter folder path.' }
$streams = @{}
$package = $null
$started = $false
try {
    Write-Output "Checking recovery data and $ExpectedCount original files. This can take several minutes."
    $package = Get-Package $location
    foreach ($item in $Inputs) {
        $streams[$item.Name] = Open-Checked $base $item.Name $item.Size $item.Hash
    }
    $identities = @()
    if ($ReviewIdentity) {
        $identities = @(Get-ReviewIdentity $streams[$InfoName] $streams[$GlobalName])
        foreach ($identity in $identities) {
            $s = [IO.MemoryStream]::new($identity.Bytes,$false)
            try {
                if ((Get-Digest $s) -cne $identity.Hash) { throw 'Derived profile identity failed verification.' }
            } finally { $s.Dispose() }
        }
    }
    if ([IO.DriveInfo]::new($location.Substring(0,3)).AvailableFreeSpace -lt $OutputSize + 8388608) {
        throw 'Insufficient free space in the recovery folder.'
    }
    Write-Output "Original files verified. Reconstructing three files in a new folder."
    New-Folder $work
    $started = $true
    $data = [IO.Path]::Combine($work, $DataFolder)
    New-Folder $data
    New-Folder ([IO.Path]::Combine($data,'Managed'))
    $target = [IO.File]::Open([IO.Path]::Combine($work,$DllName), 'CreateNew', 'ReadWrite', 'None')
    try { Invoke-Reconstruction $package $streams[$DllName] $target } finally { $target.Dispose() }
    foreach ($identity in $identities) {
        $target = [IO.File]::Open([IO.Path]::Combine($work,$identity.Rel), 'CreateNew', 'ReadWrite', 'None')
        try {
            $target.Write($identity.Bytes,0,$identity.Bytes.Length)
            $target.Flush($true)
            if ((Get-Digest $target) -cne $identity.Hash) { throw 'Written identity failed verification.' }
        } finally { $target.Dispose() }
    }
    Confirm-Composite $work $streams
    [IO.Directory]::Move($work, $final)
    Write-Output "Verified $ExpectedCount composite file hashes. SHA-256 $CompositeHash"
    $started = $false
    Write-Output "Verified recovered files in $final"
    Write-Output "SHA-256 $OutputHash"
} catch {
    if ($started) { Write-Warning "Recovery stopped. Incomplete files remain in $work. Do not use them." }
    throw
} finally {
    foreach ($s in $streams.Values) { $s.Dispose() }
    if ($null -ne $package) { $package.Dispose() }
}
