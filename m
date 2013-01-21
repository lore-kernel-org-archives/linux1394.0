Message-ID: <50FD4D79.1000308@linux-ipv6.org>
Date: Mon, 21 Jan 2013 23:15:21 +0900
From: YOSHIFUJI Hideaki <yoshfuji@linux-ipv6.org>
MIME-Version: 1.0
Subject: Re: [RFC:] struct net_device_ops: Add function pointer to fill device
	specific ndisc information
References: <50FC2EE4.3080705@gmail.com>
	<20130120212233.GA6776@ppwaskie-mobl2.amr.corp.intel.com>
	<50FCDD89.3020403@gmail.com> <20130121092806.3c741bd2@stein>
	<50FD3575.1060303@linux-ipv6.org>
In-Reply-To: <50FD3575.1060303@linux-ipv6.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
Cc: YOSHIFUJI Hideaki <yoshfuji@linux-ipv6.org>, netdev@vger.kernel.org, "Waskiewicz Jr, Peter P" <peter.p.waskiewicz.jr@intel.com>, Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net, davem@davemloft.net

YOSHIFUJI Hideaki wrote:
> Stefan Richter wrote:
> 
>>   b) RFC 2734 MCAP (Multicast Channel Allocation Protocol):  currently not
>>      implemented; not sure if needed (I see a few big downsides to using
>>      per-multicast-group channels); not sure if networking core support
>>      would be needed for this
> 
> It is definitely needed because we need to listen on multicast group
> for NDP, which might have already had its own channel.

Sorry, this was unclear and incorrect.  RFC3146 Section 9
(IPv6 Multicast) says that packets for all-nodes/all-routers/
solicited-node multicast addresses must be sent via broadcast
channel.  So, NDP should work without MCAP.

But, even so, I do not want to have broken implementation without
MCAP, or at least, we need prepare to support full multicast.
I do NOT want to have patchy implementation just for NDISC.

With extended MAC, networking core (including IPv4/IPv6) does not
need to be changed very much for supporting MCAP; no new hooks,
no new callbacks.

--yoshfuji



