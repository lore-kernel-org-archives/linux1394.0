Message-ID: <20040303052604.15371.qmail@webmail8.rediffmail.com>
MIME-Version: 1.0
From: "Ramanathan  Ramakrishnan" <asm2raja@rediffmail.com>
Reply-To: "Ramanathan  Ramakrishnan" <asm2raja@rediffmail.com>
Subject: Bus info block and node capabilities
Content-type: multipart/alternative;
	boundary="Next_1078291564---0-202.54.124.153-15341"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar  2 21:41:04 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

 This is a multipart mime message


--Next_1078291564---0-202.54.124.153-15341
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
MIME-Version: 1.0
Content-Type: text/plain; charset="iso-8859-1"

<P>
Hi Steve,<BR>
<BR>
&gt;On Tue, 2004-03-02 at 00:15, Phani Babu G. wrote:<BR>
&gt; &gt; Hi All,<BR>
&gt; &gt;<BR>
&gt; &gt; I would like to know if there is any specific reason for defaulti=
ng<BR>
&gt; &gt; some of the node capabilities instead of determining the node<BR>
&gt; &gt; capabilities from the Bus Options regiester and then updating the=
 same<BR>
&gt; &gt; in the Bus Info Block.<BR>
&gt;<BR>
<BR>
&gt;The Bus Options register only exists on OHCI adapters and the OHCI chip=
s<BR>
&gt;only set the max_rec and link speed.&nbsp; The rest is up to software t=
o<BR>
&gt;determine.&nbsp; Flags for cycle master capable and isochronous capable=
<BR>
&gt;should probably come from the hardware level driver.&nbsp; The other<BR>
&gt;capability bits are set where they should be.<BR>
&gt;<BR>
&gt;<BR>
&gt;--<BR>
&gt;Steve Kinneberg<BR>
<BR>
- With an ohci chipset ,can i fill in the businfo block with the value of t=
he busoptions register? because i remember that the ohci spec says that the=
 busoptions register maps directly to the businfo block. Is this way of fil=
ling the businfo block correct? <BR>
<BR>
Thanx and regards<BR>
Ramanathan.Ramakrishnan<BR>
<BR>

</P>
<br><br>
<A target=3D"_blank" HREF=3D"http://clients.rediff.com/signature/track_sig.=
asp"><IMG SRC=3D"http://ads.rediff.com/RealMedia/ads/adstream_nx.cgi/www.re=
diffmail.com/inbox.htm@Bottom" BORDER=3D0 VSPACE=3D0 HSPACE=3D0 HEIGHT=
=3D74 WIDTH=3D496></a>

--Next_1078291564---0-202.54.124.153-15341
Content-type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

Hi Steve,

>On Tue, 2004-03-02 at 00:15, Phani Babu G. wrote:
> > Hi All,
> >
> > I would like to know if there is any specific reason for defaulting
> > some of the node capabilities instead of determining the node
> > capabilities from the Bus Options regiester and then updating the same
> > in the Bus Info Block.
>

>The Bus Options register only exists on OHCI adapters and the OHCI chips
>only set the max_rec and link speed.  The rest is up to software to
>determine.  Flags for cycle master capable and isochronous capable
>should probably come from the hardware level driver.  The other
>capability bits are set where they should be.
>
>
>--
>Steve Kinneberg

- With an ohci chipset ,can i fill in the businfo block with the value of t=
he busoptions register? because i remember that the ohci spec says that the=
 busoptions register maps directly to the businfo block. Is this way of fil=
ling the businfo block correct?=20

Thanx and regards
Ramanathan.Ramakrishnan


--Next_1078291564---0-202.54.124.153-15341--




