From: Ben Collins <bcollins@debian.org>
Subject: Re: How to debug device with 'Error parsing configrom' error?
Message-ID: <20050329202049.GL23313@phunnypharm.org>
References: <19582.192.91.147.36.1112109556.squirrel@192.91.147.36> <1112122427.7631.19.camel@kino.dennedy.org> <43825.192.91.147.36.1112127318.squirrel@192.91.147.36>
Mime-Version: 1.0
In-Reply-To: <43825.192.91.147.36.1112127318.squirrel@192.91.147.36>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar 29 12:20:06 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Brian Wagener <brian@forceconstant.com>
Cc: Dan Dennedy <dan@dennedy.org>, linux1394-devel@lists.sourceforge.net

Yes. Use 2.6.11. The 2.6.7 ieee1349 stack is really old.

On Tue, Mar 29, 2005 at 03:15:18PM -0500, Brian Wagener wrote:
> No I am not using a hub, and this is running on kernel 2.6.7 with same
> ieee1394 version.  I will try rebuilding kernel with debug turned on. 
> Should I upgrade my kernel/ieee1394 version?
> Thanks,
> Brian
> 
> > On Tue, 2005-03-29 at 10:19 -0500, Brian Wagener wrote:
> >> I am working with some custom hardware, and currently get the following
> >> error "ieee1394: Error parsing configrom for node 0-00:1023", it is
> >> possible the config rom of the device has some values not standard, how
> >> can I turn debug on to see what is wrong, or force it to work.
> >
> > First of all, do you have a hub? This is not unusual to see on hubs.
> > Secondly, you enable verbose debugging for IEEE 1394 in the kernel
> > config. In your next message, please indicate your kernel version and
> > ieee1394 version if different than kernel.
> >
> >
> >
> 
> 
> 
> 
> -------------------------------------------------------
> SF email is sponsored by - The IT Product Guide
> Read honest & candid reviews on hundreds of IT Products from real users.
> Discover which products truly live up to the hype. Start reading now.
> http://ads.osdn.com/?ad_id=6595&alloc_id=14396&op=click
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



