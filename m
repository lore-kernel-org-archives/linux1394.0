Subject: Re: Capture from multible cameras on same firewire card.
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <200401162337.35976.Take.Vos@vosgames.nl>
References: <200401162337.35976.Take.Vos@vosgames.nl>
Message-Id: <1074473901.25851.317.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jan 18 16:59:01 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Take Vos <Take.Vos@vosgames.nl>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Fri, 2004-01-16 at 17:37, Take Vos wrote:
> Hello,
> 
> I wish to make a capture program that records from 4 DV video cameras at the 
> same time. Or from those video<->DV transcoders.
> 
> I think I will be able to understand the code to receive it from a single 
> camera through the dv1394 driver with mmap().
> 
> However I noticed that you have to tell the cameras/transcoders to each use a 
> different iso channel, and I haven't found out how to do that.
> 
> Could you give me some pointers on how to capture from multible cameras at the 
> same time from the same firewire card?
> 
See specification IEC 61883-1 or see the source code in libavc1394 CVS
on SourceForge. Hint: you need to set a field or two in the node's
output plug control register (oPCR). Also, there is not enough bandwidth
to capture 4 DV streams simultaneously because all DV devices I have
come across operate at S_100. Trust me, it is not as simple as: FireWire
is 400 MB/S and DV is ~25MB/s, so it will work. You might be able to get
3 to work, but you will need a second adapter to get the fourth, so you
may as well just use 2 devices per adapter.





