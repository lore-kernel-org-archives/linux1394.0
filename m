Subject: Re: [PATCH 3/3] firewire: Consolidate packet-per-buffer payloads
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <48D113A6.3060908@s5r6.in-berlin.de>
References: <1219726887.9741.32.camel@pisces.mit.edu>
	<48CB7A60.3080506@s5r6.in-berlin.de>
	<1221325864.3323.3.camel@pisces.mit.edu>
	<tkrat.2eedbb9259a61414@s5r6.in-berlin.de>
	<tkrat.aa8558dbdb641280@s5r6.in-berlin.de>
	<1221348310.3323.20.camel@pisces.mit.edu>
	<48CCCDEB.2080405@s5r6.in-berlin.de>
	<1221451728.3323.50.camel@pisces.mit.edu>
	<48CF6C19.2030304@s5r6.in-berlin.de>
	<20080917122339.2755.qmail@stuge.se>
	<48D10A3E.80506@s5r6.in-berlin.de> <48D113A6.3060908@s5r6.in-berlin.de>
Date: Wed, 17 Sep 2008 07:33:39 -0700
Message-Id: <1221662019.26439.2.camel@pisces.mit.edu>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Wed, 2008-09-17 at 16:26 +0200, Stefan Richter wrote:

> It is impossible to emulate dual-buffer mode by buffer-fill mode if the 
> packet size is unknown or variable.
> 
> So, if the packet size is unknown or variable, OHCI 1.0 controllers can 
> do only *one* of the two:
>    - set headers aside,
>    - concatenate packets,
> but not both.
> 

Yes, that's right.

So in the case of DV, where packets are always 488 bytes (right?),
either packet-per-buffer or dual-buffer can provide the same performance
and features.

It's only when packet sizes cannot be predicted in advance for each
packet where dual-buffer might have an advantage over packet-per-buffer.
Is there any protocol where packet sizes cannot be predicted in advance?

-David




