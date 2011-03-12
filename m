Date: Sat, 12 Mar 2011 20:12:31 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: core: increase default SPLIT_TIMEOUT value
Message-ID: <20110312201231.30d1ef84@stein>
In-Reply-To: <20110312195656.5609c16d@stein>
References: <4D74B19B.4030707@ladisch.de>
	<20110312195656.5609c16d@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

On Mar 12 Stefan Richter wrote:
> Hmm, Windows XP SP3 and Mac OS X 10.4.11 both do not allow to read
> Split_Timeout_Hi or _Lo.
> 
> Focusrite Saffire PRO 24 has this:  Hi = 1, Lo = 1600 << 19, i.e. 1200 ms
> 
> Terratec Phase X24FW, Digital Everywhere FireDTV, and Apple iSight have the
> default Hi = 0 and Lo = 800 << 19, i.e. 100 ms.

PS:  My two OXUF936QSE devices, of which one has the
response-after-split-timeout issue, also feature the default value.
-- 
Stefan Richter
-=====-==-== --== -==--
http://arcgraph.de/sr/



