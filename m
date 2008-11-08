Message-ID: <4915EC7B.9080607@s5r6.in-berlin.de>
Date: Sat, 08 Nov 2008 20:46:03 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: detect and log TSB81BA3 erratum
References: <tkrat.f09c80ed76dd6c79@s5r6.in-berlin.de>
In-Reply-To: <tkrat.f09c80ed76dd6c79@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org

I wrote:
[...]
> TI's "TSB81BA3 Errata (Rev. C)" SLLZ015C.  These resets cause massive
> I/O failures.
> 
> Self-ID complete events after such resets consistently show more than
> one self-ID zero packet with i bit set ( = initiated reset).  If this
> happens, emit a warning in dmesg and suggest hardware workarounds to the
> user.

Apparently two initiators are OK when a node joins a bus.  My alarm goes
off too quickly.
-- 
Stefan Richter
-=====-==--- =-== -=---
http://arcgraph.de/sr/



