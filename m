From: Wim Coekaerts <wcoekaer@wimmekes.net>
Subject: Re: sbp2 problems/IO errors
Message-ID: <20021205090331.GA10771@aldebaran.wimmekes.net>
References: <200212042136.gB4LacZo009118@hirsch.in-berlin.de> <244f01c29be4$ccca6460$1548a93f@shawn>
Mime-Version: 1.0
In-Reply-To: <244f01c29be4$ccca6460$1548a93f@shawn>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Dec  5 00:47:01 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Shawn Ramsey <shawn@cpl.net>
Cc: linux1394-devel@lists.sourceforge.net

I found that one I got to more than 3 devices without using a hub, things got to be far less stable and usable. Also the type of cable mattered, a very good, short cable always helps.  if you have  a firewire hub (powered) laying around, give that a try, like a 4 port hub and chain fewer things

also, while those disks are hooked up, do you shut down one or other at random while there is IO going on ? or is that part stable ?

Wim

On Wed, Dec 04, 2002 at 02:30:50PM -0800, Shawn Ramsey wrote:
> We have been having random firewire problems. Symptoms include firewire
> mounts just dissapearing (still shows in df, but an ls shows no data),
> unable to write to drives but able to read for the most part, and errors
> like below. The IO Errors happen on random drives, and the mounts
> dissapearing happens in a random fashion.... We have 8 firewire drives, its
> running a news server. Typically only one drive would be written to at once,
> with random reads to all drives... Is there any hope of tracking this down?
> Would be glad to grant access to server if anyone can help, or if I can do
> anything that would help, please say so. :(
> 
> 
> 
> I/O error: dev 08:51, sector 4168
>  I/O error: dev 08:51, sector 48697448
>  I/O error: dev 08:51, sector 88170464
>  I/O error: dev 08:51, sector 4168
>  I/O error: dev 08:51, sector 48697448
>  I/O error: dev 08:51, sector 88170464
>  I/O error: dev 08:51, sector 4168
>  I/O error: dev 08:51, sector 48697448
>  I/O error: dev 08:51, sector 88170464
> 
> There was no device in /dev with a minor/major of  8/51 :
> 
> 
> root@news dev]# ls -la |grep "8,  51"
> 
> brw-rw----    1 root     disk       8,  51 Aug 30  2001 sdd3
> 
> closest device this would corrspond to would be this mount :
> 
> /dev/sdd1             96149004  87184936   8964068  91% /mnt/fire1
> 
> 
> ieee1394: sbp2: sbp2util_allocate_request_packet - no packets available!
> ieee1394: sbp2: sbp2util_allocate_write_request_packet failed
> ieee1394: sbp2: sbp2util_allocate_request_packet - no packets available!
> ieee1394: sbp2: sbp2util_allocate_write_request_packet failed
> ieee1394: sbp2: sbp2util_allocate_request_packet - no packets available!
> ieee1394: sbp2: sbp2util_allocate_write_request_packet failed
> ieee1394: sbp2: sbp2util_allocate_request_packet - no packets available!
> ieee1394: sbp2: sbp2util_allocate_write_request_packet failed
> ieee1394: sbp2: aborting sbp2 command
> Write (10) 00 07 bf af 6f 00 00 f8 00
> ieee1394: sbp2: aborting sbp2 command
> Test Unit Ready 00 00 00 00 00
> ieee1394: sbp2: aborting sbp2 command
> Write (10) 00 07 83 30 4f 00 00 18 00
> 
> EXT3-fs error (device sd(8,81)): ext3_get_inode_loc: unable to read inode
> block
> - inode=240, block=16
> 
> 
> The above errors all came when running 2.4.20 kernel, am back to 2.4.19 and
> no longer getting any errors except the unsolicited packet error below. When
> ir first came up, we got this once :
> 
> 
> ieee1394: sbp2: aborting sbp2 command
> Read (10) 00 09 75 28 b7 00 00 38 00
> ieee1394: sbp2: aborting sbp2 command
> Test Unit Ready 00 00 00 00 00
> ieee1394: sbp2: reset requested
> ieee1394: sbp2: Generating sbp2 fetch agent reset
> ieee1394: sbp2: aborting sbp2 command
> Test Unit Ready 00 00 00 00 00
> ieee1394: sbp2: reset requested
> ieee1394: sbp2: Generating sbp2 fetch agent reset
> 
> 
> 
> 
> we also get lots of errors like this
> 
> ieee1394: contents: ffc0a120 ffc50000 00000000 8451a2fb
> ieee1394: unsolicited response packet received - np
> 
> 
> 
> 
> 
> -------------------------------------------------------
> This SF.net email is sponsored by: Microsoft Visual Studio.NET 
> comprehensive development tool, built to increase your 
> productivity. Try a free online hosted session at:
> http://ads.sourceforge.net/cgi-bin/redirect.pl?micr0003en
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel



