From: Bernhard Kaindl <bk@suse.de>
Subject: Re: Fw: [Bugme-new] [Bug 6114] New: Initio sbp2 causes: "slab error
 in cache_free_debugcheck(): cache `size-512(DMA)': double free, or memory
 outside" object was overwritten
In-Reply-To: <43FB9FE5.8070309@s5r6.in-berlin.de>
Message-ID: <Pine.LNX.4.64.0602220041070.21474@jbgna.fhfr.qr>
References: <20060221040511.35b69d26.akpm@osdl.org> <43FB6545.8080103@s5r6.in-berlin.de>
 <43FB67BD.7030101@s5r6.in-berlin.de> <20060221134543.5f844d7c.akpm@osdl.org>
 <43FB9FE5.8070309@s5r6.in-berlin.de>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb 21 15:55:01 2006
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>, Al Viro <viro@ftp.linux.org.uk>
Cc: Andrew Morton <akpm@osdl.org>, bcollins@debian.org, scjody@modernduck.com, linux1394-devel@lists.sourceforge.net

On Wed, 22 Feb 2006, Stefan Richter wrote:
> Andrew Morton wrote:
> > OK, thanks.  Could you please take care of getting whatever you think is
> > suitable into 2.6.16?  Send me whatever you think we'll need, put big
> > flashing lights on it, etc?
> 
> Sure enough. Meanwhile I got mail from Bernhard K. that he still sees slab
> errors. I am trying to reproduce it... (I've got an Initio bridge which let
> the kernel panic before the patch.)

I tested the current ieee1394 cumulative patch in -mm1 from
ftp://ftp.kernel.org/pub/linux/kernel/people/akpm/patches/2.6/2.6.16-rc4/2.6.16-rc4-mm1/broken-out/git-ieee1394.patch
with my Initio and it still triggered the CONFIG_DEBUG_SLAB detector.

This patch from Al Viro fixed the slab message for me:

Re: TYPE_RBC cache fixes (sbp2.c affected)
2006-02-21 13:51
http://sourceforge.net/mailarchive/message.php?msg_id=14879016

Bernhard
--
PS: My bug report for this was: http://bugzilla.kernel.org/show_bug.cgi?id=6114



