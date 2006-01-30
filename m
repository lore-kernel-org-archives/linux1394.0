Message-ID: <43DE5D7F.1080005@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: per-device raw1394 interface?
References: <1138627419.20521.102.camel@localhost>
In-Reply-To: <1138627419.20521.102.camel@localhost>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jan 30 10:43:01 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux1394-devel@lists.sourceforge.net

Johannes Berg wrote:
> While writing mem1394 I realised that the raw1394 interface has a major
> drawback: once you allow users to access it, they have access to all
> devices on the bus and can do arbitrary things on the bus. This seems
> bad for the case where you have multiple devices, so I'm thinking one
> could have the kernel check these things by creating a raw1394 device
> that is bound to a specific guid and no operations are allowed that
> would affect other devices.
[...]

Jody proposed a similar approach, using multiple raw1394 device files 
with different security settings: Thread "Hotplug, 1394, and security" 
http://marc.theaimsgroup.com/?t=113295446700001

Jody proposed devices on a per-bus/per-node basis, not per GUID. A 
per-GUID approach would be interesting too. Could it be implemented on 
top of the per-node approach in userspace?

General requirements, AFAIU:
  - kernel provides mechanism, userspace controls policy
  - raw1394 is protocol agnostic (libraw1394 is protocol agnostic too at
    the moment and should probably stay that way)
  - userspace helpers (udev helpers) need to get access to the config
    ROMs in order to detect subunits and set device file permissions
  - some types of FireWire access are per-channel or broadcast (instead
    of per-node), therefore some raw1394 devices need to be created per
    bus
  - libraw1394 automatically accesses the most suitable device, providing
    binary compatibility in userspace
-- 
Stefan Richter
-=====-=-==- ---= ====-
http://arcgraph.de/sr/



