From: "Michael D. Crawford" <crawford@goingware.com>
Subject: sbp2_check_sbp2_command changes my CDB
Message-id: <410FFEBE.1050003@goingware.com>
MIME-version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Aug  3 11:56:05 2004
Content-type: text/plain; charset="us-ascii"; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Greetings,

I have developed some custom firmware for an Oxford 922 1394/IDE bridge that 
allows it to process SCSI Send and Receive commands, so that it can interpret 
textual command lines according to a spec used by aircraft data recorders to 
monitor such things as the health of the device.  (My other computer is having 
trouble so I can't tell you what the spec title is at the moment.)

I wrote a test tool using the Windows SCSI Pass Through API and everything 
worked well.  But when my client wrote a similar tool for Linux, we were 
surprised to find that the command line text was written literally to the first 
sector of the disk drive, deleting the partition table.

I examined the data on the bus with Apple's FireBug, and found that when our 
tool send the 0x0A Send opcode, what was transmitted on the bus was the 0x2A 
Write(10) opcode.

After much consernation and examination of kernel code, we found that the 
function sbp2_check_sbp2_command in sbp2.c checks if the opcode is a WRITE_6, 
and re-writes the CDB to change it into a Write(10).  I don't have my specs 
handy but it looks like the opcode for Write(6) is the same as Write(10).

We're able to work around this for our own purposes by commenting out that code 
and rebuilding the kernel.  But we don't want our users to have to do that. 
What would be the best way to avoid the problem?

For other reasons, we have plans to make the Send/Receive command line 
processor a different logical unit from the disk drive.  If I do that, I could 
make the peripheral device type different in an Inquiry.  I should be able to 
declare that it's a processor device rather than the RBC device as the disk 
logical unit is.  Will that prevent my CDB from being edited?

Thanks for any help you can give me.

Mike Crawford
-- 
Michael D. Crawford
GoingWare Inc. - Expert Software Development and Consulting
http://www.goingware.com/
crawford@goingware.com

      Tilting at Windmills for a Better Tomorrow.




