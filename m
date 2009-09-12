Message-ID: <4AAB8F54.1070509@s5r6.in-berlin.de>
Date: Sat, 12 Sep 2009 14:08:52 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: ieee1394 changes in Linux 2.6.31
References: <4A8FE564.5020001@s5r6.in-berlin.de>
In-Reply-To: <4A8FE564.5020001@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-user@lists.sourceforge.net
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote on 2009-08-22:
> with the 7th release candidate out, Linux kernel 2.6.31 is rapidly 
> nearing its completion.  Time for the ieee1394 and firewire drivers 
> changelog which I used to post at linux1394-user.  I'm Cc'ing 
> linux1394-devel on it as well now since it can't hurt to do so.
> 
> So, here are the most visible changes:
[...]

On Wednesday, Linux 2.6.31 (final) was released with the following 
additional changes to the firewire drivers:

firewire-core:
   - fix a crash in isochronous resource management (regression since
     2.6.31-rc1)

firewire-ohci:
   - fix video reception on Ricoh R5C832
   - fix video reception from more than one camera simulatneously on
     Agere FW643

firewire-sbp2:
   - fix potential crash after "status write for unknown orb" events

-- 
Stefan Richter
-=====-==--= =--= -==--
http://arcgraph.de/sr/



