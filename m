Subject: Re: 2.5.67-mm3: Bad: scheduling while atomic with IEEE1394 then
	hard freeze ( lockup on CPU0)
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <20030416184528.19c20372.philippe.gramoulle@mmania.com>
References: <20030416000501.342c216f.philippe.gramoulle@mmania.com>
	<20030415160530.2520c61c.akpm@digeo.com>
	<20030416004933.GI16706@phunnypharm.org> 
	<20030416184528.19c20372.philippe.gramoulle@mmania.com>
Message-Id: <1050514375.589.1843.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr 16 10:34:06 2003
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Philippe =?ISO-8859-1?Q?Gramoull=E9?= <philippe.gramoulle@mmania.com>
Cc: Ben Collins <bcollins@debian.org>, Andrew Morton <akpm@digeo.com>, linux-kernel@vger.kernel.org, Greg KH <greg@kroah.com>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Wed, 2003-04-16 at 09:45, Philippe Gramoull=E9 wrote:
>=20
> # dmesg
> oot is not IRM capable, resetting...
> ieee1394: Remote root is not IRM capable, resetting...
> ieee1394: Remote root is not IRM capable, resetting...
> ieee1394: Remote root is not IRM capable, resetting...
> [message repeated 178 times and as long as the DV Camcorder in turned on]

I realize this isn't the problem you're really concerned about, but the
above may happen if you are using a version of the 1394 code off the
linux-2.4 branch prior to the patch I sent to the list Monday that Ben
recently applied.  (You should be able to get around this without
downloading the latest code and recompiling by setting attempt_root=3D1
when insmodding ohci1394.

--=20
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve@acmsystems.com




