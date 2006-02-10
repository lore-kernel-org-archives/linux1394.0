In-Reply-To: <200602090008.k1908Xhl030998@auster.physics.adelaide.edu.au>
References: <200602090008.k1908Xhl030998@auster.physics.adelaide.edu.au>
Mime-Version: 1.0 (Apple Message framework v746.2)
Message-Id: <CBB346A9-D609-4112-A599-BD8653E456D5@key.net>
From: Travis Griggs <tgriggs@key.net>
Subject: Re: options for mlock/setscheduler
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb 10 11:27:02 2006
Content-Type: text/plain;
	format="flowed";
	charset="US-ASCII";
	delsp="yes"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jonathan Woithe <jwoithe@localhost>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Feb 8, 2006, at 16:08, Jonathan Woithe wrote:

> Hi Travis
>
>>>> It's like I want fine grained permissions that say "yes, this  
>>>> program
>>>> is allowed to run one of its threads at realtime priority with  
>>>> memory
>>>> locking."
>>>
>>> You might like to consider using set_rlimits, a small utility I  
>>> wrote to
>>> grant these sorts of privileges to selected programs run by selected
>>> users. Audio work was my main motivation, but from your email I  
>>> suspect
>>> it will probably do what you want.  You can find it at
>>>
>>>   http://www.physics.adelaide.edu.au/~jwoithe/set_rlimits-1.2.0.tgz
>>
>> This is great. I mean really really cool. I have one issue with it
>> right now. How exactly does it work with environments? Prior to
>> running my program, I do an
>>
>> export LD_LIBRARY_PATH=${LD_LIBRARY_PATH}:/usr/local/lib
>>
>> If I run without set_rlimits, all is well. But when I run under
>> set_rlimits, it can't find my libraries. So I experimented, I added
>> /usr/bin/env in /etc/set_rlimits.conf and then ran
>>
>> set_rlimits env
>>
>> It seems to have the original environment, but not this after the
>> fact setting/exporting of LD_LIBRARY_PATH. Do I need to set that
>> in .bashrc or something like that for this to work?
>
> I assume /usr/bin/env is your program.  I must admit that this is a  
> mode
> that I hadn't thought of testing under since I don't have any use for
> it.  The following are some educated suggestions.
>
> Firstly, I'm actually surprised that you have to add /usr/local/lib to
> LD_LIBRARY_PATH in order to make use of it.  Almost every  
> distribution I've
> used has /usr/local/lib included in the library search path by default
> (and really there's no reason why they shouldn't IMHO).  Obviously  
> you're
> on a distro which doesn't.
>
> set_rlimits uses the exec(3) family of functions to run the requested
> program.  In set_rlimits 1.2.0, execvp() is used and this takes the
> environment from the "environ" variable which isn't currently  
> defined or
> used by set_rlimits. Therefore I would expect the environment of  
> the called
> process to be pretty much empty, which at least explains your  
> symptoms.
>
> I will have a think about whether it's worth the hassle of copying the
> caller's environment to the exec()ed process.  I suspect it might  
> be, but if
> the code gets too convoluted I might skip it.  In the meantime, it  
> shoud be
> possible to work around the issue in your case by ensuring that
> /usr/local/lib/ is automatically searched by the dynamic linker  
> without
> needing inclusion in LD_LIBRARY_PATH.  As root, edit /etc/ld.so.conf
> and add /usr/local/lib to it (most distros have it at the top of  
> the file so
> locally upgraded/installed libraries take precedence over OS- 
> provided ones).
> Then as root run
>
>   ldconfig
>
> This makes the change active so you don't have to reboot.  At this  
> point I
> would expect things to work.  Oh yes, you may have to log in again  
> (I'm not
> sure off-hand).
>
> Setting LD_LIBRARY_PATH in .bashrc won't help since from the point  
> of view
> of the program nothing has changed - LD_LIBRARY_PATH is set on  
> entry to
> set_rlimits; the exact mechanism used to set LD_LIBRARY_PATH isn't  
> important.
> The base issue is that this environment variable (along with all  
> others)
> is not passed to the called program, so any method relying on  
> environment
> variables won't work.

You know... you make a good argument. Debian is the distro. I've  
known how to use ld.so.conf for a while, but I did not realize that  
other distros made /usr/local/lib part of the search path in  
practice. We totally control our distribution model though, so it's  
not like it matters. Funny how some times you just need someone to  
suggest the obvious to have you realize "duh." Doing so makes our  
scripts easier etc. Thanks.


--
Travis Griggs
Objologist
"HTTP. It's like a bike pretending to be a bus, a bulldozer, and a  
cup of coffee at the same time." - Martin Kobetic



-----------------------------------------
DISCLAIMER: This email is bound by the terms and conditions
described at
http://www.key.net/disclaimer.htm




