Message-ID: <3EDCD1C3.5060203@keyww.com>
From: Travis Griggs <tgriggs@keyww.com>
MIME-Version: 1.0
Subject: Re: Is a 1394-based wire connection between 2 Linux host feasible?
References: <000f01c329b5$2f7fcd30$0a0345a8@wangzhi>
In-Reply-To: <000f01c329b5$2f7fcd30$0a0345a8@wangzhi>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jun  3 09:51:07 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Wang Zhi wrote:
> Hi,
>     I have been think about a problem for several days. Is there a 
> solution for 2 Linux hosts with a 1394 adapter card on each connected 
> to one another through a wire? Each can send and receive packet to and 
> from the other through user space APIs. Note that the data transfer 
> should be reliable but without any TCP/IP protocol involved in.
>     Anybody could help me?

We do exactly that. We have up to 5 embedded devices, all running uClinux which send data/take data from a central linux computation box, all over firewire. For simulations, we often replace the embedded devices with normal linux boxes so that we end up with many linux boxes all talking complete firewire based on the work and efforts of the linux1394 folks. We use the rawiso stuff... you'd have to share a little more about what the  nature of your app is, to get better feedback on whether the asynchronous or isochronous is better for you.

-- 
Travis Griggs
Key Technology
One Man's Pink Plane is Another Man's Blue Plane




