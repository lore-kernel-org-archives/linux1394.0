From: Ben Collins <bcollins@debian.org>
Subject: Re: updated patch for linux-2.4.22/drivers/ieee1394/ dir
Message-ID: <20031113023211.GY7904@phunnypharm.org>
References: <20031112230331.49499168.subscript@free.fr> <20031113014511.10437486.subscript@free.fr>
Mime-Version: 1.0
In-Reply-To: <20031113014511.10437486.subscript@free.fr>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Nov 12 19:06:07 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: wwp <subscript@free.fr>
Cc: linux1394-devel@lists.sourceforge.net

On Thu, Nov 13, 2003 at 01:45:11AM +0100, wwp wrote:
> Hi dumb myself,
> 
> 
> On Wed, 12 Nov 2003 23:03:31 +0100 wwp <subscript@free.fr> wrote:
> 
> > I got an error trying to patch linux 2.4.22 + top-recent ieee1394 (cvs snapshot 
> > downloaded today) with the whole swsuspend 2.0-rc2 patchset.
> > 
> > Please found attached a patch that does the work for the drivers/ieee1394
> > directory.
> > Caution: the patched kernel sources compiled OK for me, and I'm running
> > the kernel w/ no problem. Anyway please consider having a look at the patch
> > (very short), since I did not play w/ swsuspend yet.
> 
> Ooops, wrong mailing list :-\.
> 
> Sorry for the inconvenience, even if ieee1394 users who also use swsuspend
> could find this helpful anyway.


No problem :)


BTW, I wonder about this part of the patch. Maybe SWSUSP_ACTIVITY_END
should be after the up() call, else it may try to sleep this thread
without releasing the semaphore and another nodemgr thread would be
pending on it, and not be able to suspend? Not sure how the logic goes
with swsusp, but it's probably safer to move it anyway.

@@ -1336,9 +1343,11 @@

                reset_cycles = 0;

+               SWSUSP_ACTIVITY_START(PF_SYNCTHREAD);
                nodemgr_node_probe(hi, generation);
                nodemgr_do_irm_duties(host);

+               SWSUSP_ACTIVITY_END;
                up(&nodemgr_serialize);
        }


-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



