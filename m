Message-ID: <43C950B3.4020507@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: PL3507 and 2.6.14
References: <Pine.LNX.4.64.0601141051020.8874@ren>
In-Reply-To: <Pine.LNX.4.64.0601141051020.8874@ren>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jan 14 11:30:02 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jeff Hansen <x@jeffhansen.com>
Cc: linux1394-devel@lists.sourceforge.net

Jeff Hansen wrote:
> On Sat, 14 Jan 2006, Stefan Richter wrote:
>> Does Gentoo's kernel contain low latency related patches
...
> As far as I know Gentoo doesn't have any patches that relate to pre-emption
> directly, they're mostly just a lot of oops-fixes.  You can find out more
> about the Gentoo patches at:
> 
> http://dev.gentoo.org/~dsd/genpatches/
> 
>  From what I hear, Gentoo is a lot closer to Linus' kernel than most other
> distros.

Thanks. A very informative site.

...
>> In case there are no messages from sbp2 among them, perhaps
...
>> one of the following patches helps:
...
> I actually have been using linux1394 from subversion, so (I think) I 
> already have those patches in my modules.

The Subversion repo is no longer being updated. Several patches which 
are found in Linux 2.6.14...2.6.16 are not present in this repo. OTOH a 
last few revisions from the repo went into Linus' tree just recently 
when 2.6.16 was opened.

IOW, the sources at svn.linux1394.org are partially newer, partially 
older than those in Linux 2.6.14.

The 1394 kernel drivers are now maintained via Jody's git tree at 
http://www.kernel.org/git/ --- which has a few disadvantages to a 
Subversion repo but makes it a bit easier for Andrew and Linus to pull 
updates.

Since I haven't learned yet how to handle git I am keeping some kind of 
patch tracker at http://me.in-berlin.de/~s5r6/linux1394/. I am soon 
going to publish combo patches there which can be used to update 
released kernels with latest 1394 subsystem code. Through the last 
several months, "latest" 1394 code fortunately almost always meant 
"least buggy" 1394 code.

> I actually went back to the pre-emptive kernel (Gentoo's), and used a
> different physical port on my firewire card, and it appears to be working
> fine.  The only problem is that the device does not get recognized if I 
> turn it on while it's plugged in, i.e. I have to turn on the device,
> *then* plug it in, and it works fine.

You should revert the 1394 sources to what originally came with Gentoo's 
2.6.14-x. If this does not fix the recognition problem, and I bet it 
won't, try what I mentioned: the module load parameter (which is 
actually an awkward workaround) or the patches (of which the broadcast 
patch is one of the steps to make the workaround obsolete).

> So, it may have just been a crummy port after all.
> Do you want me to try the stock kernel still?

I suppose there would be no difference to Gentoo's kernel.
-- 
Stefan Richter
-=====-=-==- ---= -===-
http://arcgraph.de/sr/



