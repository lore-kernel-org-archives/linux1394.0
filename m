In-Reply-To: <200602080450.k184o5OC011317@auster.physics.adelaide.edu.au>
References: <200602080450.k184o5OC011317@auster.physics.adelaide.edu.au>
Mime-Version: 1.0 (Apple Message framework v746.2)
Message-Id: <DFB7367E-C999-436D-B903-811B54BA8455@key.net>
From: Travis Griggs <tgriggs@key.net>
Subject: Re: options for mlock/setscheduler
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb  8 10:50:08 2006
Content-Type: text/plain;
	format="flowed";
	charset="US-ASCII";
	delsp="yes"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jonathan Woithe <jwoithe@localhost>
Cc: linux1394-devel@lists.sourceforge.net

On Feb 7, 2006, at 20:50, Jonathan Woithe wrote:

> Hi Travis
>
>> It's like I want fine grained permissions that say "yes, this  
>> program is
>> allowed to run one of its threads at realtime priority with memory
>> locking."
>
> You might like to consider using set_rlimits, a small utility I  
> wrote to
> grant these sorts of privileges to selected programs run by  
> selected users.
> Audio work was my main motivation, but from your email I suspect it  
> will
> probably do what you want.  You can find it at
>
>   http://www.physics.adelaide.edu.au/~jwoithe/set_rlimits-1.2.0.tgz

Jonathan,

This is great. I mean really really cool. I have one issue with it  
right now. How exactly does it work with environments? Prior to  
running my program, I do an

export LD_LIBRARY_PATH=${LD_LIBRARY_PATH}:/usr/local/lib

If I run without set_rlimits, all is well. But when I run under  
set_rlimits, it can't find my libraries. So I experimented, I added / 
usr/bin/env in /etc/set_rlimits.conf and then ran

set_rlimits env

It seems to have the original environment, but not this after the  
fact setting/exporting of LD_LIBRARY_PATH. Do I need to set that  
in .bashrc or something like that for this to work?

Thanks

2 Asides:
1) The docs say your program works for a Slackware configuration. The  
make install works without a hitch on a debian configuration as well.  
Kudos.
2) I was so thrilled your program was small and simple. I laud your  
decision to not use autoconf and/or automake. Any program that  
purports to make another program "easier" but has a manual twice the  
size as the original program, has issues. Double kudos.

--
Travis Griggs
Objologist
"Only one thing is impossible for God: to find any sense in any  
copyright law on the planet." - Mark Twain



-----------------------------------------
DISCLAIMER: This email is bound by the terms and conditions
described at
http://www.key.net/disclaimer.htm




