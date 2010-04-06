Message-ID: <4BBB8851.6000509@s5r6.in-berlin.de>
Date: Tue, 06 Apr 2010 21:15:29 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: cdev: check ioctl command fields
References: <4BBAD1BC.2070100@ladisch.de> <4BBADAA1.9050508@s5r6.in-berlin.de>
	<4BBAF7EE.5000804@ladisch.de>
In-Reply-To: <4BBAF7EE.5000804@ladisch.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

Clemens Ladisch wrote:
> Stefan Richter wrote:
>> There is also no problem with buffer sizes because dispatch_ioctl()
>> always allocates as large a buffer from the stack as the largest
>> possible FW_CDEV_IOC_ argument could require.
[...]
> The copy_to_user buffer size in dispatch_ioctl() is controlled by the
> user,

Uh, right, I missed that dir,type,nr,size in _IOC(dir,type,nr,size) are
independent of each other and set by the user at runtime.

The underlying fault here was to look at an ABI related patch before
9am, after having worked till 2am.  :-)

> so it might be larger than the actual buffer used by a particular
> ioctl.

Here you irritated me for a minute.

This cannot be larger than the buffer, but it can indeed be larger than
the _initialized portion_ of the buffer.

> Example exploit, using get_speed: _IOR('#', 0x11, fourty_bytes)

OK, this is an info leak.  (But no buffer overrun, only reading
allocated but uninitialized memory.)

>>>From your patch:
>>> Subject: [PATCH] firewire: cdev: check ioctl command fields

Could become "fix information leak", if I had the choice.

>>> -static int (* const ioctl_handlers[])(struct client *, union ioctl_arg *) = {
[...]
>>> +static const struct {
>>> +	int (*handler)(struct client *, union ioctl_arg *);
>>> +	unsigned int cmd;
>>> +} ioctl_list[] = {

Minor nit:  Is there a simple way to do it without the extra 21x4...21x8
bytes text?

Major nit:

>>> @@ -1355,8 +1358,8 @@ static int dispatch_ioctl(struct client 
>>>  	if (fw_device_is_shutdown(client->device))
>>>  		return -ENODEV;
>>>  
>>> -	if (_IOC_TYPE(cmd) != '#' ||
>>> -	    _IOC_NR(cmd) >= ARRAY_SIZE(ioctl_handlers))
>>> +	if (_IOC_NR(cmd) >= ARRAY_SIZE(ioctl_list) ||
>>> +	    ioctl_list[_IOC_NR(cmd)].cmd != cmd)
>>>  		return -EINVAL;
>>>  
>>>  	if (_IOC_DIR(cmd) & _IOC_WRITE) {

This is too strict in case of 32bit userland on 64bit kernel. Userland's
32bit compiler may have a different idea of a sizeof(xyz) than the 64bit
compiler that produced the kernel.  For example, sizeof(struct struct
fw_cdev_get_info) is 36 on i586 and 40 on amd64.
-- 
Stefan Richter
-=====-==-=- -=-- --==-
http://arcgraph.de/sr/



