Message-ID: <3E665F15.2080709@keyww.com>
From: Travis Griggs <tgriggs@keyww.com>
MIME-Version: 1.0
Subject: Re: Endianess Question?
References: <3E664CFD.7080501@keyww.com> <20030305200214.GA552@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar  5 12:34:42 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 <linux1394-devel@lists.sourceforge.net>

Ben Collins wrote:
> On Wed, Mar 05, 2003 at 11:16:13AM -0800, Travis Griggs wrote:
>  > Something weird is going on, any insight any can offer to clarify it
>  > would be greatly appreciated.
>  >
>  > We're developing this device that spews isoc data via a 1394 link layer.
>  > It's all fpga programming done by our sparkies. We were interfacing to a
>  > QNX driver/program with a Mindready 1394 card. In that world, we found
>  > that the original implementation, was word backwards. IOW, where we
>  > expected 0x01020304 in the data we were seeing 0x03040102. So they
>  > changed some interface stuff and then it came out right. Now that our
>  > Linux solution is gaining steam, we hooked up a Linux box to the device
>  > the other day. Guess what. It's backwards! IOW, the original FPGA/link
>  > layer configuration of the embedded device would have been fine for it.
>  > I know that the bus has some ability to adapt to different endianness,
>  > but I'm not sure how that affects this, and I thought it was byte
>  > endianess, not word endianness. These are the exact same computers, just
>  > with different OSes and different cards. I do know that I was never able
>  > to get the Mindready card to work under Linux. Maybe it's screwy? I have
>  > been able to use 3 other "off-the-shelf" cards fine though. Any
>  > insight/knowledge/etc anyone has that might help would be much
>  > appreciated. We'll probably reprogram the FPGA to switch it to the
>  > original... but we'd like to understand why we're seeing this difference
>  > a bit better.
> 
> What platform are you running Linux under?

kernel 2.4.19, running on 1.7 P4s, 800 Durons, and 1.4 Athlons

-- 
Travis Griggs
Key Technology
One Man's Pink Plane is Another Man's Blue Plane




