From: Andrew Morton <akpm@osdl.org>
Subject: Re: [patch 2/2] sbp2: fix hang on unload
Message-Id: <20050309010038.5df37caf.akpm@osdl.org>
In-Reply-To: <20050223233607.GU1111@conscoop.ottawa.on.ca>
References: <200502230958.j1N9wcMA020943@shell0.pdx.osdl.net>
	<20050223220134.GR1111@conscoop.ottawa.on.ca>
	<20050223145646.460c15c3.akpm@osdl.org>
	<20050223233607.GU1111@conscoop.ottawa.on.ca>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar  9 01:01:39 2005
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>
Cc: hugang@soulinfo.com, linux1394-devel@lists.sourceforge.net

Jody McIntyre <scjody@modernduck.com> wrote:
>
> (ccing linux1394-devel in case someone there knows...)
> 
>  On Wed, Feb 23, 2005 at 02:56:46PM -0800, Andrew Morton wrote:
>  > 
>  > You replied, but forgot to type anything ;)
> 
>  Damn, I wonder where that message went :(
> 
>  > > > From: Hu Gang <hugang@soulinfo.com>
>  > > > 
>  > > > This is an untested fix for sbp2 based on Parag Warudkar's recently-merged
>  > > > fix for raw1394.
> 
>  I don't want to accept this patch without either someone who can
>  reproduce the problem or an explanation of why it's a problem.  I spent
>  some time looking through the code today and can't see any reason why
>  ordering of hpsb_unregister_protocol and hpsb_unregister_highlevel
>  would matter.  I also don't experience any hangs when removing sbp2, and
>  couldn't even reproduce Parag's raw1394 bug.  Accepting a fix for
>  something that may not even be a problem seems unwise.

Guys, any progress on this one?



