From: Ben Collins <bcollins@debian.org>
Subject: Re: Resolution used to capture from a DV Camcorder
Message-ID: <20030814145134.GQ9979@phunnypharm.org>
References: <3F3B3E21.1040709@fernuni-hagen.de>
Mime-Version: 1.0
In-Reply-To: <3F3B3E21.1040709@fernuni-hagen.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Aug 14 08:09:03 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Alexander Block <Alexander.Block@fernuni-hagen.de>
Cc: linux1394-devel@lists.sourceforge.net

On Thu, Aug 14, 2003 at 09:45:37AM +0200, Alexander Block wrote:
> Hello Newsgroup,
> 
> I am using a Sony MiniDV Camcorder (DCR-PC110E) connected to my linux box 
> via Firewire. I am already able to get a snapshot using libraw1394. The 
> received image is a 720x576x3. I am wondering if this is the only 
> resolution that could be used when connected to a 1394 device. Is it 
> possible to use another (higher) resolution ? How can I set/get information 
> about the abilities of the camcorder, similar to the VIDIOCS*,VIDIOPWCS* 
> known from the video4linux ioctl ?

As far as I know, that resolution is standard DV, so that's what you'll
get.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



