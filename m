Subject: Re: eth1394 in 2.4.27 is not interoperable with 2.6.7
From: Steve Kinneberg <kberg@pobox.com>
In-Reply-To: <20040901094904.CA9D81C5F07@ws1-2a.us4.outblaze.com>
References: <20040901094904.CA9D81C5F07@ws1-2a.us4.outblaze.com>
Message-Id: <1094051707.2757.10.camel@dell>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Sep  1 08:16:03 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Vladimir Chernyshov <greengrass@writeme.com>
Cc: linux1394-devel@lists.sourceforge.net

On Wed, 2004-09-01 at 02:49, Vladimir Chernyshov wrote:
> Greetings to linux1394 developers,
> 
> Ethernet over IEEE1394 implementation in 2.4.27 kernels is not
> interoprable with 2.6.7 kernels. The latter nowadays requires its peer
> to have a unit directory in its config ROM advertising ethernet
> capability, but the former is still missing it.

The eth1394 driver in the 2.4 kernels is not interoperable with anything
but itself.  That is because eth1394 in the 2.4 kernels does not comply
with RFC 2734.  The eth1394 driver in kernels newer than 2.6.4 do comply
with RFC 2734 and thus work with other implementations of IPv4 over 1394
(i.e., talks to WinXP and Mac OS X).

> 
> There was a patch to add the ethernet unit directory to ohci1394.c
> some time ago in this list. Although it is not a proper way to solve
> the problem, it does work. Are there any plans to fix this
> interoperability problem in this or another, proper, way in the
> official 2.4 kernels?

The patch to modify ohci1394 was the wrong way to solve the problem.  If
you need a compliant eth1394 driver for the 2.4 kernels, you can use the
code in the config-rom-2.4 branch in the Subversion repository.  Simply
replace the entire contents of drivers/ieee1394 with what is in that
branch.

1394 development for 2.4 kernels is frozen.  Only bug fixes will be
applied to the 2.4 code.  The code in the config-rom-2.4 branch
implements far too many new features to be officially included in the
2.4 kernel.  It is not possible to break out just the eth1394 changes as
all the changes in the config-rom-2.4 branch are required for proper
compliance with RFC 2734.


-- 
Steve Kinneberg




