From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: [PATCH 0/7] ieee1394 updates
Message-ID: <20051103234406.GB3062@conscoop.ottawa.on.ca>
References: <435B7411.3080704@s5r6.in-berlin.de> <43668952.6010708@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <43668952.6010708@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Nov  3 15:46:36 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Ben Collins <bcollins@debian.org>, Dan Dennedy <dan@dennedy.org>

On Mon, Oct 31, 2005 at 10:14:58PM +0100, Stefan Richter wrote:
> Hi all,
> 
> if there are no objections, I will forward the following patches to akpm 
> next weekend:
> 
> [PATCH 1/7] ieee1394: fix sbp2_command_orb_inuse locking
> [PATCH 2/7] ieee1394: remove sbp2's TYPE_RBC and 10byte handling
> [PATCH 3/7] ieee1394: remove sbp2's tracking of device type
> [PATCH 4/7] ieee1394: partial whitespace cleanup
> [PATCH 5/7] ieee1394: remove version strings
> [PATCH 6/7] ieee1394: consolidate kmalloc and kzalloc
> [PATCH 7/7] ieee1394: remove unused macros from dv1394 and video1394

I don't object to these patches.. we should really be doing this through
git though.  I now have a tree setup that I can ask akpm to pull
regularly, and I can put any future patches in there too, like I was
doing previously with BK.

Does anyone object to me doing this?  Ben, you previously asked akpm to
pull your tree but since you haven't done anything with it, I'd like to
resume doing this.

Cheers,
Jody

> Patches 1/7...3/7 appeared on the list before, therefore I will only 
> post patch 4/7...7/7. All patches are also stored at 
> http://me.in-berlin.de/~s5r6/linux1394/patches/ .
> -- 
> Stefan Richter
> -=====-=-=-= =-=- =====
> http://arcgraph.de/sr/
> 
> 
> -------------------------------------------------------
> This SF.Net email is sponsored by the JBoss Inc.
> Get Certified Today * Register for a JBoss Training Course
> Free Certification Exam for All Training Attendees Through End of 2005
> Visit http://www.jboss.com/services/certification for more information
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

-- 



