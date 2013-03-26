Date: Tue, 26 Mar 2013 21:22:42 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: Fix 'failed to read phy reg' on FW643 rev8
Message-ID: <20130326212242.212a822f@stein>
In-Reply-To: <1364306830.12229.14.camel@thor.lan>
References: <1364059839-3335-1-git-send-email-peter@hurleysoftware.com>
	<514E26E3.3070608@ladisch.de> <1364082865.3437.10.camel@thor.lan>
	<1364154869.3204.7.camel@thor.lan> <20130326141643.12ab44f7@stein>
	<1364306830.12229.14.camel@thor.lan>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <peter@hurleysoftware.com>
Cc: linux1394-devel@lists.sourceforge.net

On Mar 26 Peter Hurley wrote:
> the patch also fixes a long-standing problem initializing the FW323 (rev 70)
> as well.
> 
> Regularly but without more specific pattern, when booting the FW323, the
> BM lock would fail with timeout [1]. I assumed it was the TI at the
> other end. Nope.
> 
> Regards,
> Peter Hurley
> 
> 
> [1] Typical BM lock failure message
> 
> [    6.056022] firewire_core 0000:07:06.0: BM lock failed (timeout), making local node (ffc0) root

I have yet to check your patch in detail, but if I am going to commit it,
I should add this information here to the changelog of the patch,
shouldn't I?
-- 
Stefan Richter
-=====-===-= --== ==-=-
http://arcgraph.de/sr/



