From: Ben Collins <bcollins@debian.org>
Subject: Re: Hotplugging in a 2.6 kernel module
Message-ID: <20040602025626.GH11678@phunnypharm.org>
References: <DB3BD9C8-B376-11D8-8085-000A95B342EC@monitzer.com>
Mime-Version: 1.0
In-Reply-To: <DB3BD9C8-B376-11D8-8085-000A95B342EC@monitzer.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jun  1 20:37:07 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andreas Monitzer <1394@monitzer.com>
Cc: linux1394-devel@lists.sourceforge.net

On Tue, Jun 01, 2004 at 04:53:27AM +0200, Andreas Monitzer wrote:
> Hi,
> 
> I'm developing a kernel module for an ieee1394 device on Linux 2.6.6 
> (on Debian testing).
> The module itself is working fine, I can detect bus resets, read all 
> devices on the bus, etc.
> 
> However, I can't get hotplugging to work. I've set the 
> ieee1394_device_id structure to the correct values (matching on vendor 
> id and model id), then I'm trying to get that probe-callback from the 
> hpsb_protocol_driver->driver structure, but that never happens (I only 
> get bus resets when unplugging/re-plugging the device). Is there 
> anything obvious I'm missing? I've scanned through all available 
> drivers multiple times, but I can't find anything I might have missed.
> I'm calling both hpsb_register_highlevel and hpsb_register_protocol on 
> init, add_host and remove_host are working fine, too.
> 
> I'd be very grateful if someone could give me some pointers.

So is there a device that matches that vendor/model? Have you cat the
vendor and model nodes in the sysfs directory for that device, and also
checked the /lib/modules/<ver>/modules.ieee1394map file to make sure it
lists your mapping? Maybe you need to run depmod -a.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



