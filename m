Message-ID: <45F0D392.5070105@s5r6.in-berlin.de>
Date: Fri, 09 Mar 2007 04:25:06 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: raw1394 on juju
References: <m3vehc6b2b.fsf@dinky.bitplanet.net>	<45EF47C8.3070006@s5r6.in-berlin.de>
	<59ad55d30703081238g1b619f1ds3a79344fae307bc7@mail.gmail.com>
In-Reply-To: <59ad55d30703081238g1b619f1ds3a79344fae307bc7@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>, linux1394-devel@lists.sourceforge.net

Kristian Høgsberg wrote:
> On 3/7/07, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
[local config ROM manipulation through libraw1394]
>> This API is certainly less than satisfying. Although it works if the
>> userspace client plays fair and is correct.
> 
> I was thinking about parsing the config rom before and after
> modification, and then detecting what kind of change the application
> made.  If the application is well behaved and the change can be
> implemented by adding a directory or leaf, I could hook that into the
> yet-to-be-written add-descriptor ioctl.  But it's probably too much
> work to be worth the while.

My feeling is we can afford to drop the old API and offer a new, saner
one. This compatibility breakage will probably have low end-user impact.
The only application which I know uses it is Endpoint; I don't have a
good overview about Linux' FireWire userspace landscape though. There
might be a variety of in-house projects using it. These will have to be
updated by such updates will mostly amount to throwing then superfluous
functionality out.

BTW, using this existing libraw1394 function already brings up a warning
in dmesg because raw1394 has to use a deprecated ieee1394 core function.
And as I said, raw1394 itself already has a modify_config_rom() which
lets userspace insert and remove their own directories, and
raw1394_release() deals with such directories too. Libraw1394 just
wasn't updated to expose it yet.

>> What if people want to work with devices which do not have a config ROM
>> in General ROM format?
> 
> You're referring to the minimal config rom format in 8.3.2.5.2 in
> 1394-1995?

Or devices without config ROM. Of course transaction capable nodes are
supposed to have a ROM in one of the two formats, but prototype hardware
might lack a proper ROM at some stage. (AFAIU, types of accesses other
than transactions can be directed to the local node's Juju device, right?)

...
>> All other kinds of low-level hacktivism is something programmers
>> expect to be able to do on Linux too.
> 
> Well, I think the linux1394 project has traditionally been more
> developer oriented, more of a developer platform for prototyping
> firewire devices or what not (I know I've used it as such) than an end
> user system.  The new stack is more towards the end user/just works
> end of the scale.  It's not an open ended firewire development
> playground, it's a Linux subsystem that manages the firewire resource
> and integrates with the rest of the system.

The question is, does Juju (as replacement candidate for mainline) have
to have the same degree of flexibility in this particular department
like the current stack offers? After all, it's free software which can
be modified for special requirements in labs.

It would be good to hear more opinions.

...
>> [If I understood you correctly, two other cases should work with your
>> libraw1394 add-on out of the box:
>>   - When a userspace SBP-2 target like Endpoint gets a login request
>> from an initiator, it knows only the initiator's node ID at first and
>> has to talk to that. I'm sure there are a lot of other protocols which
>> work similar.
> 
> You raise a really good point here - applications that provide a
> service on the bus, such as an SBP-2 endpoint application or an AV/C
> device doesn't have a good way of initiating transactions to the
> controlling device.  And both SBP-2 and AV/C (FCP responses) needs to
> do that.  You could scan /dev to look for the device file that matches
> the node ID, but it's not something I'd recommend for regular
> application development.  I don't have a good answer here, I'll have
> to think about it...

I don't know about FCP, but an SBP-2/3 target merely has to be able to
send requests to the node ID which is the source ID of the received
write request to the target's management_agent register, i.e. to
raw1394_arm_request_response.request.source_nodeid. (And to the node ID
of any address pointers contained in subsequently fetched ORBs.)

>> However, both things work because SBP-2 initiators and IRMs have a
>> General ROM and your libraw1394 add-on maps from node IDs to device
>> files. Right?]
> 
> Yes, that's how raw1394 applications can access the IRM and other
> nodes through the libraw1394 API emulation.

So, talking back to an SBP-2/3 initiator should work.
-- 
Stefan Richter
-=====-=-=== --== -=--=
http://arcgraph.de/sr/



