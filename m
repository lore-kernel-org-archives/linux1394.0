Date: Tue, 6 Apr 2010 23:49:15 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: cdev: check ioctl command fields
In-Reply-To: <tkrat.0047dfa7530926c0@s5r6.in-berlin.de>
Message-ID: <tkrat.630b7e060062afa9@s5r6.in-berlin.de>
References: <4BBAD1BC.2070100@ladisch.de> <4BBADAA1.9050508@s5r6.in-berlin.de>
	<4BBAF7EE.5000804@ladisch.de> <4BBB8851.6000509@s5r6.in-berlin.de>
	<tkrat.0047dfa7530926c0@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

On  6 Apr, Stefan Richter wrote:
> On  6 Apr, Stefan Richter wrote:
>> Clemens Ladisch wrote:
>>>>> @@ -1355,8 +1358,8 @@ static int dispatch_ioctl(struct client 
>>>>>  	if (fw_device_is_shutdown(client->device))
>>>>>  		return -ENODEV;
>>>>>  
>>>>> -	if (_IOC_TYPE(cmd) != '#' ||
>>>>> -	    _IOC_NR(cmd) >= ARRAY_SIZE(ioctl_handlers))
>>>>> +	if (_IOC_NR(cmd) >= ARRAY_SIZE(ioctl_list) ||
>>>>> +	    ioctl_list[_IOC_NR(cmd)].cmd != cmd)
>>>>>  		return -EINVAL;
>>>>>  
>>>>>  	if (_IOC_DIR(cmd) & _IOC_WRITE) {
>> 
>> This is too strict in case of 32bit userland on 64bit kernel. Userland's
>> 32bit compiler may have a different idea of a sizeof(xyz) than the 64bit
>> compiler that produced the kernel.  For example, sizeof(struct struct
>> fw_cdev_get_info) is 36 on i586 and 40 on amd64.
> 
> 
> How about the following?
[...]
> Instead, simply always initialize as much of the buffer to 0 as was
> requested by the client as out-argument size.  Alas this adds a bit of
> runtime overhead to each and every _IOR or _IOWR ioctl for the memset.
> The only _IOR/_IOWR in a somewhat hot path is FW_CDEV_IOC_QUEUE_ISO
> though, which now got a runtime overhead of memset(&buffer, 0, 24).


Or we add your table but relax the comparison:

	if (_IOC_NR(cmd) >= ARRAY_SIZE(ioctl_list))
		return -EINVAL;

#ifdef CONFIG_COMPAT
	/* test for same dir, type, nr */
	if (ioctl_list[_IOC_NR(cmd)].cmd ^ cmd) &
	    ~(_IOC_SIZEMASK << _IOC_SIZESHIFT))
		return -EINVAL;

	/* allow slightly smaller size */
	if (_IOC_SIZE(ioctl_list[_IOC_NR(cmd)].cmd) !=
	    ALIGN(_IOC_SIZE(cmd), 8))
		return -EINVAL;
#else
	/* test for same dir, type, nr, size */
	if (ioctl_list[_IOC_NR(cmd)].cmd != cmd)
		return -EINVAL;
#endif

Untested.
-- 
Stefan Richter
-=====-==-=- -=-- --==-
http://arcgraph.de/sr/





