Subject: Re: 200GB WD drive only 137GB usable
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <20030313220255.GA1396@cicero.werkleitz.de>
References: <20030313220255.GA1396@cicero.werkleitz.de>
Message-Id: <1047595766.1903.51.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar 13 14:50:13 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Martin Mueller <mm@sig21.net>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Thu, 2003-03-13 at 14:02, Martin Mueller wrote:
> The bridge is an Oxford Semiconductor 911, so my question is, what is
> the reason, the disk shows only up as a 137GB drive? Is it the Oxford
> bridge, SCSI stack or the sbp2 module?
I believe that ATA/100 interfaces have a 137 GB limit.  Your drive is
ATA/133 which allows for higher capacity.  I suspect that the Oxford 911
bridge is only ATA/100 which would prevent it from seeing anything
beyond 137 GB. 

> 
> If it's the oxford bridge, then my question is if there are any
> firewire <-> ide bridges, that support larger disks than 137GB?
Don't know anything about them.  They probably exist, because I recall
Maxtor making a 250 GB firewire hardrive.

-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve@acmsystems.com




