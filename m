Message-ID: <4711087E.1050005@s5r6.in-berlin.de>
Date: Sat, 13 Oct 2007 20:03:42 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Bonding support for eth1394?
References: <FFB081ED-646B-489D-8836-FBA619A57E3E@gmail.com>	<47106EDE.1090601@s5r6.in-berlin.de>
	<adair5bm3jf.fsf@cisco.com>
In-Reply-To: <adair5bm3jf.fsf@cisco.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Roland Dreier <rdreier@cisco.com>
Cc: netdev@vger.kernel.org, linux1394-devel@lists.sourceforge.net

Roland Dreier wrote:
> There are a few changes to the bonding driver pending that will add
> support for bonding IP-over-InfiniBand interfaces.  IPoIB also cannot
> change its HW address, so the patches address that issue.
> 
> Once those patches land, bonding eth1394 interfaces may "just work".

Sounds promising.  I will keep an eye on it.
-- 
Stefan Richter
-=====-=-=== =-=- -==-=
http://arcgraph.de/sr/



