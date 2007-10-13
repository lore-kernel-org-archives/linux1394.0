Subject: Re: Bonding support for eth1394?
References: <FFB081ED-646B-489D-8836-FBA619A57E3E@gmail.com>
	<47106EDE.1090601@s5r6.in-berlin.de>
From: Roland Dreier <rdreier@cisco.com>
Date: Sat, 13 Oct 2007 08:34:44 -0700
In-Reply-To: <47106EDE.1090601@s5r6.in-berlin.de> (Stefan Richter's message of
	"Sat, 13 Oct 2007 09:08:14 +0200")
Message-ID: <adair5bm3jf.fsf@cisco.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: netdev@vger.kernel.org, linux1394-devel@lists.sourceforge.net

 > The bonding sources have a few occurrences of EOPNOTSUPP.  Unless I
 > missed something, they are all related to setting the hardware address
 > of the interface.  AFAICS this is impossible with IP over FireWire.  If
 > it is crucial to bonding to be able to change the slaves' hardware
 > addresses, then you are out of luck.

There are a few changes to the bonding driver pending that will add
support for bonding IP-over-InfiniBand interfaces.  IPoIB also cannot
change its HW address, so the patches address that issue.

Once those patches land, bonding eth1394 interfaces may "just work".

 - R.



