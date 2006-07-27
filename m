Message-ID: <44C90FB6.2060806@s5r6.in-berlin.de>
Date: Thu, 27 Jul 2006 21:10:46 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: SBP2 and login control
References: <Pine.LNX.4.64.0607251833270.1168@ultros>
	<1153960512.5811.329.camel@grayson>
In-Reply-To: <1153960512.5811.329.camel@grayson>
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Lloyd <dmlloyd@flurg.com>
Cc: Ben Collins <bcollins@debian.org>, Ben Collins <bcollins@ubuntu.com>, linux1394-devel@lists.sourceforge.net

Ben Collins wrote:
> On Tue, 2006-07-25 at 18:47 -0500, David Lloyd wrote:
> 
>>It would be really, really nice if sbp2 could work in the following way:
> 
> 
> You can probably already do this with some udev magic. Using the sysfs
> attributes that we already export, you can detach the driver, keep the
> GUID, and use it later to "reattach" the driver and thus mount the
> device.
> 
> Doing anything else special in the driver is probably a bad idea
> (especially since this can all be done from userspace).
> 
> 
>>1) sbp2 module is loaded at bootup
>>
>>2) I plug in my iPod
>>
>>3) sbp2 detects that an sbp2-capable thingy was plugged in, and generates
>>    some hotplug+udev magic to create a device node specifically to control
>>    the sbp2 login/logout process, and any other dank details of the sbp2
>>    protocol, say /dev/sbp2/1 or /dev/sbp2d1 or something
>>
>>4) I use that hotplug+udev magic to, say, pop up a window telling me that
>>    my iPod was plugged in or something
>>
>>5) When I'm ready (and no sooner), I run some command like "sbp2login
>>    /dev/sbp2/1" or something, which executes the login and thereby causes
>>    hotplug+udev to create the disk device nodes just like it works today
>>
>>6) I sync up all my stuff, and then logout either using an sbp2logout
>>    command on the sbp2 node, or eject on the disk node, don't really care
>>
>>Default behavior could be just as it is today, if there were a module 
>>option like sbp2_auto_login=1 or something.
>>
>>Brilliant?  Or ignorant?  Please CC me on replies.  Thanks.

David,

Ben is right; most if not all of what you want is already in place. 
That's because he implemented this some time ago. :-)

The driver which discovers SBP-2 capability (as well as capability of 
other functions like AV/C or IP over 1394) in device nodes is actually 
the ieee1394 base driver. If you load ieee1394 with the parameter 
ignore_drivers=1, it will _not_ attach the respective drivers to nodes 
when they are plugged in. Only the usual node entries and unit directory 
entries beneath /sys/bus/ieee1394/devices will be created. (Node entries 
are those with a 16 digits wide GUID, unit directories are those with 
the GUID and hyphen and unit number.)

Use this command to prepare a unit directory entry for driver attachment:
# echo 0 > /sys/bus/ieee1394/devices/0001042033000e16-0/ignore_driver

Load all high-level protocol drivers you think you might need:
# modprobe sbp2

Then tell ieee1394 to run through an extra driver scan:
# echo 1 > /sys/bus/ieee1394/rescan

Then sbp2 will be attached to 0001042033000e16-0 (if this was an SBP-2 
unit directory), log in, and make the SCSI device available.

After that, you can either use the eject command (works for iPods) or 
detach sbp2 from the unit via sysfs (works for all SBP-2 devices):
# echo 1 > /sys/bus/ieee1394/devices/0001042033000e16-0/ignore_driver

This will cause sbp2 to finish ongoing SCSI transfers (if any) and log 
out immediately.

(The "modprobe sbp2" can also be done before the first echo or after the 
second echo.)
-- 
Stefan Richter
-=====-=-==- -=== ==-==
http://arcgraph.de/sr/



