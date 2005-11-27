Message-ID: <4389BACE.6010308@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Hotplug, 1394, and security
References: <20051125213209.GZ20781@conscoop.ottawa.on.ca> <438786FD.2000106@ai.sri.com> <20051125225217.GA20781@conscoop.ottawa.on.ca> <43880616.2080208@ai.sri.com> <438809CE.4070308@s5r6.in-berlin.de> <20051127050314.GC20781@conscoop.ottawa.on.ca> <438947F8.3030204@ai.sri.com>
In-Reply-To: <438947F8.3030204@ai.sri.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Nov 27 05:58:01 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kurt Konolige <konolige@AI.SRI.COM>
Cc: Jody McIntyre <scjody@modernduck.com>, Freebob-devel <freebob-devel@lists.sourceforge.net>, linux-hotplug-devel@lists.sourceforge.net, 1394 devel <linux1394-devel@lists.sourceforge.net>

Kurt Konolige wrote:
> The 1394 Trade Association puts out something called the "IIDC 
> 1394-based Camera Specification", which most folks just call the DCAM 
> spec.  You control the camera by reading and writing into its 1394 
> address space, which is structured according to this spec.  I think IEC 
> 61883 defines a wrapper structure of iso packets that hold video; 
> devices with uncompressed video typically don't use it.
> 
> At any rate, user space control over the camera hinges on writing to 
> /dev/raw1394, to set camera parameters.  I frequently have to change the 
>  default /dev/raw1394 access controls on new Linux systems, to enable 
> DCAM controls.  It would be a pain if this were restricted to root access.

If I understand Jody's proposal correctly, libraw could transparently 
try to send those requests through the extra 
/dev/bus/ieee1394/${bus}/${nodeID} devices if available. An udev helper 
should become aware of IIDC compliant units and adjust node permissions 
according to local policy, on the fly.
-- 
Stefan Richter
-=====-=-=-= =-== ==-==
http://arcgraph.de/sr/



