Message-ID: <E24C12204FAA7741859FCEB03464EC715F83C0@apollo.focusinfo.com>
From: Mark Abbate <mabbate@focusinfo.com>
Subject: RE: HM-DH30000U and linux firewire
MIME-Version: 1.0
Content-Type: multipart/alternative;
	boundary="----_=_NextPart_001_01C56B79.71406E70"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jun  7 08:57:29 2005
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

This message is in MIME format. Since your mail reader does not understand
this format, some or all of this message may not be legible.

------_=_NextPart_001_01C56B79.71406E70
Content-Type: text/plain;
	charset="iso-8859-1"

Hi All

I have the same vcr sitting here, and I think ran into this same issue.

This was my first foray into linux1394-land. I did manage to get the latest
libiec 1.0 and libraw 1.2 and dvgrab 2 libavc and mplayer mostly installed
on a modest fc3 machine (2.6.9-1) running a cheapie all in one motherboard
(the S3 unichrome drivers were fun to track down...). I can do   mpg1394grab
- | mplayer -xy 720 -   and see it. Quite impressive!

I moved on to trying to use test-mpeg2 to transmit back to the jvc DH30000U,
and that's where I got stuck. The earlier posts pretty much describe what
I'm seeing. The ts content I'm trying to play back is from the small jvc hdv
720p camera, and is identical to what I can display using mpg1394grab +
mplayer.

Are there any suggestions about diagnostics I should run to get more info,
or where to begin debugging? I haven't spent lots of time on this yet, a
cursory glance with firebug running shows no iso traffic.

thanks
Mark Abbate

=============================================

[root@lboxT examples]# ./plugreport
Host Adapter 0
==============

Node 0 GUID 0x0030bd000000406e
------------------------------
libiec61883 error: error reading oMPR
libiec61883 error: error reading iMPR

Node 1 GUID 0x0080880101101460
------------------------------
oMPR n_plugs=1, data_rate=1, bcast_channel=63
oPCR[0] online=0, bcast_connection=0, n_p2p_connections=0
        channel=63, data_rate=0, overhead_id=0, payload=146
iMPR n_plugs=2, data_rate=1
iPCR[0] online=0, bcast_connection=0, n_p2p_connections=0
        channel=63
iPCR[1] online=0, bcast_connection=0, n_p2p_connections=0
        channel=63

[root@lboxT examples]# ./test-mpeg2 /home/work/media/720p-1.ts.m2t
couldn't find a PCR within 20000 packets; giving up
(try reducing PCR_SMOOTH_INTERVAL or increase MAX_PCR_LOOKAHEAD
couldn't find a PCR within 20000 packets; giving up
(try reducing PCR_SMOOTH_INTERVAL or increase MAX_PCR_LOOKAHEAD
Starting to transmit



-----Original Message-----
From: Jeff Gustafson [mailto:ncjeffgus@zimage.com]
Sent: Wednesday, February 09, 2005 10:24 PM
To: Dan Dennedy
Cc: Linux1394-Devel
Subject: Re: HM-DH30000U and linux firewire


On Wed, 2005-02-09 at 21:55 -0500, Dan Dennedy wrote:
> On Wed, 2005-02-09 at 15:02 -0800, Jeff Gustafson wrote:

> > 
> > 	I removed that option now.  Didn't seem to change anything.
> 
> OK, please leave -p out from now on until you learn how to determine
> what PIDs are in your files.

	Actually, I think the program ID was 1, but I has 0 by mistake.
mplayer reports that the program ID is 1.

> > 	I might try taking some standard def stuff and recording it to mpeg2
> > and see what happens.  My understanding is that the deck will do this
> > since it has a mpeg encoder chip in it.
> 
> Please do.

	No prob.

> > libiec61883 warning: Overlayed connection on channel 63.
> > You may need to manually set the channel on the transmitting node.
> > couldn't find a PCR within 20000 packets; giving up
> > (try reducing PCR_SMOOTH_INTERVAL or increase MAX_PCR_LOOKAHEAD
> > couldn't find a PCR within 20000 packets; giving up
> > (try reducing PCR_SMOOTH_INTERVAL or increase MAX_PCR_LOOKAHEAD
> > Starting to transmit
> 
> These messages worry me. Where did you get the stream your are trying to
> transmit?

	Off of my pcHDTV HD-2000 digital TV card via mythtv.  This was a
while
ago.  It's from the Olympics.

> > 	I ran plugreport during the recording.  Here's the output:
> > 
> > Host Adapter 0
> > ==============
> > 
> > Node 0 GUID 0x000d6100002c344a
> > ------------------------------
> > libiec61883 error: error reading oMPR
> > libiec61883 error: error reading iMPR
> > 
> > Node 1 GUID 0x00808801011002b1
> > ------------------------------
> > oMPR n_plugs=1, data_rate=1, bcast_channel=63
> > oPCR[0] online=0, bcast_connection=0, n_p2p_connections=0
> >         channel=63, data_rate=1, overhead_id=0, payload=146
> > iMPR n_plugs=2, data_rate=1
> > iPCR[0] online=0, bcast_connection=0, n_p2p_connections=0
> >         channel=63
> > iPCR[1] online=1, bcast_connection=0, n_p2p_connections=3
> >         channel=63
> 
> Hmm. how did this connection count get from 1 to 3? It is easy for these
> registers to get fouled up. You can use 'plugctl -n 1
> iPCR[1].n_p2p_connections=0' to try to reset it to zero. You could also
> do 'plugctl -n 1 iPCR[0].online=1' to try to force the first plug online
> to see if that helps any. 

	It might be because I kept running plugtest at the same time as
mpeg-
test.

> > 	And then for playback:
> > 
> > # dvcont play;sleep 1;./test-mpeg2 -r 1
> > libiec61883 warning: Transmission node has no plugs online!
> > libiec61883 error: Channel 63 not available.
> > Connect failed, reverting to broadcast channel 63.
> > Starting to receive
> 
> and does it capture anything when you have something to play?

	I should know this evening. 

> > 	Any ideas?
> 
> There are so many things to try.

	:) okay... will keep plodding along.

				...Jeff



-------------------------------------------------------
SF email is sponsored by - The IT Product Guide
Read honest & candid reviews on hundreds of IT Products from real users.
Discover which products truly live up to the hype. Start reading now.
http://ads.osdn.com/?ad_id=6595&alloc_id=14396&op=click
_______________________________________________
mailing list linux1394-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux1394-devel

------_=_NextPart_001_01C56B79.71406E70
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Content-Type: text/plain; charset="iso-8859-1"

<!DOCTYPE=20HTML=20PUBLIC=20"-//W3C//DTD=20HTML=203.2//EN">
<HTML>
<HEAD>
<META=20HTTP-EQUIV=3D"Content-Type"=20CONTENT=3D"text/html;=20charset=3Diso=
-8859-1">
<META=20NAME=3D"Generator"=20CONTENT=3D"MS=20Exchange=20Server=20version=20=
5.5.2654.45">
<TITLE>RE:=20HM-DH30000U=20and=20linux=20firewire</TITLE>
</HEAD>
<BODY>

<P><FONT=20SIZE=3D2>Hi=20All</FONT>
</P>

<P><FONT=20SIZE=3D2>I=20have=20the=20same=20vcr=20sitting=20here,=20and=20I=
=20think=20ran=20into=20this=20same=20issue.</FONT>
</P>

<P><FONT=20SIZE=3D2>This=20was=20my=20first=20foray=20into=20linux1394-land=
.=20I=20did=20manage=20to=20get=20the=20latest=20libiec=201.0=20and=20libra=
w=201.2=20and=20dvgrab=202=20libavc=20and=20mplayer=20mostly=20installed=20=
on=20a=20modest=20fc3=20machine=20(2.6.9-1)=20running=20a=20cheapie=20all=
=20in=20one=20motherboard=20(the=20S3=20unichrome=20drivers=20were=20fun=20=
to=20track=20down...).=20I=20can=20do&nbsp;&nbsp;=20mpg1394grab=20-=20|=20m=
player=20-xy=20720=20-&nbsp;&nbsp;=20and=20see=20it.=20Quite=20impressive!<=
/FONT></P>

<P><FONT=20SIZE=3D2>I=20moved=20on=20to=20trying=20to=20use=20test-mpeg2=20=
to=20transmit=20back=20to=20the=20jvc=20DH30000U,=20and=20that's=20where=20=
I=20got=20stuck.=20The=20earlier=20posts=20pretty=20much=20describe=20what=
=20I'm=20seeing.=20The=20ts=20content=20I'm=20trying=20to=20play=20back=20i=
s=20from=20the=20small=20jvc=20hdv=20720p=20camera,=20and=20is=20identical=
=20to=20what=20I=20can=20display=20using=20mpg1394grab=20+=20mplayer.</FONT=
></P>

<P><FONT=20SIZE=3D2>Are=20there=20any=20suggestions=20about=20diagnostics=
=20I=20should=20run=20to=20get=20more=20info,=20or=20where=20to=20begin=20d=
ebugging?=20I=20haven't=20spent=20lots=20of=20time=20on=20this=20yet,=20a=
=20cursory=20glance=20with=20firebug=20running=20shows=20no=20iso=20traffic=
.</FONT></P>

<P><FONT=20SIZE=3D2>thanks</FONT>
<BR><FONT=20SIZE=3D2>Mark=20Abbate</FONT>
</P>

<P><FONT=20SIZE=3D2>=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D</FONT>
</P>

<P><FONT=20SIZE=3D2>[root@lboxT=20examples]#=20./plugreport</FONT>
<BR><FONT=20SIZE=3D2>Host=20Adapter=200</FONT>
<BR><FONT=20SIZE=3D2>=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D</FONT>
</P>

<P><FONT=20SIZE=3D2>Node=200=20GUID=200x0030bd000000406e</FONT>
<BR><FONT=20SIZE=3D2>------------------------------</FONT>
<BR><FONT=20SIZE=3D2>libiec61883=20error:=20error=20reading=20oMPR</FONT>
<BR><FONT=20SIZE=3D2>libiec61883=20error:=20error=20reading=20iMPR</FONT>
</P>

<P><FONT=20SIZE=3D2>Node=201=20GUID=200x0080880101101460</FONT>
<BR><FONT=20SIZE=3D2>------------------------------</FONT>
<BR><FONT=20SIZE=3D2>oMPR=20n_plugs=3D1,=20data_rate=3D1,=20bcast_channel=
=3D63</FONT>
<BR><FONT=20SIZE=3D2>oPCR[0]=20online=3D0,=20bcast_connection=3D0,=20n_p2p_=
connections=3D0</FONT>
<BR><FONT=20SIZE=3D2>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=20channel=
=3D63,=20data_rate=3D0,=20overhead_id=3D0,=20payload=3D146</FONT>
<BR><FONT=20SIZE=3D2>iMPR=20n_plugs=3D2,=20data_rate=3D1</FONT>
<BR><FONT=20SIZE=3D2>iPCR[0]=20online=3D0,=20bcast_connection=3D0,=20n_p2p_=
connections=3D0</FONT>
<BR><FONT=20SIZE=3D2>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=20channel=
=3D63</FONT>
<BR><FONT=20SIZE=3D2>iPCR[1]=20online=3D0,=20bcast_connection=3D0,=20n_p2p_=
connections=3D0</FONT>
<BR><FONT=20SIZE=3D2>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=20channel=
=3D63</FONT>
</P>

<P><FONT=20SIZE=3D2>[root@lboxT=20examples]#=20./test-mpeg2=20/home/work/me=
dia/720p-1.ts.m2t</FONT>
<BR><FONT=20SIZE=3D2>couldn't=20find=20a=20PCR=20within=2020000=20packets;=
=20giving=20up</FONT>
<BR><FONT=20SIZE=3D2>(try=20reducing=20PCR_SMOOTH_INTERVAL=20or=20increase=
=20MAX_PCR_LOOKAHEAD</FONT>
<BR><FONT=20SIZE=3D2>couldn't=20find=20a=20PCR=20within=2020000=20packets;=
=20giving=20up</FONT>
<BR><FONT=20SIZE=3D2>(try=20reducing=20PCR_SMOOTH_INTERVAL=20or=20increase=
=20MAX_PCR_LOOKAHEAD</FONT>
<BR><FONT=20SIZE=3D2>Starting=20to=20transmit</FONT>
</P>
<BR>
<BR>

<P><FONT=20SIZE=3D2>-----Original=20Message-----</FONT>
<BR><FONT=20SIZE=3D2>From:=20Jeff=20Gustafson=20[<A=20HREF=3D"mailto:ncjeff=
gus@zimage.com">mailto:ncjeffgus@zimage.com</A>]</FONT>
<BR><FONT=20SIZE=3D2>Sent:=20Wednesday,=20February=2009,=202005=2010:24=20P=
M</FONT>
<BR><FONT=20SIZE=3D2>To:=20Dan=20Dennedy</FONT>
<BR><FONT=20SIZE=3D2>Cc:=20Linux1394-Devel</FONT>
<BR><FONT=20SIZE=3D2>Subject:=20Re:=20HM-DH30000U=20and=20linux=20firewire<=
/FONT>
</P>
<BR>

<P><FONT=20SIZE=3D2>On=20Wed,=202005-02-09=20at=2021:55=20-0500,=20Dan=20De=
nnedy=20wrote:</FONT>
<BR><FONT=20SIZE=3D2>&gt;=20On=20Wed,=202005-02-09=20at=2015:02=20-0800,=20=
Jeff=20Gustafson=20wrote:</FONT>
</P>

<P><FONT=20SIZE=3D2>&gt;=20&gt;=20</FONT>
<BR><FONT=20SIZE=3D2>&gt;=20&gt;=20&nbsp;&nbsp;&nbsp;=20I=20removed=20that=
=20option=20now.&nbsp;=20Didn't=20seem=20to=20change=20anything.</FONT>
<BR><FONT=20SIZE=3D2>&gt;=20</FONT>
<BR><FONT=20SIZE=3D2>&gt;=20OK,=20please=20leave=20-p=20out=20from=20now=20=
on=20until=20you=20learn=20how=20to=20determine</FONT>
<BR><FONT=20SIZE=3D2>&gt;=20what=20PIDs=20are=20in=20your=20files.</FONT>
</P>

<P>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=20<FONT=20SIZE=3D2>Actually,=
=20I=20think=20the=20program=20ID=20was=201,=20but=20I=20has=200=20by=20mis=
take.</FONT>
<BR><FONT=20SIZE=3D2>mplayer=20reports=20that=20the=20program=20ID=20is=201=
.</FONT>
</P>

<P><FONT=20SIZE=3D2>&gt;=20&gt;=20&nbsp;&nbsp;&nbsp;=20I=20might=20try=20ta=
king=20some=20standard=20def=20stuff=20and=20recording=20it=20to=20mpeg2</F=
ONT>
<BR><FONT=20SIZE=3D2>&gt;=20&gt;=20and=20see=20what=20happens.&nbsp;=20My=
=20understanding=20is=20that=20the=20deck=20will=20do=20this</FONT>
<BR><FONT=20SIZE=3D2>&gt;=20&gt;=20since=20it=20has=20a=20mpeg=20encoder=20=
chip=20in=20it.</FONT>
<BR><FONT=20SIZE=3D2>&gt;=20</FONT>
<BR><FONT=20SIZE=3D2>&gt;=20Please=20do.</FONT>
</P>

<P>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=20<FONT=20SIZE=3D2>No=20prob.=
</FONT>
</P>

<P><FONT=20SIZE=3D2>&gt;=20&gt;=20libiec61883=20warning:=20Overlayed=20conn=
ection=20on=20channel=2063.</FONT>
<BR><FONT=20SIZE=3D2>&gt;=20&gt;=20You=20may=20need=20to=20manually=20set=
=20the=20channel=20on=20the=20transmitting=20node.</FONT>
<BR><FONT=20SIZE=3D2>&gt;=20&gt;=20couldn't=20find=20a=20PCR=20within=20200=
00=20packets;=20giving=20up</FONT>
<BR><FONT=20SIZE=3D2>&gt;=20&gt;=20(try=20reducing=20PCR_SMOOTH_INTERVAL=20=
or=20increase=20MAX_PCR_LOOKAHEAD</FONT>
<BR><FONT=20SIZE=3D2>&gt;=20&gt;=20couldn't=20find=20a=20PCR=20within=20200=
00=20packets;=20giving=20up</FONT>
<BR><FONT=20SIZE=3D2>&gt;=20&gt;=20(try=20reducing=20PCR_SMOOTH_INTERVAL=20=
or=20increase=20MAX_PCR_LOOKAHEAD</FONT>
<BR><FONT=20SIZE=3D2>&gt;=20&gt;=20Starting=20to=20transmit</FONT>
<BR><FONT=20SIZE=3D2>&gt;=20</FONT>
<BR><FONT=20SIZE=3D2>&gt;=20These=20messages=20worry=20me.=20Where=20did=20=
you=20get=20the=20stream=20your=20are=20trying=20to</FONT>
<BR><FONT=20SIZE=3D2>&gt;=20transmit?</FONT>
</P>

<P>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=20<FONT=20SIZE=3D2>Off=20of=
=20my=20pcHDTV=20HD-2000=20digital=20TV=20card=20via=20mythtv.&nbsp;=20This=
=20was=20a=20while</FONT>
<BR><FONT=20SIZE=3D2>ago.&nbsp;=20It's=20from=20the=20Olympics.</FONT>
</P>

<P><FONT=20SIZE=3D2>&gt;=20&gt;=20&nbsp;&nbsp;&nbsp;=20I=20ran=20plugreport=
=20during=20the=20recording.&nbsp;=20Here's=20the=20output:</FONT>
<BR><FONT=20SIZE=3D2>&gt;=20&gt;=20</FONT>
<BR><FONT=20SIZE=3D2>&gt;=20&gt;=20Host=20Adapter=200</FONT>
<BR><FONT=20SIZE=3D2>&gt;=20&gt;=20=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D</FONT>
<BR><FONT=20SIZE=3D2>&gt;=20&gt;=20</FONT>
<BR><FONT=20SIZE=3D2>&gt;=20&gt;=20Node=200=20GUID=200x000d6100002c344a</FO=
NT>
<BR><FONT=20SIZE=3D2>&gt;=20&gt;=20------------------------------</FONT>
<BR><FONT=20SIZE=3D2>&gt;=20&gt;=20libiec61883=20error:=20error=20reading=
=20oMPR</FONT>
<BR><FONT=20SIZE=3D2>&gt;=20&gt;=20libiec61883=20error:=20error=20reading=
=20iMPR</FONT>
<BR><FONT=20SIZE=3D2>&gt;=20&gt;=20</FONT>
<BR><FONT=20SIZE=3D2>&gt;=20&gt;=20Node=201=20GUID=200x00808801011002b1</FO=
NT>
<BR><FONT=20SIZE=3D2>&gt;=20&gt;=20------------------------------</FONT>
<BR><FONT=20SIZE=3D2>&gt;=20&gt;=20oMPR=20n_plugs=3D1,=20data_rate=3D1,=20b=
cast_channel=3D63</FONT>
<BR><FONT=20SIZE=3D2>&gt;=20&gt;=20oPCR[0]=20online=3D0,=20bcast_connection=
=3D0,=20n_p2p_connections=3D0</FONT>
<BR><FONT=20SIZE=3D2>&gt;=20&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;=20channel=3D63,=20data_rate=3D1,=20overhead_id=3D0,=20payload=3D146</=
FONT>
<BR><FONT=20SIZE=3D2>&gt;=20&gt;=20iMPR=20n_plugs=3D2,=20data_rate=3D1</FON=
T>
<BR><FONT=20SIZE=3D2>&gt;=20&gt;=20iPCR[0]=20online=3D0,=20bcast_connection=
=3D0,=20n_p2p_connections=3D0</FONT>
<BR><FONT=20SIZE=3D2>&gt;=20&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;=20channel=3D63</FONT>
<BR><FONT=20SIZE=3D2>&gt;=20&gt;=20iPCR[1]=20online=3D1,=20bcast_connection=
=3D0,=20n_p2p_connections=3D3</FONT>
<BR><FONT=20SIZE=3D2>&gt;=20&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;=20channel=3D63</FONT>
<BR><FONT=20SIZE=3D2>&gt;=20</FONT>
<BR><FONT=20SIZE=3D2>&gt;=20Hmm.=20how=20did=20this=20connection=20count=20=
get=20from=201=20to=203?=20It=20is=20easy=20for=20these</FONT>
<BR><FONT=20SIZE=3D2>&gt;=20registers=20to=20get=20fouled=20up.=20You=20can=
=20use=20'plugctl=20-n=201</FONT>
<BR><FONT=20SIZE=3D2>&gt;=20iPCR[1].n_p2p_connections=3D0'=20to=20try=20to=
=20reset=20it=20to=20zero.=20You=20could=20also</FONT>
<BR><FONT=20SIZE=3D2>&gt;=20do=20'plugctl=20-n=201=20iPCR[0].online=3D1'=20=
to=20try=20to=20force=20the=20first=20plug=20online</FONT>
<BR><FONT=20SIZE=3D2>&gt;=20to=20see=20if=20that=20helps=20any.=20</FONT>
</P>

<P>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=20<FONT=20SIZE=3D2>It=20might=
=20be=20because=20I=20kept=20running=20plugtest=20at=20the=20same=20time=20=
as=20mpeg-</FONT>
<BR><FONT=20SIZE=3D2>test.</FONT>
</P>

<P><FONT=20SIZE=3D2>&gt;=20&gt;=20&nbsp;&nbsp;&nbsp;=20And=20then=20for=20p=
layback:</FONT>
<BR><FONT=20SIZE=3D2>&gt;=20&gt;=20</FONT>
<BR><FONT=20SIZE=3D2>&gt;=20&gt;=20#=20dvcont=20play;sleep=201;./test-mpeg2=
=20-r=201</FONT>
<BR><FONT=20SIZE=3D2>&gt;=20&gt;=20libiec61883=20warning:=20Transmission=20=
node=20has=20no=20plugs=20online!</FONT>
<BR><FONT=20SIZE=3D2>&gt;=20&gt;=20libiec61883=20error:=20Channel=2063=20no=
t=20available.</FONT>
<BR><FONT=20SIZE=3D2>&gt;=20&gt;=20Connect=20failed,=20reverting=20to=20bro=
adcast=20channel=2063.</FONT>
<BR><FONT=20SIZE=3D2>&gt;=20&gt;=20Starting=20to=20receive</FONT>
<BR><FONT=20SIZE=3D2>&gt;=20</FONT>
<BR><FONT=20SIZE=3D2>&gt;=20and=20does=20it=20capture=20anything=20when=20y=
ou=20have=20something=20to=20play?</FONT>
</P>

<P>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=20<FONT=20SIZE=3D2>I=20should=
=20know=20this=20evening.=20</FONT>
</P>

<P><FONT=20SIZE=3D2>&gt;=20&gt;=20&nbsp;&nbsp;&nbsp;=20Any=20ideas?</FONT>
<BR><FONT=20SIZE=3D2>&gt;=20</FONT>
<BR><FONT=20SIZE=3D2>&gt;=20There=20are=20so=20many=20things=20to=20try.</F=
ONT>
</P>

<P>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=20<FONT=20SIZE=3D2>:)=20okay.=
..=20will=20keep=20plodding=20along.</FONT>
</P>

<P>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=20&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;=20&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=20&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=20<FONT=20SIZE=3D2>...Jeff</FONT>
</P>
<BR>
<BR>

<P><FONT=20SIZE=3D2>-------------------------------------------------------=
</FONT>
<BR><FONT=20SIZE=3D2>SF=20email=20is=20sponsored=20by=20-=20The=20IT=20Prod=
uct=20Guide</FONT>
<BR><FONT=20SIZE=3D2>Read=20honest=20&amp;=20candid=20reviews=20on=20hundre=
ds=20of=20IT=20Products=20from=20real=20users.</FONT>
<BR><FONT=20SIZE=3D2>Discover=20which=20products=20truly=20live=20up=20to=
=20the=20hype.=20Start=20reading=20now.</FONT>
<BR><FONT=20SIZE=3D2><A=20HREF=3D"http://ads.osdn.com/?ad_id=3D6595&alloc_i=
d=3D14396&op=3Dclick"=20TARGET=3D"_blank">http://ads.osdn.com/?ad_id=3D6595=
&alloc_id=3D14396&op=3Dclick</A></FONT>
<BR><FONT=20SIZE=3D2>_______________________________________________</FONT>
<BR><FONT=20SIZE=3D2>mailing=20list=20linux1394-devel@lists.sourceforge.net=
</FONT>
<BR><FONT=20SIZE=3D2><A=20HREF=3D"https://lists.sourceforge.net/lists/listi=
nfo/linux1394-devel"=20TARGET=3D"_blank">https://lists.sourceforge.net/list=
s/listinfo/linux1394-devel</A></FONT>
</P>

</BODY>
</HTML>
------_=_NextPart_001_01C56B79.71406E70--



