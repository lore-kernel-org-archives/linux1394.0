Subject: Re: Any commitment to support for high-end audio over 1394b?
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <41053910.1070502@controlnet.com>
References: <41053910.1070502@controlnet.com>
Message-Id: <1090887647.1988.203.camel@localhost.localdomain>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jul 26 17:21:51 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <mknecht@controlnet.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Mon, 2004-07-26 at 13:02, Mark Knecht wrote:
> Hi,
>     I'm moderately interested in purchasing a new unit from RME that 
> does higher end recording studio audio over 1394b.
> 
> http://www.rme-audio.com/english/firewire/ff800.htm
> 
> However it would seem a waste to spend $1800 and then not be able to use 
> it under Linux. (I am mostly a Windows user for this sort of stuff.)
> 
>     Are there any serious plans to support equipment like this? Is there 
> any developer with a serious interest in this sort of stuff? I'm 
> thinking that traditionally RME has been a fairly Linux friendly 
> company, releasing specs for their audio cards and such, so I'd be 
> hopeful that there could be some level of support there.

A few of us have been working heavily on libiec61883, which includes the
amdtp protocol and functions for working with plug control registers and
connection management procedures. This replaces the amdtp and cmd kernel
modules. Hugo Villeneuve and Kristian Hogsberg have done all the work on
amdtp as I do not have any audio equipment. I hope the RME does not
require much more than IEC 61883 support. The next thing, then, is to
integrate it with audio applications. Some have wondered about ALSA
support somehow, and I have no idea how that will work. However, it
seems a jack provider or backend implementation could be created fairly
easily. However, you really need to hookup with someone who wants to
code and has a unit. Whatever happened to Bob Ham as I thought he was
interested?





