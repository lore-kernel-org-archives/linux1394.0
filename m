Message-ID: <402FDBEA.5040907@bitplanet.net>
From: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
MIME-Version: 1.0
Subject: Re: Persistent devices using nodemgr with driver support
References: <20040214144201.GB594@phunnypharm.org>	 <1076789037.3848.110.camel@dell.kberg.us>	 <1076860660.1803.2.camel@Wizard.knechthome.com>	 <402F9CAB.4080901@bitplanet.net> <1076874978.2362.66.camel@Wizard.knechthome.com>
In-Reply-To: <1076874978.2362.66.camel@Wizard.knechthome.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb 15 12:56:00 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <markknecht@comcast.net>
Cc: , Ben Collins <bcollins@debian.org>, Linux-1394-X-Dev <linux1394-devel@lists.sourceforge.net>

Mark Knecht wrote:
[...]

> again. (I.e. more consistent, I guess. However, and this is where I'm
> most certainly missing the real point, if this 'detached' device device
> was physically attached to another system, changed in some way (as in a
> hard drive being reformatted or just directories moving around) I don't
> see what is supposed to happen when this limboed device becomes active
> again.

If you unplug a mounted drive in the first place, you're in trouble 
already.  With this limbo-idea, you can plug it back in and have it work 
again.  One could imagine the Desktop Environment would show a warning 
dialog box saying "You've unplugged a mounted device.  If you really 
want to remove it plug it back in and unmount it first to avoid data loss."

Kristian



