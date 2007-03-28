Content-class: urn:content-classes:message
MIME-Version: 1.0
Content-Type: multipart/alternative;
	boundary="----_=_NextPart_001_01C77150.5BDF97D5"
Subject: Reg. Mutiple Channel Recv Mode. 
Date: Wed, 28 Mar 2007 21:17:15 +0530
Message-ID: <A23A58A8CC5ED24EB7A3A44D059C0DD330033A@blr-m3-msg.wipro.com>
From: <dilip.vamanan@wipro.com>
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-user@lists.sourceforge.net, linux1394-devel@lists.sourceforge.net

This is a multi-part message in MIME format.

------_=_NextPart_001_01C77150.5BDF97D5
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable


 Hello Friends,=20

     I am planning to use the linux1394 drivers for hobby project. I receiv=
e the Isochronous data coming from the AV harddisk using "raw1394_iso_recv_=
init", DMA receive Mode. The driver behaves perfectly and I am able to see =
real time streaming video on the screen.=20

    Now I am planning to support two AV HDDs at the same time. So I decided=
 to go for "raw1394_iso_multichannel_recv_init". From the API documentation=
, I cannot go for the DMA receive mode here. So the data may be coming in t=
he user application lately. Is their any specific reason by which we cannot=
 use Mapped Memory here ?

Currently when I am using Multichannel receive mode I am not able to get an=
y data also in the application.

I'm doing as follows,=20

        for (i =3D chan1; i <=3D chan2; i++){
=20=20=20=20=20=20=20=20=20
               channelnos |=3D NULL << i;
        }
=20=20=20=20=20=20=20=20=20=20
        if (raw1394_iso_multichannel_recv_init(rawhandle_iso, iso_handler,
                        2000, 2048, -1)){ /* >2048 makes rawiso stall! */
                printf("Unable to handle multi channel...\n");
        }
        if (raw1394_iso_recv_set_channel_mask(rawhandle_iso, channelnos)){

                printf("Unable to set recv...\n");

        }

Has anybody explored and found the performance in the multichannel mode ?. =
If so pls help me.=20

Thanks and Regards,

     Dilip


=20=20=20

------_=_NextPart_001_01C77150.5BDF97D5
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Content-Type: text/plain; charset="iso-8859-1"

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 3.2//EN">
<HTML>
<HEAD>
<META HTTP-EQUIV=3D"Content-Type" CONTENT=3D"text/html; charset=3Diso-8859-=
1">
<META NAME=3D"Generator" CONTENT=3D"MS Exchange Server version 6.5.7651.59">
<TITLE>Reg. Mutiple Channel Recv Mode. </TITLE>
</HEAD>
<BODY>
<!-- Converted from text/plain format -->
<BR>

<P><FONT SIZE=3D2>&nbsp;Hello Friends,<BR>
<BR>
&nbsp;&nbsp;&nbsp;&nbsp; I am planning to use the linux1394 drivers for hob=
by project. I receive the Isochronous data coming from the AV harddisk usin=
g &quot;raw1394_iso_recv_init&quot;, DMA receive Mode. The driver behaves p=
erfectly and I am able to see real time streaming video on the screen.<BR>
<BR>
&nbsp;&nbsp;&nbsp; Now I am planning to support two AV HDDs at the same tim=
e. So I decided to go for &quot;raw1394_iso_multichannel_recv_init&quot;. F=
rom the API documentation, I cannot go for the DMA receive mode here. So th=
e data may be coming in the user application lately. Is their any specific =
reason by which we cannot use Mapped Memory here ?<BR>
<BR>
Currently when I am using Multichannel receive mode I am not able to get an=
y data also in the application.<BR>
<BR>
I'm doing as follows,<BR>
<BR>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; for (i =3D chan1; i &lt;=3D chan=
2; i++){<BR>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<BR>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp; channelnos |=3D NULL &lt;&lt; i;<BR>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; }<BR>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<BR>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (raw1394_iso_multichannel_rec=
v_init(rawhandle_iso, iso_handler,<BR>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 2000, 2048,=
 -1)){ /* &gt;2048 makes rawiso stall! */<BR>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp; printf(&quot;Unable to handle multi channel...\n&quot;);<BR>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; }<BR>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (raw1394_iso_recv_set_channel=
_mask(rawhandle_iso, channelnos)){<BR>
<BR>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp; printf(&quot;Unable to set recv...\n&quot;);<BR>
<BR>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; }<BR>
<BR>
Has anybody explored and found the performance in the multichannel mode ?. =
If so pls help me.<BR>
<BR>
Thanks and Regards,<BR>
<BR>
&nbsp;&nbsp;&nbsp;&nbsp; Dilip<BR>
<BR>
<BR>
&nbsp;&nbsp; </FONT>
</P>

</BODY>
</HTML>=

------_=_NextPart_001_01C77150.5BDF97D5--



