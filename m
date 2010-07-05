From: Freddie Witherden <freddie@witherden.org>
Subject: Re: Alternatives to fw_update_config_rom in libraw1394
Date: Mon, 5 Jul 2010 19:27:31 +0100
References: <201007042145.32888.freddie@witherden.org>
	<4C321A0C.3000808@s5r6.in-berlin.de>
	<4C321A68.2050804@s5r6.in-berlin.de>
In-Reply-To: <4C321A68.2050804@s5r6.in-berlin.de>
MIME-Version: 1.0
Message-Id: <201007051927.31746.freddie@witherden.org>
Content-Type: Text/Plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, linux1394-user@lists.sourceforge.net

On Monday 05 July 2010 18:46:16 Stefan Richter wrote:
> This should be discussed on linux1394-devel.

My apologies :)

> So, a simpler solution would just add a firewire-core backend
> implementation and would have the raw1394 backend simply return -1 with
> errno = ENOSYS.  Such an API should IMO closely match the
> FW_CDEV_IOC_ADD_DESCRIPTOR's ABI.  Like thus:
> 
> /**
> 
>  * raw1394_add_descriptor - adds a descriptor or directory to the host's
> 
> config ROM
> 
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
> 
> int raw1394_add_descriptor(raw1394handle_t handle, quadlet_t immediate,
> 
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
>   - If you are the only one who is interested in the config ROM
> 
> modification feature /and/ your current workaround with an external
> ioctl based program works well enough for you, we could leave matters as
> is, and not touch libraw1394 anymore.
> 
>   - Or we could fake some of raw1394_update_config_rom's functionality
> 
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

Both of the forensic-type uses of libraw1394 that I've observed have provided 
separate utilities for updating the CSR -- under the assumption that it will 
remain as such after program termination -- and hence I do not believe that it 
is worth attempting to emulating update_config_rom (unless, that is, other 
applications make active use of it).

In addition the CSRs used by both of the applications I've looked at have been 
those of an Apple iPod. This has the unfortunate side effect of (unnecessarily) 
modifying the root directory, vendor information, and other capabilities of 
the bus (IPv4 etc.). Of course it is possible that there are some better 
written client programs (that read the existing rom, modify, update) which 
would benefit from this kind of implementation.

I think the question as to if to add support for adding descriptors to 
libraw1394 comes down to its status: if it is still undergoing active 
development then it is probably worthwhile; otherwise if it is just in 
maintenance mode then it may be best left alone.

[As an aside: it may be worth updating the existing implementation of 
raw1394_update_config_rom() when using the firewire-core backend to return 
something other than -1; this is given as "1 (failure) if the version is 
incorrect" in the documentation. Consequently both CSR updating utilities will 
complain about an incorrect version as opposed to an unknown error (and so do 
not go on to check `errno'). ]

Regards, Freddie.



