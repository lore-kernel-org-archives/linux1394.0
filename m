Subject: Re: New sysfs features for ieee1394
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <20040219155737.GM456@phunnypharm.org>
References: <20040219155737.GM456@phunnypharm.org>
Message-Id: <1077209385.6384.57.camel@stevek.sncorp.intranet.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 19 08:56:05 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Thu, 2004-02-19 at 07:57, Ben Collins wrote:
> I've added two long needed features under the sysfs stuff for ieee1394.
> All unit-directories now have an "ignore_driver" attribute.
> 
> If you write a "1" to this file, the unit-directory will not bind to any
> drivers. If it is attached to one, it will be unbound immediately. This
> is _sticky_, even across bus resets and unplug/plug (thanks to our new
> node info retention).
> 
> You must write a "0" to this file to disable this, or of course you can
> unload the ieee1394 modules and reload them. This is useful to keep the
> sbp2 driver from trying to use devices on a multi-host bus, or similar.

Would it be possible to default this to 1 for certain types of unit
directories?  Maybe have an "ignore_driver_default" attribute for
classes of unit directories.  This would be handy for sbp2 for the
situation where a device is attached that ieee1394 hasn't seen yet and
the user doesn't want his/her systems fighting each other to login as
soon as it is attached.

I can see some people wanting their systems to automatically login to
sbp2 devices when they are attached and I can see other people wanting
the exact opposite.

For the sbp2 case, would it be possible to make the sbp2 driver have
more of a login on demand type operation?  What I'm thinking is that
sbp2 briefly logs in to get the device characteristics for the SCSI
layer, then logs back out.  When the SCSI layer sends a command to the
device, sbp2 logs back in, performs the command, and logs back out. 
When a partition is mounted or associated device node it opened, sbp2
logs in and stays logged in until, the partition is unmounted or the
device node is closed.  I had started looking into something like this
very briefly and noticed that the SCSI code has a command (primarily for
removable media drives I think) that could be used to determine when
sbp2 should log in and stay logged in.

-- 
Steve Kinneberg
ACM Systems
(916) 463-7987
kinnebergsteve at acmsystems dot com





