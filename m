From: "James S. White" <james@jameswhite.org>
Reply-To: james@jameswhite.org
Subject: Re: Interrupt sharing causing I/O errors when writing to Firewire
 IDE disks?
In-Reply-To: <20031021143833.GD518@phunnypharm.org>
Message-ID: <Pine.LNX.4.44.0310211437440.1978-100000@fapestniegd>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Oct 21 12:41:06 2003
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: "Michael C. B. Ashley" <mcba@phys.unsw.edu.au>, linux1394-devel@lists.sourceforge.net, linux1394-user@lists.sourceforge.net

Is this new code in the 2.6 trunk as well?
I have been seeing this for a while but I'm still on 2.6.0-test3.

--------------------------------------------------------------
James S. White                      GAPS Incorporated
james@jameswhite.org                Electrical Engineer - Etc.
http://www.jameswhite.org           Caffeine is my anti-drug.
--------------------------------------------------------------
I can picture in my mind a world without war, a world without hate.
And I can picture us attacking that world, because they'd never expect it.
                                                               -Jack Handy

On Tue, 21 Oct 2003, Ben Collins wrote:

> On Tue, Oct 21, 2003 at 02:29:36PM +1000, Michael C. B. Ashley wrote:
> > Hi folks,
> >
> > Along with many other people on these lists, I have experienced problems
> > with writing to Firewire disks. The typical symptoms are that the computer
> > slows right down, and the kernel log fills up with device I/O errors. The
> > disk then becomes inaccessible.  Reloading the ieee1394 modules can lead
> > to a kernel oops.
>
> Please test the latest code I just committed to the linux-2.4 branch as
> of last night. I am pretty sure it will fix your problem.
>
> --
> Debian     - http://www.debian.org/
> Linux 1394 - http://www.linux1394.org/
> Subversion - http://subversion.tigris.org/
> WatchGuard - http://www.watchguard.com/
>
>
> -------------------------------------------------------
> This SF.net email is sponsored by OSDN developer relations
> Here's your chance to show off your extensive product knowledge
> We want to know what you know. Tell us and you have a chance to win $100
> http://www.zoomerang.com/survey.zgi?HRPT1X3RYQNC5V4MLNSV3E54
> _______________________________________________
> mailing list Linux1394-user@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-user
>




