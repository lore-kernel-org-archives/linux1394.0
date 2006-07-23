Mime-Version: 1.0 (Apple Message framework v752.2)
In-Reply-To: <FF83FC15-2353-4161-AA6D-4D6C73089902@dasice.com>
References: <FF83FC15-2353-4161-AA6D-4D6C73089902@dasice.com>
Message-Id: <A360811C-E476-4EDB-8F78-08D6A43442F3@dasice.com>
From: Dave <linux1394-devel@dasice.com>
Subject: Re: Raw1394 1394b 800Mbit/s Speed limitation?
Date: Sun, 23 Jul 2006 17:05:20 -0400
Content-Type: text/plain; charset=US-ASCII; delsp=yes; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I should also mention that this 4096 packet limitation shows up on:

libraw1394 versions 1.10 and 1.2.1

tested with
kernel 2.6.9 (patched as Redhat AS4 kernel)
kernel 2.6.15 (plain-vanilla kernel)


Dave

On Jul 23, 2006, at 4:23 PM, Dave wrote:

> Fellow Linux developers,
>
>
> I've been trying to get the Indigita 4-port 1394b card working in
> 800MBit/S with iso xmit packets,
> and I've been running into many problems.
>
> No matter what I try, my code hangs at raw1394_loop_iterate() when I
> set the packet
> *len > 4096 in the xmit_handler of libraw1394.
>
> Does this mean that you cannot transmit packets on the 1394b bus that
> are larger than 4096 bytes?
> If this is the case, does that mean that 800Mbit mode is not
> supported at all?  My calcuations are
> that 8000 packets/second * 4096 bytes = 32 MB/sec, which is around
> 262 MBit/sec.  This doesn't even
> fill the capacity of an S400 bus.
>
> I also tried using multiple ports transmitting simultaneously, but
> the card seems to only be able
> to handle one transmit channel at a time.  Is this a driver  
> limitation?
>
>
> My understanding is that the S800 bus should be able to handle
> packets as large as 8kB.  Why
> is this not the case?  Is the limitation in hardware, PAGE_SIZE,
> kernel drivers or libraw1394 itself?
> My research and understanding has led me to believe that it is a
> hardware limitation with my particular card,
> and if this is the case, is there a card that can do what I need?
>
> The point of this raw1394 network is to connect a data stream from
> one linux box to another linux box
> with approximately 64MB/sec of throughput.  Is this even possible
> with firewire implementations?
>
> Thank you for your help in this matter,
>
> Dave
>
> ---------------------------------------------------------------------- 
> ---
> Take Surveys. Earn Cash. Influence the Future of IT
> Join SourceForge.net's Techsay panel and you'll get the chance to  
> share your
> opinions on IT & business topics through brief surveys -- and earn  
> cash
> http://www.techsay.com/default.php? 
> page=join.php&p=sourceforge&CID=DEVDEV
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel




