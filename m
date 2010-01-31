Message-ID: <4B655C08.3020504@s5r6.in-berlin.de>
Date: Sun, 31 Jan 2010 11:31:36 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: net: fix panic in fwnet_write_complete
References: <574312453.20100114002526@gmail.com>
	<4B4E4D73.5060100@s5r6.in-berlin.de>
	<4B4E4FD7.9060403@s5r6.in-berlin.de>
	<4B53291A.5050901@s5r6.in-berlin.de>
	<1833218156.20100118151651@gmail.com>
	<4B547154.40700@s5r6.in-berlin.de>
	<tkrat.a8b022df2a5d588d@s5r6.in-berlin.de>
	<4B54FFF9.9000906@s5r6.in-berlin.de>
	<4B5F4C10.9040300@s5r6.in-berlin.de>
	<221196491.20100131124528@gmail.com>
In-Reply-To: <221196491.20100131124528@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?UTF-8?B?0JjQu9GM0Y8g0JHQsNGB0LjQvQ==?= <basinilya@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

=D0=98=D0=BB=D1=8C=D1=8F =D0=91=D0=B0=D1=81=D0=B8=D0=BD wrote:
> SR> Stefan Richter wrote:
> SR> I am going to send a pull request for some other unrelated firewire
> SR> fixes to Linus about tomorrow.
[...]
> SR> What is your impression --- does this first incomplete fix decrease t=
he
> SR> likelihood of crashes enough to make it worth to include it in a pull
> SR> request already?  I haven't done more extensive firewire-net tests si=
nce
> SR> last week yet, hence it is hard to tell for me how severe the new iss=
ue
> SR> is in practical use.
[...]
> Hi. Have just found 4 letters from you in gmail spam bin, including
> this one.

(One reason may be that my mail service provider occasionally gets
blacklisted in SORBS, perhaps other DNSBLs.  Or they distrust kyrillic
letters in mails from .de or whatever.)

> Your fix does decrease the chance of crash. Without the fix
> crashes randomly occured within 3 minutes. With the fix - only after
> 10 minutes of copying. These 2 bugs are probably unrelated.

OK.  The patch didn't make it into 2.6.33-rc6 from last Friday but I
will see to it that it gets merged before the final release.  I will
also try to find time to learn more about the other bug.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D-=3D- ---=3D =3D=3D=3D=3D=3D
http://arcgraph.de/sr/



