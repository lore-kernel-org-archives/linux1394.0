Message-ID: <20040325053020.14539.qmail@webmail31.rediffmail.com>
MIME-Version: 1.0
From: "Ramanathan  Ramakrishnan" <asm2raja@rediffmail.com>
Reply-To: "Ramanathan  Ramakrishnan" <asm2raja@rediffmail.com>
Subject: Re: Re: Panic while pinging from ip/1394
Content-type: multipart/alternative;
	boundary="Next_1080192620---0-202.54.124.130-14525"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar 24 21:32:00 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kberg@pobox.com>
Cc: linux1394-devel@lists.sourceforge.net

 This is a multipart mime message


--Next_1080192620---0-202.54.124.130-14525
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
MIME-Version: 1.0
Content-Type: text/plain; charset="iso-8859-1"

<P>
Hi steve,<BR>
 The code base i am using is the 1181 linux-2.4 config ROM, on a linux-2.4.=
20 kernel. <BR>
<BR>
Regards<BR>
Ramananthan.Ramakrishnan<BR>
<BR>
On Wed, 24 Mar 2004 Steve Kinneberg wrote :<BR>
&gt;On Wed, 2004-03-24 at 02:40, Ramanathan Ramakrishnan wrote:<BR>
&gt; &gt; Hi all,<BR>
&gt; &gt; while pinging from a linux box loaded with ip/1394, against . I g=
ot a panic<BR>
&gt; &gt;<BR>
&gt; &gt; Kernel Bug at ieee1394_transactions.c:180 process ping (pid 1515,=
 stack page=3Dc3cab000.<BR>
&gt; &gt;<BR>
&gt; &gt; Looking into it the line it happens is<BR>
&gt; &gt;<BR>
&gt; &gt; BUG_ON(!test_and_clear(packet-&gt;tlabel, tp-&gt;pool));<BR>
&gt; &gt;<BR>
&gt; &gt; Now why should this happen ie a tlabel of one packet gets cleared=
 before the concerned packet clears it?. Steve any idea?. This bug has be e=
luding me for over a month<BR>
&gt;<BR>
&gt;I vaguely remember seeing something like that a long time ago, but I<BR>
&gt;thought it was fixed.&nbsp; Unfortunately, I don't remember the details=
.<BR>
&gt;What version of code are you using?<BR>
&gt;<BR>
&gt; &gt;<BR>
&gt; &gt; Regards<BR>
&gt; &gt; Ramanathan.R<BR>
&gt;--<BR>
&gt;Steve Kinneberg<BR>
&gt;<BR>

</P>
<br><br>
<A target=3D"_blank" HREF=3D"http://clients.rediff.com/signature/track_sig.=
asp"><IMG SRC=3D"http://ads.rediff.com/RealMedia/ads/adstream_nx.cgi/www.re=
diffmail.com/inbox.htm@Bottom" BORDER=3D0 VSPACE=3D0 HSPACE=3D0 HEIGHT=
=3D74 WIDTH=3D496></a>

--Next_1080192620---0-202.54.124.130-14525
Content-type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

Hi steve,
 The code base i am using is the 1181 linux-2.4 config ROM, on a linux-2.4.=
20 kernel.=20

Regards
Ramananthan.Ramakrishnan

On Wed, 24 Mar 2004 Steve Kinneberg wrote :
>On Wed, 2004-03-24 at 02:40, Ramanathan Ramakrishnan wrote:
> > Hi all,
> > while pinging from a linux box loaded with ip/1394, against . I got a p=
anic
> >
> > Kernel Bug at ieee1394_transactions.c:180 process ping (pid 1515, stack=
 page=3Dc3cab000.
> >
> > Looking into it the line it happens is
> >
> > BUG_ON(!test_and_clear(packet->tlabel, tp->pool));
> >
> > Now why should this happen ie a tlabel of one packet gets cleared befor=
e the concerned packet clears it?. Steve any idea?. This bug has be eluding=
 me for over a month
>
>I vaguely remember seeing something like that a long time ago, but I
>thought it was fixed.  Unfortunately, I don't remember the details.
>What version of code are you using?
>
> >
> > Regards
> > Ramanathan.R
>--
>Steve Kinneberg
>

--Next_1080192620---0-202.54.124.130-14525--




