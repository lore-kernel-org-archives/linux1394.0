From: =?ISO-8859-15?B?TWF0dGhpYXMgSORuZWw=?= <matthias@php-site.de>
Reply-To: =?ISO-8859-15?B?TWF0dGhpYXMgSORuZWw=?= <matthias@php-site.de>
Message-ID: <961109064.20031125201454@php-site.de>
Subject: Re: asynchronous read and notification
In-Reply-To: <1411.1069744313@www27.gmx.net>
References: <211731880.20031124202227@php-site.de>
 <1411.1069744313@www27.gmx.net>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Nov 25 11:15:08 2003
Content-Type: text/plain; charset=ISO-8859-15
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi Alexander,

>> Ok, but there is a new problem. In my opinion every IEEE1394 node has
>> an address space but the "ARM" functions are used for one controller.
>> How do I specify a address range for one Node? 
 
> You have to search a free area. I usually start at 0x100000000000LL and then
> call  raw1394_arm_register().  If  it  fails,  I  increase the start
> address e.g. by 4K and try again. I repeat this until it succeeds.

Thank you. I've found the address.
Your method is convenient, but the step should be a quatlet ;)
 
> int mode=RAW1394_ARM_WRITE|RAW1394_ARM_READ; 
> raw1394_arm_register(handle, 0x100000000000LL, 1024, 0, 17, mode, mode,
> 0); 
> Then you should have an area mapped for reading and writing by other hosts.

Yes, I got it.

>> raw1394_arm_register(handle, 0x10000000 /*example IEEE1394 address*/,
>> 0x000000FF /* example buffer length */, mybuffer, ...)

Do you know how raw1394_arm_register behaves if I reregister a new
buffer to the same address space? I assume it should unlink the old
one from the driver and the new one is now used for this space -->
buffer switching.

>> So,   I   tried   this  but  nothing  happens.  Actually,  I  used  an
>> arm_tag_handler to visualize all arm accesses. 
 
> Should  actually work. I guess you also didn't forget to wait fo the
> file descriptor and to call raw1394_iterate_loop.

Yes, I did. Am I right to call raw1394_iterate_loop in a posix thread?
Normally, this should work (I'll try it tomorrow)


Once again, I have to thank you for your help.
The more I work with this subsystem, the more I like it :)

cheers
Matthias




