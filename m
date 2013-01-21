Message-ID: <50FCDD89.3020403@gmail.com>
Date: Mon, 21 Jan 2013 07:17:45 +0100
From: Stephan Gatzka <stephan.gatzka@gmail.com>
MIME-Version: 1.0
Subject: Re: [RFC:] struct net_device_ops: Add function pointer to fill device
	specific ndisc information
References: <50FC2EE4.3080705@gmail.com>
	<20130120212233.GA6776@ppwaskie-mobl2.amr.corp.intel.com>
In-Reply-To: <20130120212233.GA6776@ppwaskie-mobl2.amr.corp.intel.com>
Reply-To: stephan.gatzka@gmail.com
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Waskiewicz Jr, Peter P" <peter.p.waskiewicz.jr@intel.com>
Cc: yoshfuji@linux-ipv6.org, netdev@vger.kernel.org, linux1394-devel@lists.sourceforge.net, stefanr@s5r6.in-berlin.de, davem@davemloft.net


> I'm no expert on firewire requirements, but if you go down the path
> of adding a net_device_ops member, I'd recommend adding a pointer
> to your own struct of ops.  This would be similar to wireless ops.
>
> Only a suggestion, since you may still need to add more ops later
> on, and this way you can contain the inflation to a firewire-specific
> struct of function pointers.
>

Thanks for your note. Right now I only need on function pointer for 
filling RFC3146 information and I can imagine doing the same for 
IPv4/ARP which would be a second function.

Stephan



