Subject: Re: SBP-2 target implementation
From: Steve Kinneberg <kberg@pobox.com>
In-Reply-To: <5b45756a0506091219539cb86b@mail.gmail.com>
References: <5b45756a0506091219539cb86b@mail.gmail.com>
Message-Id: <1118369002.11650.5.camel@localhost.localdomain>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun  9 19:05:02 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Hani Mustafa <hani.mustafa@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net

On Thu, 2005-06-09 at 22:19 +0300, Hani Mustafa wrote:
> Hello folks!

> 2) _If_ we are going to go for run-time configuration then
> config_roms.c need to be made more dynamic (since I'm currently using
> a static declaration like ip1394).

A while ago I coded up an addition to raw1394 that allows userspace
programs to add entries to the ConfigROM as well as remove/modify the
entries that the application added.  The kernel side should already be
in place.  I don't know if libraw1394 has been updated to include the
new API or not.  If the config-rom-2.4 branch still exists in the
subversion repository, then the libraw1394 change might be found in
there.  If not, I can try to look up the sources on my other computer.


> 
> What do you guys think?
> 
> ~Hani Mustafa
> 
> 
> -------------------------------------------------------
> This SF.Net email is sponsored by: NEC IT Guy Games.  How far can you shotput
> a projector? How fast can you ride your desk chair down the office luge track?
> If you want to score the big prize, get to know the little guy.  
> Play to win an NEC 61" plasma display: http://www.necitguy.com/?r 
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel




