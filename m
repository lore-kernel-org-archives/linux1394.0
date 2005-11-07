Message-ID: <436FA90F.6060706@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] sbp2: slimmer interface to scsi_mod
References: <200511061822.jA6IMQoq018834@einhorn.in-berlin.de> <20051107183302.GA21934@codepoet.org>
In-Reply-To: <20051107183302.GA21934@codepoet.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Nov  7 11:23:26 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: andersen@codepoet.org
Cc: linux1394-devel@lists.sourceforge.net

Erik Andersen wrote:
> On Sun Nov 06, 2005 at 07:21:18PM +0100, Stefan Richter wrote:
> 
>>-static const char *sbp2scsi_info(struct Scsi_Host *host)
>>-{
>>-	return "SCSI emulation for IEEE-1394 SBP-2 Devices";
>>-}
>>-
> 
> 
> Right now I can do i.e. a SCSI_IOCTL_PROBE_HOST and check if a
> drive is in fact a 1394 device by matching on the above string.
> Once this patch goes in I don't believe I'll have any good way to
> distinguish between natural SCSI devices and 1394 devices.  Is
> there a better way to distinguish what sortof bus a device lives
> on?  If not, I'd prefer to keep the existing code in place.

The effect of the patch is that the string "SBP-2 IEEE-1394" would 
appear instead, i.e. scsi_host_template.name instead of 
scsi_host_template.info. If you did only a substring search for "SBP-2" 
or for "IEEE-1394", then your code would continue to work.

We can keep the old string of course, although it is an incorrect 
statement. (SBP-2 is merely another SCSI transport, no emulation.)

Shall I resubmit the patch without the string change?
-- 
Stefan Richter
-=====-=-=-= =-== --===
http://arcgraph.de/sr/



