From: Ben Collins <bcollins@debian.org>
Subject: Re: [bug?] raw1394: down_interruptible result not checked
Message-ID: <20050714213317.GE13229@phunnypharm.org>
References: <20050714093228.GB2474@homer.coderock.org>
Mime-Version: 1.0
In-Reply-To: <20050714093228.GB2474@homer.coderock.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jul 14 14:37:25 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Domen Puncer <domen@coderock.org>
Cc: linux1394-devel@lists.sourceforge.net

Yeah, that's going to be a bit tricky. We should probably cancel all
pending requests at that point, but getting out of that code cleanly is
going to be a bit difficult.

I'll see what I can come up with.

On Thu, Jul 14, 2005 at 11:32:28AM +0200, Domen Puncer wrote:
> Hi.
> 
> This (well... every) down_interruptible() should probably be checked:
> 
> raw1394_release:
>    2803                 if (!done)
>    2804                         down_interruptible(&fi->complete_sem);
> 
> 
> 	Domen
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



