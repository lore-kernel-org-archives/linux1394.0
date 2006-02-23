Message-ID: <43FD70E5.5040006@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: sbp2 patch release status
References: <43FB6383.9050302@s5r6.in-berlin.de> <20060223052315.GM3019@conscoop.ottawa.on.ca>
In-Reply-To: <20060223052315.GM3019@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 23 00:24:01 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>
Cc: =?ISO-8859-1?Q?Matthias_Bl=E4sing?= <matthias.blaesing@rwth-aachen.de>, linux1394-devel@lists.sourceforge.net

Jody McIntyre wrote:
> On Tue, Feb 21, 2006 at 08:01:23PM +0100, Stefan Richter wrote:
>>I am not sure if "sbp2: prevent unloading of 1394 low-level driver" is 
>>2.6.16 material. It does prevent data loss --- and this is actually the 
>>sole reason why I submitted the patch. But it is also somewhat of an 
>>administrative change or feature change.
> 
> I think it can go up.  My criterion at this point is "if 2.6.16 was
> released yesterday, would I be submitting this for -stable?"  Seems
> reasonable in this case - it's low risk and fixes things.  Let me know
> what you think.

One thing it will "break" would be suspend scripts which try to unload 
ohci1394 --- a procedure which Matthias suggested in thread "ieee1394 
failed to work after S3 resume.".

I say "break" in quotes because without sbp2's patch, such a script 
would sever the connection between sbp2 and a device even if there was 
still a filesystem mounted on it. *With* the patch, modprobe -r ohci1394 
would simply fail with "ohci1394 is in use" while an SBP-2 device is 
attached. I don't know what would happen next. Ideally the system would 
refuse to suspend and the user could unmount and unplug the SBP-2 device 
(or unload or detach sbp2; alas unmount alone does not suffice). Or 
maybe the system proceeds to shut down which would mean the user would 
loose the mounted filesystem right after resume, i.e. same as with the 
patch.

Alas my sbp2 patch ref'counts ohci1394/pcilynx regardless whether a 
device node (sdX, srX, sgX...) is actually in use or not; it only cares 
for sbp2's login status. In contrast, the SCSI core maintains sbp2's 
refcount depending on open device nodes. However I did not see a 
possibility to do the same between sbp2 and 1394 low level.

Anyway. Ohci1394's suspend issue is obviously something to be fixed in 
ohci1394 and not above it. So maybe the nuisance which my sbp2 patch 
adds drives somebody so crazy to go forward and fix ohci1394. :-) I 
won't do it anytime soon myself because my only Linux PC is not set up 
for suspend/ resume. I plan to resurrect an older notebook to hack on 
though.
-- 
Stefan Richter
-=====-=-==- --=- =-===
http://arcgraph.de/sr/



