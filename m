From: Ben Collins <bcollins@debian.org>
Subject: Re: getting info about connected devices
Message-ID: <20030610122606.GH3282@phunnypharm.org>
References: <20030610093453.GA15987@suse.de>
Mime-Version: 1.0
In-Reply-To: <20030610093453.GA15987@suse.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jun 10 06:24:10 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Olaf Hering <olh@suse.de>
Cc: linux1394-devel@lists.sourceforge.net

On Tue, Jun 10, 2003 at 11:34:53AM +0200, Olaf Hering wrote:
> Hi,
> 
> the USB system provides nodes like /proc/bus/usb/x/y
> ieee1394 has no such tree to tell the userland about connected devices.
> How is the userland supposed to get a list of available devices?
> Is the /proc/bus/ieee1394/devices format stable, or can it change any time?
> Can one rely on the current content format?
> I see no docu about it in the Documentation/ directory.

The layout of /proc/bus/ieee1394/devices has not changed in a long time,
and it wont change anymore (maybe add an extra field, but that's about
it).

The real stable stuff is in 2.5's /sys/bus/ieee1394/


Ben

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



