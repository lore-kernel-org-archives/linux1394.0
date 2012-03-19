Date: Mon, 19 Mar 2012 14:24:01 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH 7/7] firewire: allow explicit flushing of iso packet
	completions
Message-ID: <20120319142401.37312ea7@stein>
In-Reply-To: <4F66F5ED.2090206@ladisch.de>
References: <4F5E607B.1010109@ladisch.de> <20120317112224.68de1303@stein>
	<4F6622CC.4080704@ladisch.de> <4F66242F.8090504@ladisch.de>
	<20120318224922.33d93f74@stein> <4F66F5ED.2090206@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net, Alexander Neundorf <neundorf@kde.org>

On Mar 19 Clemens Ladisch wrote:
> The important patches (6+7) aren't used by current code (expect maybe
> FFADO when using period sizes larger than 1024; I didn't test that).

Well, let's see who sends a libraw1394 raw1394_iso_recv_flush() patch
first; you or Alexander. :-)

And Alexander's irq_interval problem http://marc.info/?t=132606012800004
is solved by patch 6, right?  So at least patch 6 is "used" by current
code already.

> >> +EXPORT_SYMBOL(fw_iso_context_flush_completions);
[...]
> > Do you expect a user of this symbol to show up on one or another
> > development repo in a not so distant future?
> 
> Yes, but probably not in time for 3.4.

I'll try to get the export merged in a few days if you prefer it to go in
now, at the risk that somebody removes it again subsequently.  (Don't know
if git's conflict detection would catch that at a merge between mainline
and external tree.)
-- 
Stefan Richter
-=====-===-- --== =--==
http://arcgraph.de/sr/



