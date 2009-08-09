Message-ID: <4A7F3823.3000400@s5r6.in-berlin.de>
Date: Sun, 09 Aug 2009 22:57:07 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: New Stack or Old Stack on PPC
References: <5E83C7A2-A17E-4B03-A794-89210C2FC652@mhlabs.com>
	<20090805125345.GZ10404@ltw.loris.tv>
	<4A79C87F.5060303@s5r6.in-berlin.de>
	<708B1845-B945-43E1-A6EF-A20373AA8B71@mhlabs.com>
In-Reply-To: <708B1845-B945-43E1-A6EF-A20373AA8B71@mhlabs.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "B.J. Buchalter" <bj@mhlabs.com>
Cc: linux1394-devel@lists.sourceforge.net

B.J. Buchalter wrote:
> I noticed that the juju stack does not compute the Speed Map as bus 
> master; ieee1394 does appear to do that. Is this something that is 
> planned or desired.

The Speed Map CSR is obsolete since 1394a-2000.  This CSR is rather 
useless since it contains only 1394-1995/ 1394a-2000 PHY speeds, but not 
1394b-2002 PHY speeds nor the link speeds.

If you are interested in the top speed between local node and a remote 
node, taking all involved PHY port speeds and local and remote link 
speed into account, you can currently retrieve it with an ioctl in the 
<linux/firewire-cdev.h> API v2, i.e. in 2.6.30 and later.  There is no 
equivalent in the raw1394 kernel API.
-- 
Stefan Richter
-=====-==--= =--- -=--=
http://arcgraph.de/sr/



