Subject: async r/w operating to myself
From: Sakamoto Show <sakamoto@apm.seikei.ac.jp>
Mime-Version: 1.0
Message-Id: <20021023011248C.sakamoto@ap.seikei.ac.jp>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Oct 22 09:04:02 2002
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

I have wrote a test program, async r/w between PCs with libraw1394.
Writing data to another PC is succeeded in the address MEMAREA (all
lower 48 bits = 0). The data are stable until new one comes. In order
to copy data easily via IEEE1394, I am tring to use these functions.
But the library calls raw1394_write() and raw1394_read() are always
failed when dest_id = my_id.  
Could you show me how to get data directly from the 64 bits addressing
area ?

Thank you, in advance,

Sakamoto

-------------------- program ---------------------
//
// asyncrw.c    : test async r/w
//
// % asyncrw dest_id (failed when dest_id = my_id)
//

#include <stdio.h>
#include <stdlib.h>
#include "raw1394.h"
#include "csr.h"

#define MEMAREA 0x000000000000ULL

int my_tag_handler( raw1394handle_t handle,
                    unsigned long tag,
                    raw1394_errcode_t errcode )
{
        int err = raw1394_errcode_to_errno(errcode);

        if (err) printf("tag handle error: %s\n", strerror(err));

        return 0;
}

int main(int argc, char *argv[])
{
        raw1394handle_t handle;
        tag_handler_t std_handler;
        quadlet_t wbuf,rbuf;

        int my_id, dest_id;
        int retval;

        handle = raw1394_new_handle();
        raw1394_set_port(handle, 0);
        my_id = raw1394_get_local_id(handle) & 0x3f;

        if (argc<2) dest_id=my_id;
        else        dest_id=atoi(argv[1]);

        printf("  My ID %d\n",  my_id);
        printf("Dest ID %d\n\n",dest_id);

        std_handler = raw1394_set_tag_handler(handle, my_tag_handler);
        raw1394_set_tag_handler(handle, std_handler);

        /* async write to destID */
        wbuf = 0x01234567;
        retval = raw1394_write(handle, 0xffc0|dest_id, MEMAREA,4,&wbuf);
        if ( retval < 0 ) printf("Error in write\n");
        else printf("write 0x%08x\n", wbuf);

        /* async read from destID */
        retval = raw1394_read (handle, 0xffc0|dest_id, MEMAREA,4,&rbuf);
        if ( retval < 0 ) printf("Error in read\n");
        else printf("read  0x%08x\n", rbuf);
}
-------------------- program end ---------------------




