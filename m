Subject: Re: Verbose messages
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <NDBBLGIKBJENLAMOLFHGMECNBMAB.mknecht@controlnet.com>
References: <NDBBLGIKBJENLAMOLFHGMECNBMAB.mknecht@controlnet.com>
Message-Id: <1049394394.1903.1595.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr  3 10:31:18 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <mknecht@controlnet.com>
Cc: Linux-1394-X-Dev <linux1394-devel@lists.sourceforge.net>

Sorry, verbose messages is a compile time option only.  However, you
don't need to rebuild the entire kernel.  In the kernel tree source that
matches the kernel that you are running, enable the verbose messages, do
the make dep, then make modules (skipping the make bzimage step).  Then
just simply copy the build modules to the appropriate module  location
and run depmod.

This way you can unload the 1394 modules that lack the verbose output
and insmod those that do without rebooting (if all goes well).


On Thu, 2003-04-03 at 09:30, Mark Knecht wrote:
> Hi,
>    I have an engineer working at a remote location who needs to see verbose
> messages. Right now, if he attempts to build a stock 2.4.20 series kernel,
> it goes a few steps and then fails. (Not 1394 related.) However, we really
> don't want to build a new kernel. We just want verbose 1394 messages from
> the driver he is using. Can this be turned on in /etc/modules.conf, or at
> the insmod step, or in a script somewhere?
> 
>    If so, how?
> 
> Thanks,
> Mark
> 
> 
> 
> 
> -------------------------------------------------------
> This SF.net email is sponsored by: ValueWeb: 
> Dedicated Hosting for just $79/mo with 500 GB of bandwidth! 
> No other company gives more support or power for your dedicated server
> http://click.atdmt.com/AFF/go/sdnxxaff00300020aff/direct/01/
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve@acmsystems.com




