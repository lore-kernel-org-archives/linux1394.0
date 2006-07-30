Message-ID: <44CC5ED8.3090209@s5r6.in-berlin.de>
Date: Sun, 30 Jul 2006 09:25:12 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [BUG?] ieee1394: sbp2: aborting sbp2 command
References: <8499950a0607292058q7cee61f8uf22f0871f313fd61@mail.gmail.com>
In-Reply-To: <8499950a0607292058q7cee61f8uf22f0871f313fd61@mail.gmail.com>
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Oleg Verych <olecom@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net

Oleg Verych wrote:
...
> Package: linux-image-2.6.17-1-amd64-k8
...
> I've worked with external hard drive and while deleting a big amount
> of data on it, i've got this in logs:
>  __
> |ieee1394: sbp2: sbp2util_node_write_no_wait failed.
> |
> |ieee1394: sbp2: aborting sbp2 command
> |sd 0:0:0:0:
> |        command: Write (10): 2a 00 1a 95 a4 51 00 00 10 00
...
> I couldn't reproduce that again, however.
> Tried to copy and delete same amount of data,
> two delayed 'dd </dev/sdaX>/dev/null' X=['', '3'].
> 
> -- System Information:
> Debian Release: testing/unstable
...
> ieee1394: sbp2: Workarounds for node 0-00:1023: 0x2 (firmware_revision
> 0x000223, vendor_id 0x0090a9, model_id 0x000000)
...
> XFS mounting filesystem sda3

Thanks for the information. According to the hex codes, it's a Western 
Digital enclosure with Initio bridge chip. However the 
"sbp2util_node_write_no_wait failed" problem is not a hardware problem 
but indeed a bug in sbp2.

Sbp2 tries to get some resources while running in so-called atomic 
context, i.e. context within which it is not allowed to sleep. The only 
reliable way to get the resource (a transaction label) is to sleep if 
none is immediately available. Of course sbp2 doesn't sleep but gives up 
on getting the resource. The result is that the disk remains unaware of 
a new SCSI command. Linux' SCSI subsystem has no choice but to abort 
that command later after a timeout.

Unavailability of a transaction label is a rather rare situation, 
although there was also a report about a setup where it could be 
reproduced more frequently: "sbp2util_node_write_no_wait failed & ext3 
with prop. fix" by Toerless Eckert on July 17, 
http://sourceforge.net/mailarchive/forum.php?thread_id=25299507&forum_id=5389
I guess the situation is less likely to occur if the kernel was 
configured for preemption.

The problem has also been reported infrequently in the past but not 
acted upon yet. However I hope to have enough spare time to fix this 
within the next one or two months.
-- 
Stefan Richter
-=====-=-==- -=== ====-
http://arcgraph.de/sr/



