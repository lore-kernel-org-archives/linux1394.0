From: wwp <subscript@free.fr>
Subject: Re: updated patch for linux-2.4.22/drivers/ieee1394/ dir
Message-Id: <20031113104911.1c1efd5e.subscript@free.fr>
In-Reply-To: <20031113023211.GY7904@phunnypharm.org>
References: <20031112230331.49499168.subscript@free.fr>
	<20031113014511.10437486.subscript@free.fr>
	<20031113023211.GY7904@phunnypharm.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Nov 13 01:50:07 2003
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi Ben Collins,


On Wed, 12 Nov 2003 21:32:12 -0500 Ben Collins <bcollins@debian.org> wrote:

> On Thu, Nov 13, 2003 at 01:45:11AM +0100, wwp wrote:
> > Hi dumb myself,
> > 
> > 
> > On Wed, 12 Nov 2003 23:03:31 +0100 wwp <subscript@free.fr> wrote:
> > 
> > > I got an error trying to patch linux 2.4.22 + top-recent ieee1394 (cvs snapshot 
> > > downloaded today) with the whole swsuspend 2.0-rc2 patchset.
> > > 
> > > Please found attached a patch that does the work for the drivers/ieee1394
> > > directory.
> > > Caution: the patched kernel sources compiled OK for me, and I'm running
> > > the kernel w/ no problem. Anyway please consider having a look at the patch
> > > (very short), since I did not play w/ swsuspend yet.
> > 
> > Ooops, wrong mailing list :-\.
> > 
> > Sorry for the inconvenience, even if ieee1394 users who also use swsuspend
> > could find this helpful anyway.
> 
> No problem :)
> 
> BTW, I wonder about this part of the patch. Maybe SWSUSP_ACTIVITY_END
> should be after the up() call, else it may try to sleep this thread
> without releasing the semaphore and another nodemgr thread would be
> pending on it, and not be able to suspend? Not sure how the logic goes
> with swsusp, but it's probably safer to move it anyway.
> 
> @@ -1336,9 +1343,11 @@
> 
>                 reset_cycles = 0;
> 
> +               SWSUSP_ACTIVITY_START(PF_SYNCTHREAD);
>                 nodemgr_node_probe(hi, generation);
>                 nodemgr_do_irm_duties(host);
> 
> +               SWSUSP_ACTIVITY_END;
>                 up(&nodemgr_serialize);
>         }

I see what you mean. I will discuss about that point of view w/ the author
of swsuspend. It sounds pertinent or at least logical!


Thanx for your reply,
regards

-- 
wwp



