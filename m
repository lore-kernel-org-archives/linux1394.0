Subject: Re: Newbie Setup Questions - Re: threaded set port
	that	breaks	example
From: Jacek Pliszka <pliszka@localhost>
In-Reply-To: <1044229348.1307.14.camel@Godzilla>
References: <3E2F05F3.3050608@keyww.com> <20030131161948.A20573@morpheus>
	 <1044124092.1255.12.camel@Godzilla> <1044125981.2199.2.camel@Godzilla>
	 <20030201162741.B22241@morpheus> <1044146355.1413.20.camel@Godzilla>
	 <20030202180634.A25007@morpheus>  <1044229348.1307.14.camel@Godzilla>
Message-Id: <1044230094.16993.4.camel@kubus.grambling.net>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb  2 16:01:07 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <markknecht@attbi.com>
Cc: Linux-1394-Users <linux1394-user@lists.sourceforge.net>, Linux-1394-X-Dev <linux1394-devel@lists.sourceforge.net>

On Sun, 2003-02-02 at 15:42, Mark Knecht wrote:
> Dan,
>    You almost have me convinced that I need to build my own kernel
> again, but it would be absolutely disastrous as I have Alsa sound
> support built into the kernel, but other parts supplied RPMs, and
> installing a new kernel would likely force me into learning to build
> RPMs. Such a bummer.

I do not think so. All you need is the kernel source with the basic
stuff configured in the same way as your running kernel.

Then you compile just the modules you need, nothing else.

The only important thing is that all symbols and versions of stuff used
by firewire module is identical in running and in the source kernel.

So do not bother about ALSA and similar unless your firewire
modules use any of the sound stuff.

Br,

Jacek

-- 
Jacek Pliszka <pliszka@localhost>



