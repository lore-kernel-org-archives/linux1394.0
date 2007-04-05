Content-class: urn:content-classes:message
MIME-Version: 1.0
Subject: RE: Reg. Mutiple Channel Recv Mode.
Date: Thu, 5 Apr 2007 11:34:28 +0530
Message-ID: <A23A58A8CC5ED24EB7A3A44D059C0DD3327719@blr-m3-msg.wipro.com>
In-Reply-To: <460B72BC.3090902@joow.be>
From: <dilip.vamanan@wipro.com>
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: pieterp@joow.be
Cc: linux1394-devel@lists.sourceforge.net, linux1394-user@lists.sourceforge.net

Thanks=20Pieter=20for=20the=20info,=20

I=20would=20like=20to=20know=20how=20the=20Sync=20Mechanism=20is=20possible=
=20with=20the=20buffer=20fill=20mode.=20While=20I=20was=20using=20the=20Buf=
fer=20Fill=20Mode=20for=20receiving=20the=20IIDC=20Camera=20Stream,=20I=20c=
ould=20find=20that=20the=20"Sync"=20is=20lost=20for=20most=20of=20the=20fra=
mes=20displayed=20in=20the=20application.

In=20the=20case=20of=20Per=20Packet=20Buffer,=20Managing=20Sync=20for=20the=
=20display=20was=20easier.

Regards,

=09Dilip
=20

-----Original=20Message-----
From:=20Pieter=20Palmers=20[mailto:pieterp@joow.be]=20
Sent:=20Thursday,=20March=2029,=202007=201:33=20PM
To:=20Dilip=20Vamanan=20(WT01=20-=20Embedded=20Systems)
Cc:=20linux1394-devel@lists.sourceforge.net;=20linux1394-user@lists.sourcef=
orge.netnet
Subject:=20Re:=20Reg.=20Mutiple=20Channel=20Recv=20Mode.

dilip.vamanan@wipro.com=20wrote:
>=20
>=20=20Now=20has=20anybody=20actually=20tried=20listening=20to=20two=20chan=
nels=20and=20suceeded=20
>=20?.=20I=20am=20sorry,=20i=20couldnt=20find=20any=20information=20regardi=
ng=20any=20projects=20
>=20which=20has=20used=20the=20same=20also.

I=20have=20this=20laying=20around...

Pieter


>=20
>=20Kristian=20has=20suggested=20me=20to=20go=20with=20two=20handlers.=20Th=
e=20risk=20of=20DMA=20
>=20getting=20filled=20up=20is=20also=20there=20then.
>=20
>=20Regards,
>=20=20=20=20=20=20=20=20=20=20=20Dilip
>=20
>=20=20
>=20
>=20-----Original=20Message-----
>=20From:=20Pieter=20Palmers=20[mailto:pieterp@joow.be]
>=20Sent:=20Wed=203/28/2007=2010:46=20PM
>=20To:=20Kristian=20H=F8gsberg
>=20Cc:=20Dilip=20Vamanan=20(WT01=20-=20Embedded=20Systems);=20
>=20linux1394-devel@lists.sourceforge.net;=20
>=20linux1394-user@lists.sourceforge.net
>=20Subject:=20Re:=20Reg.=20Mutiple=20Channel=20Recv=20Mode.
>=20
>=20Kristian=20H=F8gsberg=20wrote:
>=20
>=20=20>On=203/28/07,=20dilip.vamanan@wipro.com=20<dilip.vamanan@wipro.com>=
=20wrote:
>=20=20>
>=20=20>
>=20=20>>=20Hello=20Friends,
>=20=20>>
>=20=20>>=20=20=20=20=20=20I=20am=20planning=20to=20use=20the=20linux1394=
=20drivers=20for=20hobby=20project.=20I
>=20=20>>receive=20the=20Isochronous=20data=20coming=20from=20the=20AV=20ha=
rddisk=20using=20=20
>=20>>"raw1394_iso_recv_init",=20DMA=20receive=20Mode.=20The=20driver=20beh=
aves=20
>=20perfectly=20and=20=20>>I=20am=20able=20to=20see=20real=20time=20streami=
ng=20video=20on=20the=20
>=20screen.
>=20=20>>
>=20=20>>=20=20=20=20=20Now=20I=20am=20planning=20to=20support=20two=20AV=
=20HDDs=20at=20the=20same=20time.=20So=20I=20
>=20decided
>=20=20>>to=20go=20for=20"raw1394_iso_multichannel_recv_init".=20From=20the=
=20=20>>API=20
>=20documentation,=20I=20cannot=20go=20for=20the=20DMA=20receive=20mode=20h=
ere.=20So=20the=20data=20=20
>=20>>may=20be=20coming=20in=20the=20user=20application=20lately.=20Is=20th=
eir=20any=20specific=20
>=20reason=20=20>>by=20which=20we=20cannot=20use=20Mapped=20Memory=20here=
=20?
>=20=20>>=20=20=20
>=20=20>>
>=20As=20far=20as=20I=20know,=20DMA=20memory=20mapping=20is=20always=20used=
=20by=20raw1394.=20The=20
>=20difference=20between=20the=20modes=20is=20that=20one=20is=20'DMA=20buff=
er=20fill'=20and=20the=20
>=20other=20is=20'packet=20per=20(DMA)=20buffer'.
>=20
>=20The=20OHCI=20spec=20says:=20"A=20context=20to=20be=20enabled=20for=20mu=
ltiChanMode,=20shall=20
>=20also=20be=20enabled=20for=20bufferFill=20and=20isochHeader=20modes.=20I=
f=20multiChanMode=20
>=20is=20enabled=20without=20bufferFill=20and=20isochHeader,=20the=20result=
ing=20behavior=20
>=20is=20undefined."
>=20
>=20For=20more=20info=20see:
>=20http://download.intel.com/technology/1394/download/ohci_11.pdf
>=20Receive=20modes:=20page=20151-...
>=20Multichannel=20receive:=20page=20159-...
>=20
>=20=20>The=20multichannel=20receive=20mode=20isn't=20really=20useful=20for=
=20streaming,=20
>=20it's=20=20>typically=20just=20used=20for=20async=20stream=20packets.=20=
=20What=20I'd=20suggest=20
>=20is=20to=20=20>just=20use=20two=20raw1394handle_t's=20and=20receive=20on=
e=20stream=20to=20one=20
>=20handle=20=20>and=20the=20other=20stream=20to=20the=20other=20handle.
>=20=20>
>=20=20>
>=20It=20might=20be=20inefficient,=20but=20you=20could=20use=20multichannel=
=20mode=20to=20avoid=20
>=20running=20out=20of=20receive=20DMA=20contexts.
>=20
>=20Pieter
>=20
>=20
>=20
>=20
>=20----------------------------------------------------------------------
>=20--
>=20
>=20----------------------------------------------------------------------
>=20---=20Take=20Surveys.=20Earn=20Cash.=20Influence=20the=20Future=20of=20=
IT=20Join=20
>=20SourceForge.net's=20Techsay=20panel=20and=20you'll=20get=20the=20chance=
=20to=20share=20
>=20your=20opinions=20on=20IT=20&=20business=20topics=20through=20brief=20s=
urveys-and=20earn=20
>=20cash=20
>=20http://www.techsay.com/default.php?page=3Djoin.php&p=3Dsourceforge&CID=
=3DDEV
>=20DEV
>=20
>=20
>=20----------------------------------------------------------------------
>=20--
>=20
>=20_______________________________________________
>=20mailing=20list=20linux1394-devel@lists.sourceforge.net
>=20https://lists.sourceforge.net/lists/listinfo/linux1394-devel




