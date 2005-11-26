Message-ID: <438947F8.3030204@ai.sri.com>
From: Kurt Konolige <konolige@AI.SRI.COM>
MIME-Version: 1.0
Subject: Re: Hotplug, 1394, and security
References: <20051125213209.GZ20781@conscoop.ottawa.on.ca> <438786FD.2000106@ai.sri.com> <20051125225217.GA20781@conscoop.ottawa.on.ca> <43880616.2080208@ai.sri.com> <438809CE.4070308@s5r6.in-berlin.de> <20051127050314.GC20781@conscoop.ottawa.on.ca>
In-Reply-To: <20051127050314.GC20781@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Nov 26 21:46:00 2005
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, Freebob-devel <freebob-devel@lists.sourceforge.net>, linux-hotplug-devel@lists.sourceforge.net, 1394 devel <linux1394-devel@lists.sourceforge.net>

The 1394 Trade Association puts out something called the "IIDC 
1394-based Camera Specification", which most folks just call the DCAM 
spec.  You control the camera by reading and writing into its 1394 
address space, which is structured according to this spec.  I think IEC 
61883 defines a wrapper structure of iso packets that hold video; 
devices with uncompressed video typically don't use it.

At any rate, user space control over the camera hinges on writing to 
/dev/raw1394, to set camera parameters.  I frequently have to change the 
  default /dev/raw1394 access controls on new Linux systems, to enable 
DCAM controls.  It would be a pain if this were restricted to root access.

Cheers --Kurt

Jody McIntyre wrote:
> On Sat, Nov 26, 2005 at 08:07:58AM +0100, Stefan Richter wrote:
> 
>>Kurt Konolige wrote:
>>
>>>Will libraw1394 access be 
>>>restricted to root, as a default policy?  There are user programs that 
>>>need access to libraw read/write, at least for DCAM-compliant devices.
>>
>>In my opinion, the kernel should not enforce one or the other policy. As 
>>long as a policy (e.g. security policy) can be controlled in userspace, 
>>control it in userspace.
> 
> 
> I agree.  It's really up to your udev configuration.  You could even
> continue to give your video users full /dev/raw1394 access (but you
> wouldn't have to.)
> 
> What do you mean by "DCAM-compliant"?  IEC 61883?
> 
> Cheers,
> Jody
> 
> 
>>-- 
>>Stefan Richter
>>-=====-=-=-= =-== ==-=-
>>http://arcgraph.de/sr/
> 
> 



