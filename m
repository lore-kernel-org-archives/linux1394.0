From: Ben Collins <bcollins@debian.org>
Subject: Re: UPDATE: Per node tlabel's now implemented
Message-ID: <20021018172030.GC540@phunnypharm.org>
References: <20021018155638.GX540@phunnypharm.org> <000401c276c7$e254c150$b50aa8c0@mknecht>
Mime-Version: 1.0
In-Reply-To: <000401c276c7$e254c150$b50aa8c0@mknecht>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Oct 18 10:21:05 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <mknecht@controlnet.com>
Cc: linux1394-devel@lists.sourceforge.net

On Fri, Oct 18, 2002 at 10:00:38AM -0700, Mark Knecht wrote:
> Ben,
>    Since all Async transactions are cancelled on a bus reset, under what
> conditions could we _NOT_ do cleanup of these labels?
> 
>    I think we have to...
> 
>    I would suggest that we keep track of maybe the last label used before
> the bus reset and make the first label following the reset start from one
> higher. This would help identify, at least in simple cases, if something was
> amiss and old labels were still being used.

We already have a counter, per pool, of the last tlabel allocated. Gives
us the round-robin affect of allocations. That should suffice.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



