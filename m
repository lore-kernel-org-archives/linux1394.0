From: Mike Duckett <mduckett@madplanets.net>
Subject: Re: 200GB WD drive only 137GB usable
References: <20030313220255.GA1396@cicero.werkleitz.de>
In-Reply-To: <20030313220255.GA1396@cicero.werkleitz.de>
MIME-Version: 1.0
Message-Id: <200303131918.54679.mduckett@pompei.madplanets.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar 13 16:20:02 2003
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Martin Mueller <mm@sig21.net>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

FYI

http://www.granitedigital.com/support/thefaq.htm#GeneralLargeDriveSupport

They use the Oxford 911 chip.  I have three of #4303 running a software RAID-5
system now with the sbp-2 driver now.  Works great!

-Mike


On Thursday 13 March 2003 05:02 pm, Martin Mueller wrote:
> Hi,
>
>
> Today I got a 200GB Western Digital drive from a friend to copy him a
> debian mirror onto it. Sticking it into my external DataFab FireWire
> enclosure and into the bus, the Linux kernel recognizes the disk only
> as an 137GB drive (268435455 sectors).
>
> The bridge is an Oxford Semiconductor 911, so my question is, what is
> the reason, the disk shows only up as a 137GB drive? Is it the Oxford
> bridge, SCSI stack or the sbp2 module?
>



