From: Ben Collins <bcollins@debian.org>
Subject: Re: A couple libraw1394 enhancements
Message-ID: <20030715175313.GS20685@phunnypharm.org>
References: <20030715011836.GA11202@ca-server1.us.oracle.com>
Mime-Version: 1.0
In-Reply-To: <20030715011836.GA11202@ca-server1.us.oracle.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jul 15 10:55:07 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Manish Singh <manish.singh@oracle.com>
Cc: linux1394-devel@lists.sourceforge.net

On Mon, Jul 14, 2003 at 06:18:36PM -0700, Manish Singh wrote:
> While finishing up the first cut of my SBP2 target device application, I've
> run into a couple things with regards to libraw1394.
> 
> 1) A bunch of false positives show up when using valgrind about accessing
>    uninitialized memory since kernel copies to userspace aren't trapped
>    by valgrind. I've put a couple memsets and initialized return values in,
>    which solves this for my purposes. I propose putting this initialization
>    stuff in behind an #ifdef MEMORY_DEBUGGER or the like for those who
>    want this.
> 
> 2) An SBP2 target requires knowledge of the GUIDs of the nodes accessing it.
>    Of course I can read the ROM info right now, but it seems sort of silly
>    to queue up those reads when the kernel node manager has this info already.
>    Would there be any problem with a function that can grab the guid out of
>    the local node map? Admittedly, I haven't thought out what races there
>    might be, so this might not be such a good idea.
> 
> Comments appreciated. I'm happy to provide a patch implementing these if
> nobody has any objections.

I'm of the opinion that we would work with whatever you find is the best
way to implement this. I think raw1394 is going to evolve so that it can
be used to do more things like you are, so getting the stuff in there
and then letting the dust settle, seems to be how it's all going to
work.

So hack it in, and post the patches. Sounds like you are heading in the
right direction.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



