Date: Fri, 19 Jul 2013 09:25:29 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Register Access Failure
Message-ID: <20130719092529.4ddc2587@stein>
In-Reply-To: <51E70CCD.7050003@hurleysoftware.com>
References: <51E6E53F.8030600@microbeef.com>
	<51E701E5.7080807@hurleysoftware.com>
	<28ED8F7C55FF594FB545E0CA2BA3DFD20279A5@SVR-BOI-MAIL1.mwi.internal>
	<51E70CCD.7050003@hurleysoftware.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: Harold Breeden <hbreeden@microbeef.com>
Cc: linux1394-devel@lists.sf.net

On Jul 17 Peter Hurley wrote:
> On 07/17/2013 05:19 PM, Harold Breeden wrote:
> > The result of:
> > uname -r -v -p -i -o
> > 2.6.32-358.14.1.el6.x86_64 #1 SMP Tue Jul 16 23:51:20 UTC 2013 x86_64 x86_64 GNU/Linux
> >
> > This is a Dell Latitude E5420 on which I ityesterday I installed Centos 6.3 and ran all updates.
> 
> Ok.
> 
> This is likely a known issue with the O2 Micro controller for which
> there is currently no fix or workaround. You can confirm the hardware with
> 
> lspci -s 00.1a.0 -vv

Harold,
if this is indeed one of these O2Micro combo controllers, then it is
recommendable to blacklist the firewire-ohci module until this is fixed
(for which we have no timeline at all) as long as you don't need to
connect IEEE 1394 devices.  If in doubt how to do that, look for a recipe
for blacklisting of kernel modules specifically for your Linux
distribution.  It's straightforward but details may differ between
distributions.
-- 
Stefan Richter
-=====-===-= -=== =--==
http://arcgraph.de/sr/

