From: "Randy.Dunlap" <rddunlap@osdl.org>
Subject: Re: disable one 1394 adapter?
Message-Id: <20040310102246.31bd659a.rddunlap@osdl.org>
In-Reply-To: <404F58E9.1030809@controlnet.com>
References: <404DE1D3.9050201@controlnet.com>
	<1078934564.1767.5.camel@marksmusic.myvnc.com>
	<20040310171855.GM16853@phunnypharm.org>
	<404F58E9.1030809@controlnet.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar 10 10:43:23 2004
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <mknecht@controlnet.com>
Cc: bcollins@debian.org, markknecht@comcast.net, linux1394-devel@lists.sourceforge.net

On Wed, 10 Mar 2004 10:05:29 -0800 Mark Knecht wrote:

| Ben Collins wrote:
| > On Wed, Mar 10, 2004 at 08:02:45AM -0800, Mark Knecht wrote:
| > 
| >>On Tue, 2004-03-09 at 07:25, Mark Knecht wrote:
| >>
| >>>Hi,
| >>>    In a system with two 1394 adapters, how can I tell the driver stack 
| >>>to just ignore a specific one of them?
| >>>
| >>>Thanks,
| >>>Mark
| >>>
| >>
| >>Is there no one to respond to this question? 
| >>
| >>This machine is using 5-7% CPU time dealing with bad interrupts coming
| >>from a Sound Blaster 1394 port that is supposedly OHCI but the Linux
| >>stack doesn't handle correctly. I'd really like to find a way to tell
| >>the 1394 stack jsut to not use the card.
| >>
| >>I'm on a 2.4.25 kernel.
| > 
| > 
| > The only thing I know of is to hardwire ohci1394.c to ignore this
| > device.
| > 
| 
| Ben,
|     Thanks for the response. That's a disappointing answer for a 
| non-programmer like me, and frankly I'm a bit surprised. A very useful 
| feature in Windows' Hardware Manager is to manage the driver for a given 
| card, including the ability to completely disable a card if necessary. I 
| guess Linux, at least in the global sense, has no cabilities like this?

Well, I guess we might have to do something like that some day.
The same question has been asked for USB host controllers, and
the answer was/is the same as Ben's answer.
I guess I'll add this to my 2.7 possible work list.

|     Do you happen to know if any specific distribution might have some 
| capabilitiy in this area?
| 
|     The Alsa drivers do have some cability to assign certain parameters 
| to certain drivers using an index feature, although I'm not sure this 
| can be used to shut off one of two identical cards.
| 
|     Anyway, thanks for the response. I guess I probably have no 
| realistic option other than to remove the card completely and lose sound 
| if I want 1394 support, other than working with you or someone else to 
| debug what's really wrong with this thing. I apparently am not the only 
| person who has reported problems with this card.


--
~Randy



