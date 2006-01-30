Message-ID: <43DE75D0.3050105@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: per-device raw1394 interface?
References: <1138627419.20521.102.camel@localhost>	 <43DE5D7F.1080005@s5r6.in-berlin.de> <1138647258.20521.115.camel@localhost>
In-Reply-To: <1138647258.20521.115.camel@localhost>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jan 30 12:27:01 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux1394-devel@lists.sourceforge.net

Johannes Berg wrote:
> On Mon, 2006-01-30 at 19:39 +0100, Stefan Richter wrote:
>>Jody proposed devices on a per-bus/per-node basis, not per GUID. A 
>>per-GUID approach would be interesting too. Could it be implemented on 
>>top of the per-node approach in userspace?
> 
> Don't think so, since the kernel still has to verify GUIDs after bus
> changes, if you want to be secure against malicious users, otherwise a
> user could keep a device open and wait for a bus reset...

This seems to be a problem indeed. There are perhaps ways to solve this 
but I don't know if compatibility at the kernel<->library interface 
might suffer and how complicated that interface might become.

>>  - userspace helpers (udev helpers) need to get access to the config
>>    ROMs in order to detect subunits and set device file permissions
> 
> Not sure why this is required -- if a user is allowed to drive a full
> device then why should we still care about subunits? Or do you want to
> go even finer grained to one device file per subunit? And in any case,
> the parsing would have to be done in the kernel again so you get actual
> devices per unit.

The kernel just makes the ROM available (raw or parsed, I don't know). 
Userspace may set liberal permissions if e.g. AV/C units are detected. 
As mentioned, Jody proposed files per node, not per unit. But node 
accessibility would be governed by presence of units. It is virtually 
impossible to enforce different access permissions on a per-unit basis 
anyway because units share resources of their node, e.g. address space.

>>  - some types of FireWire access are per-channel or broadcast (instead
>>    of per-node), therefore some raw1394 devices need to be created per
>>    bus
> 
> This is beyond me. So at this point I don't think I can write this
> interface.

Most of the requirements for raw1394 come from audio/ video 
applications, so it's up to Jody or somebody else knowledgeable in that 
area to implement this...
-- 
Stefan Richter
-=====-=-==- ---= ====-
http://arcgraph.de/sr/



