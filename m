From: Ben Collins <bcollins@debian.org>
Subject: Re: [PATCH] last missing part of iso_recv_flush() function
Message-ID: <20031007132624.GA689@phunnypharm.org>
References: <14285.1065084050@www38.gmx.net> <2010.1065506350@www64.gmx.net>
Mime-Version: 1.0
In-Reply-To: <2010.1065506350@www64.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Oct  7 06:29:10 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Alexander Neundorf <a.neundorf-work@gmx.net>
Cc: linux1394-devel@lists.sourceforge.net

On Tue, Oct 07, 2003 at 07:59:10AM +0200, Alexander Neundorf wrote:
> > Hi,  
> >   
> > my raw1394_iso_recv_flush() patch already made it into svn, both 
> > libraw1394 
> > and ieee1394 modules.  
> > The only thing which is missing is the header entry in raw1394.h  
> > Patch attached, please apply.  
> >   
> > Bye  
> > Alex  
>  
> Could somebody please be so kind to apply this one-liner ? 
> raw1394_iso_recv_flush() flushes all already received iso packets, which are
> still sitting in kernel space, 
> because their number is less than the notification interval, into userspace.
> That's the only way I found to 
> receive all iso packets I'm waiting for. And as I said, the implementation
> is already committed, only this one 
> header line is missing. 

Done.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



