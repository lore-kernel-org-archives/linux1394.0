Message-ID: <45000337.1040602@s5r6.in-berlin.de>
Date: Thu, 07 Sep 2006 13:32:07 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [Bug 6290] Re: use /dev/video1394, not /dev/raw1394
References: <200609050052.k850qXOx020656@auster.physics.adelaide.edu.au>
In-Reply-To: <200609050052.k850qXOx020656@auster.physics.adelaide.edu.au>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jonathan Woithe <jwoithe@localhost>
Cc: linux1394-devel@lists.sourceforge.net, dan@dennedy.org

Jonathan Woithe wrote:
> It has been written:
>> > Here is what the pro audio community is doing to accomodate it:
>> > http://realtime-lsm.cvs.sourceforge.net/realtime-lsm/realtime-lsm/
>> 
>> ...what we would like to have for raw1394 would be a
>> CAP_HARMLESS_1394_OPS and an interface like realtime-lsm which grants this
>> capability to selected non-root users or groups...?
> 
> While realtime-lsm still has some strong supporters within the audio
> community, the kernel guys have instead settled on the "realtime resource
> limits" approach, added in 2.6.12.  These resource limits operate in
> the same way as all the others (eg: coredumpsize) and can be set to allow
> a userspace application to request elevated scheduling priorities and
> policies.
[...]

Thanks for the pointers.

BTW, Linux Capabilities seem not entirely dead yet.
http://lkml.org/lkml/2006/9/5/246 - extended capabilities
http://lkml.org/lkml/2006/9/6/229 - filesystem support

[...]
> What makes it difficult is that the issues *are* more or less ieee1394
> specific.
> 
> Having said that I think the IDE kernel subsystem had/has similar issues in
> that they want to restrict the use of certain dangerous commands; the
> problem is that some of the dangerous commands are mandatory in some
> slightly useful contexts - like burning CDs and DVDs for example, as they
> discovered when they tried blocking them in (from memory) 2.6.8.
[...]

It's actually SCSI. http://lwn.net/Articles/193516/
Linus says, ..."only root can ever be allowed to generate commands that
the kernel has no clue what they are doing. NO WAY can we allow a user
to generate postentially hardware-changing special commands just because
he can access the CD-ROM".
http://marc.theaimsgroup.com/?t=115414888800001&r=2

IOW, SCSI command filtering is about whitelisting known good commands
rather than blacklisting known dangerous commands. Translating this to
IEEE 1394 transactions would require to dynamically grant certain access
based on present unit directories. But even this may not be watertight
for some devices.
-- 
Stefan Richter
-=====-=-==- =--= --===
http://arcgraph.de/sr/



