Message-ID: <1035048862.3db1979ee70cc@imap.ru.ac.za>
From: g98t4414@campus.ru.ac.za
Subject: 1394 Driver Questions
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Oct 19 10:35:02 2002
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi

I have been looking over the raw1394 driver code and I guess this applies
to all the other drivers too.

When a driver registers with the highlevel layer it does
ieee1394_register_chardev(IEEE1394_MINOR_BLOCK_RAW1394,
                                      THIS_MODULE, &file_ops))

which seems quite normal, then I see defined in ieee1394_core.h

/* Minor device number block allocations:
 *
 * Block 0  (  0- 15)  raw1394
 * Block 1  ( 16- 31)  video1394
 * Block 2  ( 32- 47)  dv1394
 *
 * Blocks 3-14 free for future allocation
 *
 * Block 15 (240-255)  reserved for drivers under development, etc.
 */


I also noticed the call
if (ieee1394_file_to_instance(file) > 0) {
                return -ENXIO;
        }

which enforces the above.

ieee1394_register_chardev claims a block
number i.e saves fileops for the requested block
in ieee1394_chardevs[blocknum].

and fops setup for a driver is done by getting the block index as 
 blocknum = (minor(inode->i_rdev) >> 4) & 0xF;

ieee1394_chardevs is defined as
static struct {
        struct file_operations *file_ops; 
        struct module *module;  
} ieee1394_chardevs[16];


Why allocate a block of 15 minor numbers to each driver ? I was under the
immpression that one minor number per driver was enough ?

so chardevs would be
static struct {
        struct file_operations *file_ops;
        struct module *module;
} ieee1394_chardevs[256];
and opens per minor number handled approprately.

Is the block assignment done so that each driver can manage 15 sub modules
e.g so that raw1394 can manage 15 of its own sub modules ?

Cheers
-Melekam

--
MSc Candidate, Rhodes University, Grahamstown, South Africa.



