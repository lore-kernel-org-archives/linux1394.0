Subject: Re: 2.5.67-mm3: Bad: scheduling while atomic with IEEE1394 then
	hard freeze ( lockup on CPU0)
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <20030417102113.771073ef.philippe.gramoulle@mmania.com>
References: <20030416000501.342c216f.philippe.gramoulle@mmania.com>
	<20030415160530.2520c61c.akpm@digeo.com>
	<20030416004933.GI16706@phunnypharm.org>
	<20030416184528.19c20372.philippe.gramoulle@mmania.com>
	<1050514375.589.1843.camel@stevek>
	<20030417003031.2b603167.philippe.gramoulle@mmania.com>
	<1050536111.1899.2246.camel@stevek>
	<20030417015209.1da13235.philippe.gramoulle@mmania.com>
	<1050541342.1903.2387.camel@stevek> <1050541758.1899.2394.camel@stevek>
	<20030417033206.14a82a15.philippe.gramoulle@mmania.com>
	<1050544059.13844.8.camel@localhost.localdomain>
	<1050545614.13844.23.camel@localhost.localdomain> 
	<20030417102113.771073ef.philippe.gramoulle@mmania.com>
Message-Id: <1050598455.7574.2435.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr 17 09:55:09 2003
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Philippe =?ISO-8859-1?Q?Gramoull=E9?= <philippe.gramoulle@mmania.com>
Cc: Ben Collins <bcollins@debian.org>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Thu, 2003-04-17 at 01:21, Philippe Gramoull=E9 wrote:
>=20
> Hi Steve
>=20
> Yes ! it works now with your pach applied ;o)
> (it doesn't with a plain r868 SVN checkout)

Cool!  I've been wondering about that PHY config packet thing for a
while now.  Now I know, its something that should be sent when ever a
particular node needs its force_root bit set.  I'll try to get a patch
out tomorrow (I'm a bit busy with other stuff today) to implement the
PHY config packet stuff more genericly.

>=20
> ohci1394_0: SelfID received, but NodeID invalid (probably new bus reset o=
ccurred): 0800FFC0
> ohci1394_0: SelfID received, but NodeID invalid (probably new bus reset o=
ccurred): 0800FFC0
> ieee1394: Host is IRM but not root, resetting

Hmmm.  This seems like an odd message.  The IRM doesn't necessarily need
to be the root node.  I think the intent of the code is to ensure that
the root node is cycle master capable.  The way it's currently coded,
while not truly compliant with 1394, isn't too harmful.  The worst it
can do is possibly cause an unnecessary bus reset.

--=20
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve@acmsystems.com




