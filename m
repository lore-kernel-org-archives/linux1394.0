Date: Sat, 25 Aug 2012 09:46:38 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Yet another firewire_ohci: Register access failure
Message-ID: <20120825094638.1eea120c@stein>
In-Reply-To: <503832E4.9090908@gmail.com>
References: <4FD8F9AE.6090602@gmail.com> <20120626215215.35977fec@stein>
	<4FEA32E9.9070700@gmail.com> <503832E4.9090908@gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: cyril <cyril42e@gmail.com>
Cc: linux1394-devel@lists.sf.net

On Aug 25 cyril wrote:
> Hi,
> Just want to let you know that if I compile the firewire stack
> (firewire_core, firewire_ohci and crc_itu...) in "hard" in the kernel
> (not as loadable modules), then it works just fine... (still with kernel
> 3.3.5)

What about the sdhci-pci driver for the device "0b:00.1 SD Host
controller"?  Did you leave this as a module, or did you link this
statically too, or did you perhaps disable it?
-- 
Stefan Richter
-=====-===-- =--- ==--=
http://arcgraph.de/sr/

