Message-ID: <457B5B26.9000403@ai.sri.com>
Date: Sat, 09 Dec 2006 16:56:06 -0800
From: Kurt Konolige <konolige@AI.SRI.COM>
MIME-Version: 1.0
Subject: Re: [ANNOUNCE] New firewire stack
References: <200612060034.kB60YnPE000349@turbo.physics.adelaide.edu.au>	<457678F8.5080503@s5r6.in-berlin.de>	<59ad55d30612061243x6bd2d226r486e857ecbe0231e@mail.gmail.com>	<4577314D.1060004@s5r6.in-berlin.de>
	<45773DCA.9050300@ai.sri.com>
	<59ad55d30612091024k70dc3341qcdce79a7786034@mail.gmail.com>
In-Reply-To: <59ad55d30612091024k70dc3341qcdce79a7786034@mail.gmail.com>
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: mhaenel@baumeroptronic.de, Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net, Jonathan Woithe <jwoithe@localhost>

They're stereo video devices (www.videredesign.com).  I'm just not very=20
familiar with libdc, although I know some people use it to access our=20
devices.  My understanding is that it uses video1394 for DMA access to=20
video receive, which is fine, as long as it exposes all of the=20
functionality of video1394.

Cheers --Kurt

Kristian H=F8gsberg wrote:
> On 12/6/06, Kurt Konolige <konolige@ai.sri.com> wrote:
>> Yes, we use video1394 for access to FW cameras.  Anything that's
>> non-DCAM compliant would go directly through video1394.
>=20
> What kind of devices are these and what applications are using
> video1394 directly?
>=20
> thanks,
> Kristian
>=20
> -------------------------------------------------------------------------
> Take Surveys. Earn Cash. Influence the Future of IT
> Join SourceForge.net's Techsay panel and you'll get the chance to share y=
our
> opinions on IT & business topics through brief surveys - and earn cash
> http://www.techsay.com/default.php?page=3Djoin.php&p=3Dsourceforge&CID=3D=
DEVDEV
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
>=20



