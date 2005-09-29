From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: oops in sbp2util_find_command_for_SCpnt
Message-ID: <20050930032612.GI8095@conscoop.ottawa.on.ca>
References: <20050929200337.GA22184@suse.de> <433C6398.5020305@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <433C6398.5020305@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Sep 29 20:29:23 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Olaf Hering <olh@suse.de>

On Thu, Sep 29, 2005 at 11:58:48PM +0200, Stefan Richter wrote:

> The meta-bugzilla/ meta-list-archive called Google indicates that it may 
> happen after sbp2scsi_abort was called, like in your bug 113734. I'll 
> take a look at it some time next month.

Yep.  sbp2scsi_abort() calls sbp2scsi_complete_all_commands(), which
alters sbp2_command_orb_inuse without proper locking.

> Perhaps one of the patches that are pending for 2.6.14 may prevent such 
> situations already. I could create an equivalent patch for 2.6.13.x if 
> desired.

These won't, but see the patch I just posted.

Cheers,
Jody

> -- 
> Stefan Richter
> -=====-=-=-= =--= ===-=
> http://arcgraph.de/sr/
> 
> 
> -------------------------------------------------------
> This SF.Net email is sponsored by:
> Power Architecture Resource Center: Free content, downloads, discussions,
> and more. http://solutions.newsforge.com/ibmarch.tmpl
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

-- 



