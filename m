From: Unrau Alexander <unrau@papillon.ru>
Subject: Re: libraw1394 release coming
Message-Id: <20030715110252.104976d6.unrau@papillon.ru>
In-Reply-To: <20030712225405.GE450@phunnypharm.org>
References: <20030712225405.GE450@phunnypharm.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jul 14 22:05:03 2003
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

> Any last requests? I've been wanting to get the new ioctl/rawiso stuff
> out for awhile. The soversion is being bumped to 6.0.1.


In libraw1394 main.c file:

....
int raw1394_update_config_rom(raw1394handle_t handle, const quadlet_t
        *new_rom, size_t size, unsigned char rom_version)
{

... skip ...

        req->recvb = (unsigned long) &status;

        if (write(handle->fd, req, sizeof(*req)) < 0) return -8;

        return status;
}

int raw1394_get_config_rom(raw1394handle_t handle, quadlet_t *buffer,
        size_t buffersize, size_t *rom_size, unsigned char *rom_version)
{

... skip ...

        req->sendb = (unsigned long) &status;

        if (write(handle->fd, req, sizeof(*req)) < 0) return -8;

        return status;
}
....


In libraw1394 raw1394.h file:

...
/* updates the configuration rom of a host. rom_version must be the current
 * version, otherwise it will fail with return value -1.
 * Return value -2 indicates that the new rom version is too big.
 * Return value 0 indicates success
 */

int raw1394_update_config_rom(raw1394handle_t handle, const quadlet_t
        *new_rom, size_t size, unsigned char rom_version);


/* reads the current version of the configuration rom of a host.
 * buffersize is the size of the buffer, rom_size
 * returns the size of the current rom image.. rom_version is the
 * version number of the fetched rom.
 * return value -1 indicates, that the buffer was too small,
 * 0 indicates success.
 */

int raw1394_get_config_rom(raw1394handle_t handle, quadlet_t *buffer,
        size_t buffersize, size_t *rom_size, unsigned char *rom_version);
...



In libraw1394 raw1394.h file need add comment on -8 (or less than -2)
return value:
   return value <-2 indicates error, and errno is set to error code

 
-- 
Unrau Alexander
Papillon Systems
ICQ#66740044



