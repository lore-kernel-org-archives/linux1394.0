From: Ben Collins <bcollins@debian.org>
Subject: Re: default max outstanding commands
Message-ID: <20030217150824.GE1748@phunnypharm.org>
References: <Pine.LNX.4.44.0302170149380.30641-200000@lacrosse.corp.redhat.com>
Mime-Version: 1.0
In-Reply-To: <Pine.LNX.4.44.0302170149380.30641-200000@lacrosse.corp.redhat.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Feb 17 07:10:13 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Matthew Galgoci <mgalgoci@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

On Mon, Feb 17, 2003 at 01:50:29AM -0500, Matthew Galgoci wrote:
> 
> Hi folks,
> 
> I've been lurking on this list for some time as I've got a handful of
> sbp2 block devices that I use under linux. I've got a 60GB drive, a 120GB
> drive, and a cdrw.
> 
> None of these devices are able to be used with the default 
> SBP2SCSI_MAX_OUTSTANDING_CMDS set to 8. With the default, I see the pool
> of sbp2 requests often exhauseted and as a result, I recieve bus resets,
> which are not very pleasant while burining cds or in general.

I agree totally. Patch has been applied to the 2.4.x branch. Note that
the trunk/2.5 tree doesn't require this since it has a never ending
supply (dynamically allocated on the fly).

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



