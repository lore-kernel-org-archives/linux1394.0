Message-ID: <3E3032BB.1080101@t-online.de>
From: Johannes Deisenhofer <Johannes.Deisenhofer@t-online.de>
MIME-Version: 1.0
Subject: Re: Question
References: <Pine.LNX.4.50.0301231220280.20016-100000@nemesis.cs.yorku.ca>
In-Reply-To: <Pine.LNX.4.50.0301231220280.20016-100000@nemesis.cs.yorku.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jan 23 10:23:02 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Hogue <hogue@cs.yorku.ca>
Cc: linux1394-devel@lists.sourceforge.net

Andrew Hogue wrote:
> Hi all,
> 
> I have built an application that uses 8 firewire cameras and the
> dc1394 library... because of bandwidth issues, I've separated the
> cameras onto 2 PCs and networked them together.  This has actually
> created other problems and would like to connect all 8 cameras to the
> same PC.
> 
> Basically, does anyone know of any OHCI cards, that support linux,
> that actually run at the 66MHz bus speed and are either 32bit or
> 64bit cards? Note that this is more than simply "fitting" into a
> 66MHz bus slot, the cards must actually run at 66MHz.  The reason is,
> that we have a PC with a 64-bit 66MHz PCI bus that we want to use for
> this project.  Mathematically it has sufficient bandwidth but we need
> a card that supports this interface.
> 
> If anyone has any ideas, I would love to hear them.
> 

Hi,

I doubt it that such a card exists, because the IEEE1394 bandwith is
lower than 33MHz/32bit PCI.

Solution to your problem: Use multiple cards, and use a board with
multiple independent PCI busses. Server-class chipsets have that,
like those from Serverworks.

Another solution that I could think off:

Use a 1394b card (these should come with 64bit/66MHz PCI, since they
can actually use it) and a 1394b hub.

You will have problems with availability and linux support for now.

Jo Deisenhofer




