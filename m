Message-ID: <20090518234006.30594.qmail@stuge.se>
Date: Tue, 19 May 2009 01:40:06 +0200
From: Peter Stuge <peter@stuge.se>
Subject: Re: [RFC patch] Update to firewire-ipv4
References: <20090518170806.GA32034@redhat.com>
	<4A11B175.8080504@s5r6.in-berlin.de>
	<20090518170806.GA32034@redhat.com>
MIME-Version: 1.0
In-Reply-To: <4A11B175.8080504@s5r6.in-berlin.de>
	<20090518170806.GA32034@redhat.com>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Jay Fenlason wrote:
> It needs better throughput testing than just a couple of ad-hoc
> "ping -f"s.

Look for iperf.


Stefan Richter wrote:
> since broadcast transmissions are rarely used for bandwidth
> intensive things.  Or are they?  (Networking virgin speaking here.)

No, not really.

Multicast is a different matter though, I don't know if that is
important to consider in the same context as broadcast, when on 1394.


//Peter



