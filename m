From: Ben Collins <bcollins@debian.org>
Subject: Re: Fix for hanging ohci driver
Message-ID: <20021116153516.GF522@phunnypharm.org>
References: <3DD4FAD8.1030508@ict.tuwien.ac.at> <20021116045033.GB522@phunnypharm.org> <3DD61898.4020902@ict.tuwien.ac.at>
Mime-Version: 1.0
In-Reply-To: <3DD61898.4020902@ict.tuwien.ac.at>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Nov 16 07:37:01 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Manfred Weihs <weihs@ict.tuwien.ac.at>
Cc: Linux1394 devel <linux1394-devel@lists.sourceforge.net>

On Sat, Nov 16, 2002 at 11:06:16AM +0100, Manfred Weihs wrote:
> Ben Collins wrote:
> >Thanks for tracking this down! I redid the self-id interrupt handling in
> >r667 based on your patch and comments. Can you try that rev and see if
> >you can force (or not force) the old behavior you experienced?
> 
> 
> Thanks. I will try it next week.
> 
> BTW: Your patch did not exactly, what your comment in the commit says. 
> Your comment says, "we move the clearing of the clearing of the bus 
> reset and enabling of the bus reset interrupt into the valid node-id 
> block." But in fact you did not move the clearing of the event and the 
> other stuff into the valid node-id block; instead you moved it into the 
>  host->in_bus_reset block.
> I am not sure, what you really intended to do, but you should probably 
> check this.

You're right. Clearing the event though is done no matter what. We
acknowledge we handled the event in some way.

The other stuff should only be done in a valid node-id situation. That
was my intention, but I missed the boat on getting it right the first
time.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



