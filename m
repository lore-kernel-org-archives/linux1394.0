Subject: Re: Bus info block and node capabilities
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <20040303052604.15371.qmail@webmail8.rediffmail.com>
References: <20040303052604.15371.qmail@webmail8.rediffmail.com>
Message-Id: <1078331597.6045.38.camel@stevek.sncorp.intranet.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar  3 08:48:00 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ramanathan Ramakrishnan <asm2raja@rediffmail.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Tue, 2004-03-02 at 21:26, Ramanathan Ramakrishnan wrote:
> Hi Steve,
> - With an ohci chipset ,can i fill in the businfo block with the value of the busoptions register? because i remember that the ohci spec says that the busoptions register maps directly to the businfo block. Is this way of filling the businfo block correct? 

I'm not entirely certain what you're trying to get at here.  The OHCI
chip defaults 2 fields in the bus options block.  It is up to software
to fill the rest of the fields as is appropriate for the system.  The
Linux 1394 code does this already.  The OHCI chip uses the contents of
bus info block registers to automatically handle read requests from
other nodes to the bus info block without software intervention.

-- 
Steve Kinneberg
ACM Systems
(916) 463-7987
kinnebergsteve at acmsystems dot com





