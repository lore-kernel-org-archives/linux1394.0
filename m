From: Ben Collins <bcollins@debian.org>
Subject: Re: [PATCH] specifying ohci iso dma receive modes and irq intervals
Message-ID: <20031120154852.GX11983@phunnypharm.org>
References: <19551.1069341284@www36.gmx.net>
Mime-Version: 1.0
In-Reply-To: <19551.1069341284@www36.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Nov 20 07:53:04 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Alexander Neundorf <a.neundorf-work@gmx.net>
Cc: Dan Maas <dmaas@maasdigital.com>, kinnebergsteve@acmsystems.com, linux1394-devel@lists.sourceforge.net

On Thu, Nov 20, 2003 at 04:14:44PM +0100, Alexander Neundorf wrote:
> Ok, finally I hope all your wishes are fullfilled ;-) 
> Modified patches attached. 

I've applied your patch with a lot of tweaking. Mostly just me being
anal.

I changed a lot of comments. I know that this currently only supports
OHCI, and Lynx doesn't have the means to do this stuff, but I don't want
it to appear to be OHCI specific. Someday another chipset may come
along that isn't OHCI, but supports these modes, or other modes that we
can add.

We should probably have some some way to query if the current host
supports a mode we want. Something like raw1394_iso_mode_query() or some
such. That way programs wont blindly attempt to use a mode that really
isn't working, and then expect to get the benefits.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



