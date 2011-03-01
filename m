Message-ID: <4D6CD7BC.9080505@ladisch.de>
Date: Tue, 01 Mar 2011 12:25:48 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [PATCH 2/2] firewire: core: avoid allocating channels with a
	small number
References: <201103011027.p21ARBjr028314@mercury.physics.adelaide.edu.au>
In-Reply-To: <201103011027.p21ARBjr028314@mercury.physics.adelaide.edu.au>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jonathan Woithe <jwoithe@localhost>
Cc: linux1394-devel@lists.sourceforge.net

Jonathan Woithe wrote:
> > Not committed: firewire: core: avoid allocating channels with a small
> > number.
> 
> I somehow missed this patch.  What did it do?  Is "a small number" referring
> to the channel number, or something else entirely?

<http://sourceforge.net/mailarchive/forum.php?thread_name=20110228143919.0a7cf924%40stein&forum_name=linux1394-devel>:
Stefan Richter wrote:
| Clemens Ladisch wrote:
| | There are applications that do not allocate channel numbers from
| | the IRM but just take a number that they hope is free.  One example
| | is the firedtv driver.
| | 
| | To prevent conflicts with such applications, avoid the first few
| | dangerous channel numbers and begin allocating channels at 5 (which
| | is just a small random number).
| | 
| | One alternative would be to allocate channels downwards, beginning at
| | channel 30.  On the other hand, allocating channels 32..63 first would
| | break on many devices where the sixth bit is ignored due to firmware
| | bugs.
| 
| While firedtv is an example of the behavior, it isn't an exemplary
| justification for this change (being a GPL driver and in the mainline, and
| me having the plan to add channel allocation any day now).



