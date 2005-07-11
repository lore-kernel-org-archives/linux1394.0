From: Ben Collins <bcollins@debian.org>
Subject: Re: eth1394 needs a hack
Message-ID: <20050711181616.GE8186@phunnypharm.org>
References: <smsovjj2.1121066022.9737200.khali@localhost> <42D2AC3B.4040800@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <42D2AC3B.4040800@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jul 11 11:17:54 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

I appled the workaround to the linux1394 repo with a note.

On Mon, Jul 11, 2005 at 07:28:27PM +0200, Stefan Richter wrote:
> Jean Delvare wrote:
> >the other system, which has an ieee1394b device, required me to hack the
> >eth1394 driver as described here:
> >
> >http://sourceforge.net/mailarchive/message.php?msg_id=9950600
> >
> >The post says it is only a hack, so I understand it shouldn't be applied
> >to mainstream. But what would the correct fix be?
> 
> Maybe the questions are,
>  - can and should rawiso be enhanced for larger buffers?
>  - If yes, when will it happen?
> 
> If it does not happen soon, we should extend the expressions in eth1394 to
> conditionally cap the buffer size at 2048 or at half the architecture's
> page size or whatever, and add a TODO or FIXME note. (Remove the workaround
> once rawiso was enhanced.) --- If such an enhancement to rawiso will not
> happen, then that change should go in as permanent fix or workaround.
> 
> Or should the calculation of possible buffer sizes go down below the rawiso
> interface? Upper layers would depend a bit less on implementation details
> below the interface then.
> -- 
> Stefan Richter
> -=====-=-=-= -=== -=-==
> http://arcgraph.de/sr/
> 
> 
> -------------------------------------------------------
> This SF.Net email is sponsored by the 'Do More With Dual!' webinar happening
> July 14 at 8am PDT/11am EDT. We invite you to explore the latest in dual
> core and dual graphics technology at this free one hour event hosted by HP,
> AMD, and NVIDIA.  To register visit http://www.hp.com/go/dualwebinar
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
SwissDisk  - http://www.swissdisk.com/



