From: John Stanley <stanley@peak.org>
Subject: Re: External trigger ...
In-Reply-To: <3E3973A8.1010806@dia.fi.upm.es>
Message-ID: <Pine.LNX.4.44.0301301057090.893-100000@localhost.localdomain>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jan 30 11:04:06 2003
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jose Miguel Buenaposada <jmbuena@dia.fi.upm.es>
Cc: "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>

On Thu, 30 Jan 2003, Jose Miguel Buenaposada wrote:

> - Is there some hardware (cables included) sold anyware to generate the 
> trigger signal?

Not that I know of. I've looked. The Sony cameras I got included a 
connector to make your own cable. The hardware is a simple pulse 
generator, and you will not find anyone making a "Sony trigger generator", 
you'll see "function generators". 

You can also program any of the multitudes of PIC or other single chip
micros to produce the pulses you need. For example, the Basic Stamp. You
will get a much more consistent result from this than from trying to use
the parallel port or sound card to do this, if you even have a sound card
that could.

Or, if this becomes a hot item, _I_ could sell you one of these things 
programmed to produce pulses. It will be much cheaper for you to do it
yourself, however.




