Message-ID: <20040324104026.24092.qmail@webmail7.rediffmail.com>
MIME-Version: 1.0
From: "Ramanathan  Ramakrishnan" <asm2raja@rediffmail.com>
Reply-To: "Ramanathan  Ramakrishnan" <asm2raja@rediffmail.com>
Subject: Panic while pinging from ip/1394 
Content-type: multipart/alternative;
	boundary="Next_1080124826---0-202.54.124.152-24085"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar 24 04:19:19 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

 This is a multipart mime message


--Next_1080124826---0-202.54.124.152-24085
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
MIME-Version: 1.0
Content-Type: text/plain; charset="iso-8859-1"

<P>
Hi all,<BR>
while pinging from a linux box loaded with ip/1394, against . I got a panic=
 <BR>
<BR>
Kernel Bug at ieee1394_transactions.c:180 process ping (pid 1515, stack pag=
e=3Dc3cab000.<BR>
<BR>
Looking into it the line it happens is<BR>
<BR>
BUG_ON(!test_and_clear(packet-&gt;tlabel, tp-&gt;pool));<BR>
<BR>
Now why should this happen ie a tlabel of one packet gets cleared before th=
e concerned packet clears it?. Steve any idea?. This bug has be eluding me =
for over a month<BR>
<BR>
Regards<BR>
Ramanathan.R=20
</P>
<br><br>
<A target=3D"_blank" HREF=3D"http://clients.rediff.com/signature/track_sig.=
asp"><IMG SRC=3D"http://ads.rediff.com/RealMedia/ads/adstream_nx.cgi/www.re=
diffmail.com/inbox.htm@Bottom" BORDER=3D0 VSPACE=3D0 HSPACE=3D0 HEIGHT=
=3D74 WIDTH=3D496></a>

--Next_1080124826---0-202.54.124.152-24085
Content-type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

Hi all,
while pinging from a linux box loaded with ip/1394, against . I got a panic=
=20

Kernel Bug at ieee1394_transactions.c:180 process ping (pid 1515, stack pag=
e=3Dc3cab000.

Looking into it the line it happens is

BUG_ON(!test_and_clear(packet->tlabel, tp->pool));

Now why should this happen ie a tlabel of one packet gets cleared before th=
e concerned packet clears it?. Steve any idea?. This bug has be eluding me =
for over a month

Regards
Ramanathan.R=20=

--Next_1080124826---0-202.54.124.152-24085--




