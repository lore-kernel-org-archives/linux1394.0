Message-ID: <3EA4696C.2080701@keyww.com>
From: Travis Griggs <tgriggs@keyww.com>
MIME-Version: 1.0
Subject: Re: Do I have an IRM problem?
References: <3E9F93C9.1060005@keyww.com> <1050675534.16701.23.camel@localhost>  <3EA439A0.1070507@keyww.com> <1050952700.12520.22.camel@localhost>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr 21 14:59:04 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Dan Dennedy wrote:
> On Mon, 2003-04-21 at 14:34, Travis Griggs wrote:
>  > So, for the naive, how exactly is this done? This is something I pass
>  > during a module load? I just list the 3 1394 modules in /etc/modules and
>  > let the system do the rest. Is this something I can do in there? Or is
>  > this a compilation thing?
> 
> for Debian, you can add the module parameter to ohci1394 in
> /etc/modules:
> ohci1394 attempt_root=1

I thought this worked. It looked like it was. But under further testing, 
it didn't seem to hold up (sorry for the premature positive report Dan, 
though I'm still just as greatful).

Any ideas would be greatly appreciated. Is it likely that coming current 
would maybe solve the problem? I'm about a month or so old, since I 
sync'ed last. Is it likely that it'll actually work right away though? 
Last time I upgraded, there was some things that hadn't been fixed back 
up yet, so I'm a bit leary.

-- 
Travis Griggs
Key Technology
One Man's Pink Plane is Another Man's Blue Plane




