Subject: Re: Still EXPERIMENTAL?
In-Reply-To: Message from Ben Collins <bcollins@debian.org> 
   of "Mon, 21 Oct 2002 18:46:13 EDT." <20021021224613.GW536@phunnypharm.org> 
References: <3DB4560F.3080705@ict.tuwien.ac.at> <200210212234.g9LMYbTE030108@hirsch.in-berlin.de> <20021021224228.GA21038@codepoet.org>  <20021021224613.GW536@phunnypharm.org> 
Mime-Version: 1.0
From: Jonathan Buzzard <jonathan@buzzard.org.uk>
Message-Id: <E183yQw-0002I8-00@jelly.buzzard.org.uk>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Oct 22 05:48:01 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

bcollins@debian.org said:
> I have a CardBus OHCI firewire card. Problem is, I have no machine to
> put it in.
>
> Besides that, I've never see any patches relating to this. I'd love
> for cardbus support to be in the kernel, but it seems everyone wants
> to rely on the ohci1394_cb stuff, and so nothing ever gets back to us.
> 

This is not the case. The problem is that kernel pcmcia supports a
significantly smaller subset of cardbus bridges than pcmcia-cs does.
Even those that it supports it does less robustly than does pcmcia-cs.
It does not help that patches to change this situation (well mine at
least) are ignored. As a result I find it an order of magnitude easier
to maintain the ohci1394_cb than to get the work arounds needed in
yenta_socket for cardbus bridges that dare to be different from the
one in Linus laptop.

The end result is a large number of users have no choice but to use the
ohci1394_cb stuff. I find it frustrating that people seem unable
to accept this reality, and that it is not going to change in the
near future.

The "Not Invented Here" approach that Linus took with kernel pcmcia
has seriously hindered robust PC Card support in Linux by several years.

JAB.

-- 
Jonathan A. Buzzard                 Email: jonathan@buzzard.org.uk
Northumberland, United Kingdom.       Tel: +44(0)1661-832195







