Subject: Re: Cameras and Hubs
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <Pine.LNX.4.53.0306261123350.16383@nemesis.cs.yorku.ca>
References: <Pine.LNX.4.53.0306261123350.16383@nemesis.cs.yorku.ca>
Message-Id: <1056645811.6045.7754.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun 26 09:44:05 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Hogue <hogue@cs.yorku.ca>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Thu, 2003-06-26 at 08:46, Andrew Hogue wrote:
> Hi all,
> 
> I just wanted to post my experiences with cameras and hubs on firewire.
> First off, I'm using the debian ppc 2.4.20-ben10 kernel on a G4 Powerbook.
> 
> As an experiment, I bought 2 firewire hubs, daisy chained them, had one
> camera connected to the main hub and 2 cameras connected to the secondary
> hub.
> 
> As it turns out, running gscanbus shows that the ohci card is not the root
> node after connecting all of that while the computer is running.  But, a
> bus reset fixes that.

Have you tried the latest SVN version?  A fix for this problem has been
committed within the last week.  Don't know if it'll fix any of the
other problems, but it can't hurt.

> 
> Also, sometimes when hotplugging the 2 cameras into the secondary hub
> last, only one of the cameras shows up.  It takes a few tries of plugging
> and unplugging one of the cameras in order to actually get it to register
> with the system.
> 
> Another interesting thing is that once in a while the ohci node disappears
> when plugging in one of the hubs and the hub becomes root, but this only
> happens once in a while.
> 
> Also of interest is that the bus topology is correct after a reboot and/or
> a cold boot repeatedly.  So, this must be an issue with the code that
> takes care of the hotplugging.
> 
> Just FYI.
> 
> -- Andrew

-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve at acmsystems dot com




