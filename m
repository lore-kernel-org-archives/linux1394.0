From: Ben Collins <bcollins@debian.org>
Subject: Re: Raw1394 big ARM blocks, ioctl and mmap access to it
Message-ID: <20030403130951.GJ28258@phunnypharm.org>
References: <20030403183339.39445571.unrau@papillon.ru>
Mime-Version: 1.0
In-Reply-To: <20030403183339.39445571.unrau@papillon.ru>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr  3 05:13:59 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Unrau Alexander <unrau@papillon.ru>
Cc: linux1394-devel@lists.sourceforge.net

On Thu, Apr 03, 2003 at 06:33:39PM +0600, Unrau Alexander wrote:
> 
> 
> Im write some features for raw1394/libraw1394:

I want to make sure that in your patch you are not using virt_to_bus or
bus_to_virt anywhere. If you are, your patch will be rejected outright.
Also make sure any ioctl's you add are put in ieee1394-ioctl.h and
follow the normal ioctl allocations.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



