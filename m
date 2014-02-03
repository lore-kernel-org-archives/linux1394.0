Date: Mon, 3 Feb 2014 16:12:17 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] make read_phy_reg more robust when dealing with flaky
	hardware
Message-ID: <20140203161217.5743e30d@stein>
In-Reply-To: <52EC0C79.9010507@ladisch.de>
References: <20140131183504.GC3312@redhat.com>
	<52EC0C79.9010507@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>, Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

On Jan 31 Clemens Ladisch wrote:
> Jay Fenlason wrote:
>> on a machine here with a LSI FW322/323 chip, firewire_ohci sometimes (~20% of
>> the time or so) fails to probe successfully because it fails to read phy reg 4.
> 
> I got a few of these messages for my LSI FW643e; sometimes when unloading
> firewire-ohci.

I haven't seen those with my dual FW643e PCIe card, 2x [11c1:5901] (rev
07).  But maybe I saw it once at cold boot of Mac mini with FW323,
[11c1:5811] (rev 61):
https://bugzilla.kernel.org/show_bug.cgi?id=65151
(Comment 3 is from me, otherwise it's somebody else's report.)

As I noted there, maybe the read_phy_reg failures with Agere/LSI FWxxx
have been introduced by https://bugzilla.kernel.org/show_bug.cgi?id=65151.
Maybe.

(My PC with 2x FW643e is virtually never cold-booted and rarely
warm-booted.  I do occasionally unload and reload firewire-ohci, but not
as often anymore as I used to do in the past...  My other PC with FW323
is only rarely used.)

>> I've tested that this allows firewire_ohci to always probe succesfully
>> on the problematic machine I have here.  It also did not cause a
>> regression on a machine with a
>> "Texas Instruments XIO2200A IEEE-1394a-2000 Controller (PHY/Link) (rev
>> 01)" but I have not yet tested it on other chips.  We may want to add a
>> quirk to enable this functionality.

I haven't tested it yet, but from afar it looks safe to enable
unconditionally for all chips.

Jay, I need you to send a Signed-off-by line to the patch.  (Resend or
just put it into a reply to your original posting.)
-- 
Stefan Richter
-=====-====- --=- ---==
http://arcgraph.de/sr/



