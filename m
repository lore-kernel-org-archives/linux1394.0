From: Ben Collins <bcollins@debian.org>
Subject: Re: sbp2 hotplugging
Message-ID: <20030504223403.GG679@phunnypharm.org>
References: <200305042118.h44LIsxF001745@hirsch.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <200305042118.h44LIsxF001745@hirsch.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun May  4 16:00:08 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Sun, May 04, 2003 at 11:19:29PM +0200, Stefan Richter wrote:
> When hotplug executes 'modprobe sbp2' (which in turn has to
> modprobe scsi_mod here first), several hotplug add events in fast
> sequence may produce the following insmod error.
> 
> While this seems to be merely a cosmetic problem, doesn't it
> perhaps indicate a deeper problem with the module initialization
> of sbp2 or of scsi_mod?

Sounds like a race condition for module load. Time between a module
being loaded and it's symbols being considered in ksyms?

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



