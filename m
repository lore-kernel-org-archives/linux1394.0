Content-class: urn:content-classes:message
MIME-Version: 1.0
Content-Type: multipart/alternative;
	boundary="----_=_NextPart_001_01C7715F.3F504E6B"
Subject: RE: Reg. Mutiple Channel Recv Mode.
Date: Wed, 28 Mar 2007 22:59:58 +0530
Message-ID: <A23A58A8CC5ED24EB7A3A44D059C0DD330033F@blr-m3-msg.wipro.com>
References: <A23A58A8CC5ED24EB7A3A44D059C0DD330033A@blr-m3-msg.wipro.com>
	<59ad55d30703280859i19b1075bxd7209384f8c4c1ef@mail.gmail.com>
	<460AA2E6.9000807@joow.be>
From: <dilip.vamanan@wipro.com>
List-Id: <linux1394-devel.lists.sourceforge.net>
To: pieterp@joow.be, krh@bitplanet.net
Cc: linux1394-devel@lists.sourceforge.net, linux1394-user@lists.sourceforge.net

This is a multi-part message in MIME format.

------_=_NextPart_001_01C7715F.3F504E6B
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable


Thanks Pieter,=20

  I had referred to the OHCI specs before. I think it is 1394 specific, as =
the Channel Listening is directly Mapped with the context Available. ( Gene=
rally there will be 4 contexts).=20

   So, during multi channel receive mode also it uses DMA Mapping. That wou=
ld be good.

 Now has anybody actually tried listening to two channels and suceeded ?. I=
 am sorry, i couldnt find any information regarding any projects which has =
used the same also.

Kristian has suggested me to go with two handlers. The risk of DMA getting =
filled up is also there then.

Regards,
          Dilip

=20=20

-----Original Message-----
From: Pieter Palmers [mailto:pieterp@joow.be]
Sent: Wed 3/28/2007 10:46 PM
To: Kristian H=F8gsberg
Cc: Dilip Vamanan (WT01 - Embedded Systems); linux1394-devel@lists.sourcefo=
rge.net; linux1394-user@lists.sourceforge.net
Subject: Re: Reg. Mutiple Channel Recv Mode.
=20
Kristian H=F8gsberg wrote:

>On 3/28/07, dilip.vamanan@wipro.com <dilip.vamanan@wipro.com> wrote:
>=20=20
>
>> Hello Friends,
>>
>>      I am planning to use the linux1394 drivers for hobby project. I
>>receive the Isochronous data coming from the AV harddisk using
>>"raw1394_iso_recv_init", DMA receive Mode. The driver behaves perfectly a=
nd
>>I am able to see real time streaming video on the screen.
>>
>>     Now I am planning to support two AV HDDs at the same time. So I deci=
ded
>>to go for "raw1394_iso_multichannel_recv_init". From the
>>API documentation, I cannot go for the DMA receive mode here. So the data
>>may be coming in the user application lately. Is their any specific reason
>>by which we cannot use Mapped Memory here ?
>>=20=20=20=20
>>
As far as I know, DMA memory mapping is always used by raw1394. The=20
difference between the modes is that one is 'DMA buffer fill' and the=20
other is 'packet per (DMA) buffer'.

The OHCI spec says: "A context to be enabled for multiChanMode, shall=20
also be enabled for bufferFill and isochHeader modes. If multiChanMode=20
is enabled without bufferFill and isochHeader, the resulting behavior is=20
undefined."

For more info see:=20
http://download.intel.com/technology/1394/download/ohci_11.pdf
Receive modes: page 151-...
Multichannel receive: page 159-...

>The multichannel receive mode isn't really useful for streaming, it's
>typically just used for async stream packets.  What I'd suggest is to
>just use two raw1394handle_t's and receive one stream to one handle
>and the other stream to the other handle.
>=20=20
>
It might be inefficient, but you could use multichannel mode to avoid=20
running out of receive DMA contexts.

Pieter




------_=_NextPart_001_01C7715F.3F504E6B
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Content-Type: text/plain; charset="iso-8859-1"

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 3.2//EN">
<HTML>
<HEAD>
<META HTTP-EQUIV=3D"Content-Type" CONTENT=3D"text/html; charset=3Diso-8859-=
1">
<META NAME=3D"Generator" CONTENT=3D"MS Exchange Server version 6.5.7651.59">
<TITLE>RE: Reg. Mutiple Channel Recv Mode.</TITLE>
</HEAD>
<BODY>
<!-- Converted from text/plain format -->
<BR>

<P><FONT SIZE=3D2>Thanks Pieter,<BR>
<BR>
&nbsp; I had referred to the OHCI specs before. I think it is 1394 specific=
, as the Channel Listening is directly Mapped with the context Available. (=
 Generally there will be 4 contexts).<BR>
<BR>
&nbsp;&nbsp; So, during multi channel receive mode also it uses DMA Mapping=
. That would be good.<BR>
<BR>
&nbsp;Now has anybody actually tried listening to two channels and suceeded=
 ?. I am sorry, i couldnt find any information regarding any projects which=
 has used the same also.<BR>
<BR>
Kristian has suggested me to go with two handlers. The risk of DMA getting =
filled up is also there then.<BR>
<BR>
Regards,<BR>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Dilip<BR>
<BR>
&nbsp;<BR>
<BR>
-----Original Message-----<BR>
From: Pieter Palmers [<A HREF=3D"mailto:pieterp@joow.be">mailto:pieterp@=
joow.be</A>]<BR>
Sent: Wed 3/28/2007 10:46 PM<BR>
To: Kristian H=F8gsberg<BR>
Cc: Dilip Vamanan (WT01 - Embedded Systems); linux1394-devel@lists.sourcefo=
rge.net; linux1394-user@lists.sourceforge.net<BR>
Subject: Re: Reg. Mutiple Channel Recv Mode.<BR>
<BR>
Kristian H=F8gsberg wrote:<BR>
<BR>
&gt;On 3/28/07, dilip.vamanan@wipro.com &lt;dilip.vamanan@wipro.com&gt; w=
rote:<BR>
&gt;&nbsp;<BR>
&gt;<BR>
&gt;&gt; Hello Friends,<BR>
&gt;&gt;<BR>
&gt;&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; I am planning to use the linux1394 d=
rivers for hobby project. I<BR>
&gt;&gt;receive the Isochronous data coming from the AV harddisk using<BR>
&gt;&gt;&quot;raw1394_iso_recv_init&quot;, DMA receive Mode. The driver beh=
aves perfectly and<BR>
&gt;&gt;I am able to see real time streaming video on the screen.<BR>
&gt;&gt;<BR>
&gt;&gt;&nbsp;&nbsp;&nbsp;&nbsp; Now I am planning to support two AV HDDs a=
t the same time. So I decided<BR>
&gt;&gt;to go for &quot;raw1394_iso_multichannel_recv_init&quot;. From the<=
BR>
&gt;&gt;API documentation, I cannot go for the DMA receive mode here. So th=
e data<BR>
&gt;&gt;may be coming in the user application lately. Is their any specific=
 reason<BR>
&gt;&gt;by which we cannot use Mapped Memory here ?<BR>
&gt;&gt;&nbsp;&nbsp;&nbsp;<BR>
&gt;&gt;<BR>
As far as I know, DMA memory mapping is always used by raw1394. The<BR>
difference between the modes is that one is 'DMA buffer fill' and the<BR>
other is 'packet per (DMA) buffer'.<BR>
<BR>
The OHCI spec says: &quot;A context to be enabled for multiChanMode, shall<=
BR>
also be enabled for bufferFill and isochHeader modes. If multiChanMode<BR>
is enabled without bufferFill and isochHeader, the resulting behavior is<BR>
undefined.&quot;<BR>
<BR>
For more info see:<BR>
<A HREF=3D"http://download.intel.com/technology/1394/download/ohci_11.pdf">=
http://download.intel.com/technology/1394/download/ohci_11.pdf</A><BR>
Receive modes: page 151-...<BR>
Multichannel receive: page 159-...<BR>
<BR>
&gt;The multichannel receive mode isn't really useful for streaming, it's<B=
R>
&gt;typically just used for async stream packets.&nbsp; What I'd suggest is=
 to<BR>
&gt;just use two raw1394handle_t's and receive one stream to one handle<BR>
&gt;and the other stream to the other handle.<BR>
&gt;&nbsp;<BR>
&gt;<BR>
It might be inefficient, but you could use multichannel mode to avoid<BR>
running out of receive DMA contexts.<BR>
<BR>
Pieter<BR>
<BR>
<BR>
<BR>
</FONT>
</P>

</BODY>
</HTML>=

------_=_NextPart_001_01C7715F.3F504E6B--



