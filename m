Message-ID: <45EF47C8.3070006@s5r6.in-berlin.de>
Date: Thu, 08 Mar 2007 00:16:24 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: raw1394 on juju
References: <m3vehc6b2b.fsf@dinky.bitplanet.net>
In-Reply-To: <m3vehc6b2b.fsf@dinky.bitplanet.net>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Kristian Høgsberg wrote:
> I'm attaching a patch of the first, basically functional version of
> the raw1394 API implemented on the new stack.

Great.

> It's a patch against libraw1394 SVN head as of today and depends on
> the kernel patch series I sent out earlier today.

Your patches are in my patchkits for 2.6.18.y...2.6.21-rc3 at
http://me.in-berlin.de/~s5r6/linux1394/updates/ and will appear at
kernel.org's linux1394-2.6.git/-mm soon.

(I don't know how much longer I will be updating the 2.6.1[89].y
backports. This backporting is trivial but boring.)

> The address range mapping hasn't been tested, so that probably doesn't
> work, and the rawiso API is still work in progress.

The "Endpoint" SBP-2 target could be used to test address range mapping.
But needless to say, Endpoint also needs the ROM manipulation functionality.

[...]
> There's a couple of things I don't intend to support:
> 
>  - the set config rom function; this is crazy, we can't let user
>    space stomp all over the config rom.  What I want to do instead is
>    to let user space provide a descriptor block that the stack adds to
>    the config rom.  That is, just expose fw_core_add_descriptor.

This API is certainly less than satisfying. Although it works if the
userspace client plays fair and is correct.

The raw1394 driver has another ABI by way of RAW1394_REQ_MODIFY_ROM
which gives the kernel more control. But AFAICS this isn't yet used by
libraw1394. Since that ABI wasn't exposed yet, it isn't set in stone for
you.

[...]
>> Depending on the application/ protocol, software talks to
>> 1.) a bus,
>> 2.) a channel on a bus,
>> 3.) a node, identified by its node node ID (= phy ID + bus ID),
>> 3'.) the BM or IRM, identified by the BM_ID or IRM_ID of a bus,
>> 4.) a node, identified by its EUI-64 (independent of a bus),
>> 5.) a unit on a node,
>> 6.) or installs ROM entries and address range mappings on the local node.
>>
>> Except as far as provided by libraries, there is currently no
>> abstraction for 3', 4, and 5, therefore software has to resolve them to 3.
>>
>> If I understood you correctly, you intend to
[...]
>>  - talk to 3 and 1 per the device file of a local node.
> 
> I don't think we need 3 once we have 4, and I'm hoping that I wont
> have to implement it for now (see below).

What if people want to work with devices which do not have a config ROM
in General ROM format?

> Are you thinking of broadcast transactions for 1?

Hmm, it's so long ago. Broadcast transactions are more like talking to a
virtual node with PHY ID 63. Some types of physical packets are
broadcast though. Issuing a bus reset is also dealing with the bus,
although it requires assistance by the local PHY.

[...]
>>  - How to talk to 3'?
> 
> The three things user space wants from IRM and BM are: channel
> allocation, bandwidth allocation (IRM) and topology map (BM).  The
> speed map is deprecated.  If we add support for channel and bandwidth
> allocation to the kernel (as we've discussed earlier) is there
> anything else you need from the IRM?

Not that I know of. But more on that below.

> As for the topology map, you can
> still read this from the BM using the emulation layer, and if your
> application is using the native juju interface, you don't need the
> topology map to begin with.  And if you do, it's available on the
> local node, which is more reliable than the BM anyway.  Would that
> work?

Existing software reads it from the local node anyway because the map is
there but a bus manager most often isn't.

[...]
>>  - Is there a security concept? (Distributors want one.)
> 
> There is indeed, more so than what the old stack provides.  When
> access to each device is split out to individual device files, we can
> control access on a per-device basis.  udev or hal can assign
> permissions to devices according to the policy distributors decide to
> implement.  Access to storage devices can be locked down completely,
> while cameras automatically are chown'ed to the session user.  The way
> this works with the libraw1394 emulation is that storage devices just
> appear as dead nodes and IO to them fails with no ack.

Is this to be done based on the modalias?

>>  - Isn't it strange to talk to some_node (by node ID) through
>>    the device file of the local_node?
> 
> Yes, and I don't think we need to provide that.  If we don't need to
> access the IRM and the BM, as discussed above, what are the cases
> where you need to access an arbitrary node ID?

As mentioned, access to custom devices without General ROM is a use
case. All other kinds of low-level hacktivism is something programmers
expect to be able to do on Linux too.

[If I understood you correctly, two other cases should work with your
libraw1394 add-on out of the box:
  - When a userspace SBP-2 target like Endpoint gets a login request
from an initiator, it knows only the initiator's node ID at first and
has to talk to that. I'm sure there are a lot of other protocols which
work similar.
  - All application programs which do isochronous resource allocation
without assistance of whatever future API + kernel helper might get
implemented want to talk to the IRM's node ID.
However, both things work because SBP-2 initiators and IRMs have a
General ROM and your libraw1394 add-on maps from node IDs to device
files. Right?]

> Because of the security implications, I'd really rather not provide
> this feature and just keep the current simple model, where all access
> to a device goes through the corresponding device file and is
> controlled by the access permissions and owner ship of that file.

Sure enough.

As far as I can see, the only problem of this approach is with devices
without General ROM.

[...]
> +int
> +raw1394_arm_unregister(raw1394handle_t handle, nodeaddr_t start)
> +{
> +	/* FIXME: Implement deallocate. */
> +
> +	return 0;
> +}

I suggest

	errno = ENOSYS;
	return -1;

unless you expect to get it implemented before wider distribution.

[...]
> +int raw1394_phy_packet_write (raw1394handle_t handle, quadlet_t data)
> +{
> +}

Ditto, and in the few other places.

I wish I had time now to start testing all this...
-- 
Stefan Richter
-=====-=-=== --== -=---
http://arcgraph.de/sr/



