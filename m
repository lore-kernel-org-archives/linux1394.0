Message-ID: <48998493.1030408@s5r6.in-berlin.de>
Date: Wed, 06 Aug 2008 13:01:39 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Agere FW323 ?
References: <20080806084544.20502.qmail@stuge.se>
In-Reply-To: <20080806084544.20502.qmail@stuge.se>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Peter Stuge wrote:
> Any experiences with this OHCI controller, good or bad?
> 
> Specifically I'm looking at this product:
> http://www.globalamericaninc.com/product_info.php?products_id=1807613

>>>From all what I heard, FW323 is a good chip.  It is also quite common
because e.g. many Apple notebooks and desktops have one.

Potential caveats:

1.) FW323 can be configured by the card vendor as OHCI 1.1 or OHCI 1.0
compliant chip.  The latter basically means that dual-buffer IR DMA is
disabled, and only packet-per-buffer and buffer-fill remain as options
for IR DMA.  _Why_ anybody would disable this feature is beyond me.
Apple does.  I assume it is an oversight of the board makers.

The new firewire drivers benefit from dual-buffer if it is available.
The old drivers don't use dual-buffer.

2.) The board which you are looking at requires jumper cables from board
to connectors.  IME with similar solutions for front panels of desktop
PCs, this may introduce noise on the bus.
-- 
Stefan Richter
-=====-==--- =--- --==-
http://arcgraph.de/sr/



