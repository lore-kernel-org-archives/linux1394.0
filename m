Subject: Re: Newbie Setup Questions - Re: threaded set port
	that	breaks	example
From: Jacek Pliszka <pliszka@localhost>
In-Reply-To: <1044231332.1476.0.camel@Godzilla>
References: <3E2F05F3.3050608@keyww.com> <20030131161948.A20573@morpheus>
	 <1044124092.1255.12.camel@Godzilla> <1044125981.2199.2.camel@Godzilla>
	 <20030201162741.B22241@morpheus> <1044146355.1413.20.camel@Godzilla>
	 <20030202180634.A25007@morpheus>  <1044229348.1307.14.camel@Godzilla>
	 <1044230094.16993.4.camel@kubus.grambling.net>
	 <1044231332.1476.0.camel@Godzilla>
Message-Id: <1044232587.16993.49.camel@kubus.grambling.net>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb  2 16:38:37 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <markknecht@attbi.com>
Cc: Linux-1394-Users <linux1394-user@lists.sourceforge.net>, Linux-1394-X-Dev <linux1394-devel@lists.sourceforge.net>

On Sun, 2003-02-02 at 16:15, Mark Knecht wrote:
> On Sun, 2003-02-02 at 15:54, Jacek Pliszka wrote:
> > So do not bother about ALSA and similar unless your firewire
> > modules use any of the sound stuff.
> 
> That is what a friend and I are developing...

Sorry for missing that.

Then you need ALSA source code identical to the modules you use.

Any symbols/functions/kernel config options you want to use
in your modules has to be identical(in terms of versions/functionality)
in the kernel you want to run
and the kernel sources you use for compilation of your modules.

BR,

Jacek

-- 
Jacek Pliszka <pliszka@localhost>



