Message-ID: <4C321A68.2050804@s5r6.in-berlin.de>
Date: Mon, 05 Jul 2010 19:46:16 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Alternatives to fw_update_config_rom in libraw1394
References: <201007042145.32888.freddie@witherden.org>
	<4C310D72.2070401@s5r6.in-berlin.de>
	<201007050054.00376.freddie@witherden.org>
	<4C31732F.10306@s5r6.in-berlin.de>
	<62F57219-5283-4325-9996-8C9597E97189@witherden.org>
	<4C321A0C.3000808@s5r6.in-berlin.de>
In-Reply-To: <4C321A0C.3000808@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Freddie Witherden <freddie@witherden.org>
Cc: linux1394-devel@lists.sourceforge.net, linux1394-user@lists.sourceforge.net

Stefan Richter wrote:
> (Cc linux1394-devel)

Oops, I didn't.  But now.

> Freddie Witherden wrote at linux1394-user:
>> On 5 Jul 2010, at 06:52, Stefan Richter wrote:
>>> Freddie Witherden wrote:
>>>> Currently I wish to fix the various tools which currently 
>>>> rely on the custom CSR stuff (but otherwise use libraw1394)
> [...]
>>> Oh, you already have libraw1394 based code.  Then it makes sense to
>>> extend libraw1394.
>> Do you have any suggestions about how I should go about extending
>> libraw1394? Are there any design guidelines etc? I am more than
>> happy to write functions to take care of adding/removing descriptors
>> assuming that an API can be agreed upon. (Currently I have been
>> testing using a second program which opens /dev/fw* directly,
>> performs the required ioctl and then blocks as raw1394 does not
>> allow for direct access to the ioctl_fd member.)
> 
> This should be discussed on linux1394-devel.
> 
> A luxurious solution would have both a firewire-core backend
> implementation and a raw1394 backend implementation, the latter using
> the RAW1394_REQ_MODIFY_ROM write() operation.  *However*, the latter
> interface was never tested (it is used kernel-internally for eth1394's
> IPv4 unit directory, but was never used through raw1394) hence I don't
> know whether it works at all.  I for one don't even know how it is
> supposed to work, i.e. what it can precisely do and how.
> 
> So, a simpler solution would just add a firewire-core backend
> implementation and would have the raw1394 backend simply return -1 with
> errno = ENOSYS.  Such an API should IMO closely match the
> FW_CDEV_IOC_ADD_DESCRIPTOR's ABI.  Like thus:
> 
> /**
>  * raw1394_add_descriptor - adds a descriptor or directory to the host's
> config ROM
>  * @handle: libraw1394 handle
>  * @immediate: optional immediate key to insert before descriptor pointer
>  * @key: type and key_ID of descriptor pointer
>  * @size: size of descriptor block data, in bytes
>  * @data: contents of the descriptor or directory
>  *
>  * Adds descriptor or directory to the local node's configuration ROM
>  * and inserts a pointer to the descriptor or directory into the config
>  * ROM's root directory.  Also inserts an immediate key right before
>  * that pointer into the root directory if @immediate is non-zero.
>  *
>  * The entry type in (2 << 30 for a leaf, 3 << 30 for a directory) and
>  * key_ID (id << 24) in @key need to be left-shifted as shown; the lower
>  * three bytes of @key are ignored.
>  *
>  * Implemented in the firewire-core kernel driver, fails with -1 (errno
>  * = ENOSYS) if running on the raw1394 kernel driver.
>  *
>  * On a system with more than one port, affects the config ROM on all
>  * ports, not just the one to which the @handle is bound to.  All the
>  * added data will be removed again when @handle is destroyed.  The
>  * kernel takes care to notify other nodes of addition and removal of
>  * the config ROM data by means of a bus reset.  The kernel also
>  * calculates a CRC in the directory or descriptor header if necessary,
>  * hence the caller can leave a CRC field in @data[0] unset.
>  */
> int raw1394_add_descriptor(raw1394handle_t handle, quadlet_t immediate,
> 		byte_t key, size_t size, const quadlet_t *data);
> 
> Note that I suggest size to be in bytes, not in quadlets, so as to match
> the size arguments of other libraw1394 functions.
> 
> Furthermore I suggest to offer only a raw1394_add_descriptor but not a
> raw1394_remove_descriptor, to keep the implementation simple.  This
> spares us from having to keep book of raw1394_add_descriptor calls and
> to match them with subsequent raw1394_remove_descriptor calls.  A client
> which requires to remove descriptors again during its runtime can simply
> open a new raw1394handle_t instance for each descriptor.
> 
> *However*, there are some other options:
> 
>   - If you are the only one who is interested in the config ROM
> modification feature /and/ your current workaround with an external
> ioctl based program works well enough for you, we could leave matters as
> is, and not touch libraw1394 anymore.
> 
>   - Or we could fake some of raw1394_update_config_rom's functionality
> in the firewire-core backend:  The backend could compare the present
> config ROM with the new one from the client.  If the new config ROM
> includes one or more descriptors or directories that the present ROM
> does not have, generate respective FW_CDEV_IOC_ADD_DESCRIPTOR ioctls.
> After all, a typical user of the (flawed) raw1394_update_config_rom API
> does not really want to replace the config ROM but just to insert some
> descriptors or directories.
> 
> With the latter way, we would get back at least /some/ degree of support
> for legacy users of the raw1394_update_config_rom call.
> 
> A small downside of the fake method is the the actual ROM may be
> different from what the client requested.  But this won't matter to
> users of the API that are really only interested in getting directories
> or descriptors added.  Another small downside is that the behaviour on
> the new drivers will still not be the same as on the old ones:  (a) The
> config ROM of _all_ cards (ports in libraw1394 language) is affected,
> not just the chosen one.  (b) The config ROM change will be reverted by
> the kernel immediately when the client destroys its handle.
> 
> An upside of the latter method would be that we don't need a libraw1394
> API extension, and no modification to client applications (except if
> they expected the modified ROM to stay when they close the handle).
> 
> What do you think?

-- 
Stefan Richter
-=====-==-=- -=== --=-=
http://arcgraph.de/sr/



