From: Ben Collins <bcollins@debian.org>
Subject: Re: video1394 single-buffer patch for kernel 2.6.9
Message-ID: <20050318152053.GC19709@internal>
References: <34165.63.168.60.138.1110983078.squirrel@www.dennedy.org> <OFAC4C6FC6.8F68393E-ONC1256FC7.003B55EE-C1256FC7.003BA2F3@philips.com>
Mime-Version: 1.0
In-Reply-To: <OFAC4C6FC6.8F68393E-ONC1256FC7.003B55EE-C1256FC7.003BA2F3@philips.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Mar 18 09:55:36 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: markus.tavenrath@philips.com
Cc: Dan Dennedy <dan@dennedy.org>, linux1394-devel@lists.sourceforge.net

Can you fixup the tabs in the one function you created?

On Thu, Mar 17, 2005 at 11:50:18AM +0100, markus.tavenrath@philips.com wrote:
> Hi,
> 
> As I do not have access to anything else than an http proxy at work I've 
> created a new patch against 2.6.11-mm4.
> 
> 
> 
> 
> 
> 
> Markus wrote:
> > I've ported my single-buffer patch to kernel 2.6.9. As always I've
> > testes  receiving, but not transmitting images. Could you give me some
> > feedback if  it will be integrated into further versions, and if not,
> > what is missing  to make it acceptable.
> 
> I started testing your patch, but it needs to merge against the latest
> version of ieee1394, the patch did not cleanly apply at all, and it looked
> like it would take a while to merge manually. I have been extremely busy
> lately so I deferred the task for some later time. I need a patch against
> the latest version of ieee1394 you can get. If you can not get ieee1394
> from our subversion due to ongoing DNS issues, then please use kernel
> 2.6.11 with the -mm patch. Or convince some libdc1394 developers to bring
> your patch up to this version. Otherwise, I do not think I am afraid I may
> never get around to it.+-DRD-+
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
> 



-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



