Message-ID: <459F943B.4080902@s5r6.in-berlin.de>
Date: Sat, 06 Jan 2007 13:21:15 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [Freebob-devel] Presonus Firepod dies every once in a while...
References: <e2d049c50701052124m243fa7fcl4c719e4050c75050@mail.gmail.com>
	<459F6EBB.3050207@monom.org>
In-Reply-To: <459F6EBB.3050207@monom.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Arthur Moore <arthur.moore@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net, Daniel Wagner <wagi@monom.org>, freebob-devel@lists.sourceforge.net

Daniel Wagner wrote:
> Arthur Moore wrote:
>> Trying to figure this out. I've been running the presonus firepod with
>> freebob and it dies unexpectantly with this error in dmesg:
>>
>> ohci1394: fw-host0: Unrecoverable error!
>> ohci1394: fw-host0: Iso Xmit 0 Context died: ctrl[60649806] cmdptr[f000e2c3]
> 
> The DMA for the iso context does not work anymore. We have seen that 
> kind of error with the Ricoh chipset [1][2]. IRC, it is not resolved 
> yet. I have promised to look into but haven't found the time for it.
> 
> 
> [1] http://article.gmane.org/gmane.linux.kernel.firewire.devel/7349
> [2] http://article.gmane.org/gmane.linux.kernel.firewire.user/2174

Arthur, what model + make of FireWire card and chip do you have?

According to the freebob-devel archive, you have an RT kernel. How are
the priorities set?

And I suppose this posting from 2006-12-28 is yours too:
http://marc.theaimsgroup.com/?l=freebob-devel&m=116733929028999
| Being using my Firepod very successfully for about three months with
| Freebob (using the debian packages from the website). For some reason
| Jack now hates me. It will start up with the firepod, and then after a
| few seconds I get the "Aborted" message. No explanation.
...
Did you update the kernel or libraries or something else recently before
the issue appeared?

If you know how to configure + build + install a kernel from source,
could you apply the "debug-warn-if-we-sleep-in-an-irq-for-a-long-time"
patch mentioned in http://bugzilla.kernel.org/show_bug.cgi?id=6070 and
see if you get those warnings?
-- 
Stefan Richter
-=====-=-=== ---= --==-
http://arcgraph.de/sr/



