Message-ID: <4C0FE716.6000802@s5r6.in-berlin.de>
Date: Wed, 09 Jun 2010 21:10:14 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: tasklets
References: <tkrat.eef71765e28bd87b@s5r6.in-berlin.de>
	<4C0CD418.10505@ladisch.de> <4C0D5C52.2090209@s5r6.in-berlin.de>
	<4C0DEC03.5070606@ladisch.de> <4C0DF0D2.5030702@s5r6.in-berlin.de>
In-Reply-To: <4C0DF0D2.5030702@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> one of the rt people demonstrated a networking driver with threaded
> IRQs without apparent downside to throughput.  OK, [requirements] are
> different WRT drivers/firewire:
>   - Its isochronous I/O is concerned with bound latency and low latency,
>     not throughput.
>   - Its async I/O (fw-sbp2, fw-net) is concerned with getting [transaction
>     labels] recycled as fast as they are consumed.  (And with throughput.)

PS:  Another aspect of fw-net is its high interrupt frequency and
whether this could be mitigated.
-- 
Stefan Richter
-=====-==-=- -==- -=--=
http://arcgraph.de/sr/



